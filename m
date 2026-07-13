From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: require big-parallel to fix build
Date: Mon, 13 Jul 2026 11:24:37 +0000
Message-ID: <541088.rc3570216042@nixpkgs.nixlore.dev>
In-Reply-To: <541088.patch.f2b7cbfe2ca5@nixpkgs.nixlore.dev>
References: <541088@nixpkgs.nixlore.dev> <541088.patch.f2b7cbfe2ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541088#discussion_r3570216042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
> @@ -207,6 +207,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    dontStrip = debug;
>  
> +  # fixes: no space left on device

big-parallel is for CPU requirements and compile time, not storage, but maybe the comment is just wrong?
