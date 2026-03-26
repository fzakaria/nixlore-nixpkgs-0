From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.23.2 -> 1.28.0
Date: Thu, 26 Mar 2026 15:44:01 +0000
Message-ID: <501677.rc2995925183@nixpkgs.nixlore.dev>
In-Reply-To: <501677.rc2994925951@nixpkgs.nixlore.dev>
References: <501677@nixpkgs.nixlore.dev> <501677.rc2994925951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501677#discussion_r2995925183
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -57,15 +66,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    RUSTY_V8_ARCHIVE = librusty_v8;
> +  };
>  
>    preBuild = ''
>      mkdir -p tokenizer_files/Xenova--gpt-4o tokenizer_files/Xenova--claude-tokenizer
>      ln -s ${gpt-4o-tokenizer} tokenizer_files/Xenova--gpt-4o/tokenizer.json
>      ln -s ${claude-tokenizer} tokenizer_files/Xenova--claude-tokenizer/tokenizer.json
>    '';

Since `xorg` package set is deprecated, I swap it out with `xwininfo` instead. It should work exactly as the one from `xorg`
