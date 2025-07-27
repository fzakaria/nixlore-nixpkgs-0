From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfreebuds: init at 0.17.1
Date: Sun, 27 Jul 2025 15:51:42 +0000
Message-ID: <428681.rc2234038776@nixpkgs.nixlore.dev>
In-Reply-To: <428681.patch.800e12d84865@nixpkgs.nixlore.dev>
References: <428681@nixpkgs.nixlore.dev> <428681.patch.800e12d84865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428681#discussion_r2234038776
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfreebuds/package.nix b/pkgs/by-name/op/openfreebuds/package.nix
> @@ -0,0 +1,74 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +  python3Packages,
> +  qt6,
> +  qt6Packages,
> +  ...

```suggestion

```
Ellipses don't belong in package recipes
