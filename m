From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 0.8.0 -> 0.9.0
Date: Thu, 05 Nov 2026 16:39:55 +0000
Message-ID: <583290.rc4483208023@nixpkgs.nixlore.dev>
In-Reply-To: <583290.rc4474660611@nixpkgs.nixlore.dev>
References: <583290@nixpkgs.nixlore.dev> <583290.rc4474660611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583290#discussion_r4483208023
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -240,7 +240,16 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +        jinja2
> +        numpy
> +        pyyaml
> +        safetensors
> +        torch
> +        transformers
> +      ]
> +    ))

Thanks, I applied this verbatim.
