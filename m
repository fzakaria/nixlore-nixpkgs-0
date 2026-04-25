From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Sat, 25 Apr 2026 12:15:09 +0000
Message-ID: <443747.rc3141919642@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc2443587101@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc2443587101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3141919642
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,80 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  gnused,
> +  systemdMinimal,
> +  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,

@SuperSandro2000 Any thoughts on this? Would love to see this upstreamed!
