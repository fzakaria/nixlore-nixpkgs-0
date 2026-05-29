From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarpgen: init at 0-unstable-2025-08-12
Date: Fri, 29 May 2026 20:28:41 +0000
Message-ID: <524615.rc3326758784@nixpkgs.nixlore.dev>
In-Reply-To: <524615.patch.78c0d3ca4e97@nixpkgs.nixlore.dev>
References: <524615@nixpkgs.nixlore.dev> <524615.patch.78c0d3ca4e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524615#discussion_r3326758784
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarpgen/package.nix b/pkgs/by-name/ya/yarpgen/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "yarpgen";
> +  version = "2.0";

version 2.0 hasn't been tagged yet
```suggestion
  version = "0-unstable-2025-08-12";
```
