From: "kosumic" <kosumic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update package uv to have uvx alias
Date: Sat, 04 Oct 2025 20:29:53 +0000
Message-ID: <448616.rc2404158937@nixpkgs.nixlore.dev>
In-Reply-To: <448616.rc2404157738@nixpkgs.nixlore.dev>
References: <448616@nixpkgs.nixlore.dev> <448616.rc2404157738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448616#discussion_r2404158937
X-GitHub-Login: kosumic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -52,6 +52,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          --bash <(${emulator} $out/bin/uv generate-shell-completion bash) \
>          --fish <(${emulator} $out/bin/uv generate-shell-completion fish) \
>          --zsh <(${emulator} $out/bin/uv generate-shell-completion zsh)
> +
> +        # Add uvx alias
> +        mkdir -p $out/bin

I tried.

It exists when I install uv directly but not when using python313Packages.uv
