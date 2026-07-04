From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sat, 04 Jul 2026 13:35:23 +0000
Message-ID: <491344.rc3523275780@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3523275780
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +  nodejs,
> +  pnpm,
> +  python3,
> +  pkg-config,
> +  autoPatchelfHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Upstream have been using `clangStdenv`. Does this matter?

Do we actually need a C compiler, or can we use `stdenvNoCC`?
