From: "mr-kitten25565" <mr-kitten25565@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Tue, 11 Aug 2026 23:40:35 +0000
Message-ID: <549947.rc3762526570@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752128190@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752128190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3762526570
X-GitHub-Login: mr-kitten25565
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -7,7 +7,110 @@
> [...]
> +      description = ''
> +        The llama-cpp package to use.
> +      '';
> +    };
> +
> +    ctxSize = lib.mkOption {
> +      type = lib.types.ints.positive;
> +      defaultText = lib.literalExpression "8192";

True.  Llama-cpp defaults to what is in the .guff file so that is obviously better.

I'll address this after the architecture change above is desighned.
