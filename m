From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {rmtfs,tqftpserv}: small fixes
Date: Tue, 02 Dec 2025 16:31:40 +0000
Message-ID: <467157.rc2581969402@nixpkgs.nixlore.dev>
In-Reply-To: <467157.rc2581746234@nixpkgs.nixlore.dev>
References: <467157@nixpkgs.nixlore.dev> <467157.rc2581746234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467157#discussion_r2581969402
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

Yes, after these updates the upstream services work fine for me in systemd.packages.

Perviously, the services depended on qrtr-ns.service which no longer was needed because qrtr-ns has been moved to the kernel.
