From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-brother-dcpt720dw: init at 3.5.0-1
Date: Thu, 07 Aug 2025 17:34:04 +0000
Message-ID: <431797.rc2261000477@nixpkgs.nixlore.dev>
In-Reply-To: <431797.patch.1711fe44145f@nixpkgs.nixlore.dev>
References: <431797@nixpkgs.nixlore.dev> <431797.patch.1711fe44145f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431797#discussion_r2261000477
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix b/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +let
> +  printerName = "DCP-T720DW";
> +  model = "dcpt720dw";
> +  version = "3.5.0-1";
> +  debHash = "sha256-ToUFGnHxd6rnLdfhdDGzhvsgFJukEAVzlm79hmkSV3E=";
> +in
> +# Based on cups-brother-dcpt725dw package
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation {
```
you already took all repeating variables outside of the mkDerivation call
