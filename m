From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netatalk: 4.2.4 -> 4.3.2
Date: Sun, 14 Dec 2025 15:17:05 +0000
Message-ID: <465304.rc2617235680@nixpkgs.nixlore.dev>
In-Reply-To: <465304.patch.fd504c7cee30@nixpkgs.nixlore.dev>
References: <465304@nixpkgs.nixlore.dev> <465304.patch.fd504c7cee30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465304#discussion_r2617235680
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
> @@ -53,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
>      pam
>      cracklib
>      cups
> +    cmake

`cmake` in `buildInputs`?
