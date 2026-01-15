From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shaderc: fix pc file generation
Date: Thu, 15 Jan 2026 21:05:43 +0000
Message-ID: <480475.rc2695956238@nixpkgs.nixlore.dev>
In-Reply-To: <480475.patch.0937d9ce6db7@nixpkgs.nixlore.dev>
References: <480475@nixpkgs.nixlore.dev> <480475.patch.0937d9ce6db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480475#discussion_r2695956238
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shaderc/package.nix b/pkgs/by-name/sh/shaderc/package.nix
> @@ -36,13 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
>        spirv-tools-version = spirv-tools.version;
>        glslang-version = glslang.version;
>      })
> +
> +    ./fix-pc-file-generation.patch

Think we can upstream this?
