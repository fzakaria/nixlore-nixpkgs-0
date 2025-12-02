From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {rmtfs,tqftpserv}: small fixes
Date: Tue, 02 Dec 2025 17:30:15 +0000
Message-ID: <467157.rc2582183330@nixpkgs.nixlore.dev>
In-Reply-To: <467157.rc2581751934@nixpkgs.nixlore.dev>
References: <467157@nixpkgs.nixlore.dev> <467157.rc2581751934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467157#discussion_r2582183330
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tq/tqftpserv/package.nix b/pkgs/by-name/tq/tqftpserv/package.nix
> @@ -12,13 +12,15 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "tqftpserv";
> -  version = "1.1";
> +  # Use unstable for fixed systemd service
> +  # with removed qrtr-ns dependency.
> +  version = "1.1-unstable-2025-08-01";

According to https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning the latest version should be prefixed
