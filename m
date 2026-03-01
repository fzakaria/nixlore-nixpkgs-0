From: "manfredmacx" <manfredmacx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoclaw: init at 0.2.0
Date: Sun, 01 Mar 2026 20:01:22 +0000
Message-ID: <492249.rc2869736035@nixpkgs.nixlore.dev>
In-Reply-To: <492249.rc2868376799@nixpkgs.nixlore.dev>
References: <492249@nixpkgs.nixlore.dev> <492249.rc2868376799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492249#discussion_r2869736035
X-GitHub-Login: manfredmacx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picoclaw/package.nix b/pkgs/by-name/pi/picoclaw/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "picoclaw";
> +  version = "0.1.2";

There have been some config changes I'll need to catch up with and test
