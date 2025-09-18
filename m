From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.apfs: 0.3.14 -> 0.3.15
Date: Thu, 18 Sep 2025 06:38:31 +0000
Message-ID: <442915.rc2357677294@nixpkgs.nixlore.dev>
In-Reply-To: <442915.patch.75d898fed215@nixpkgs.nixlore.dev>
References: <442915@nixpkgs.nixlore.dev> <442915.patch.75d898fed215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442915#discussion_r2357677294
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apfs/default.nix b/pkgs/os-specific/linux/apfs/default.nix
> @@ -5,20 +5,18 @@
> [...]
> -let
> -  tag = "0.3.14";
> -in
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "apfs";
> -  version = "${tag}-${kernel.version}";
> +  version = "0.3.15";

Please don't do this on a case-by-case basis and with the motivation being to appease other tools failing to handle this.
