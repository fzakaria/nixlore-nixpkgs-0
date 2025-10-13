From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cemu: update discord-rpc dependency
Date: Mon, 13 Oct 2025 06:30:47 +0000
Message-ID: <450011.rc2425325249@nixpkgs.nixlore.dev>
In-Reply-To: <450011.rc2425131975@nixpkgs.nixlore.dev>
References: <450011@nixpkgs.nixlore.dev> <450011.rc2425131975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450011#discussion_r2425325249
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
> @@ -66,6 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
>      # > SPIRV-Tools-opt
>      ./0000-spirv-tools-opt-cmakelists.patch
>      ./0002-cemu-imgui.patch
> +    (fetchpatch2 {
> +      url = "https://github.com/cemu-project/Cemu/commit/c1c2962b6633017cd956c6925288e2529c532ee4.diff?full_index=1";
> +      sha256 = "sha256-Dz7WnCf5+Vbr/ETX71wIo/x/zPWdrsOtPH7bsL5Bd+A=";

i should have caught that, sorry.

if you're willing to review, i just went ahead and fixed this tree-wide: https://github.com/NixOS/nixpkgs/pull/451575
