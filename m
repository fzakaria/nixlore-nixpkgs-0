From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pydantic-ai-harness: init at 2.54.0 ; python3Packages.{pydantic-ai-slim,pydantic-graph}: 2.31.1 -> 2.54.0
Date: Wed, 14 Oct 2026 16:52:31 +0000
Message-ID: <567683.rc4273722283@nixpkgs.nixlore.dev>
In-Reply-To: <567683.patch.46a41a5cb7de@nixpkgs.nixlore.dev>
References: <567683@nixpkgs.nixlore.dev> <567683.patch.46a41a5cb7de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567683#discussion_r4273722283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
> @@ -23,14 +23,14 @@
> [...]
>      owner = "pydantic";
>      repo = "pydantic-ai";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-7AI/a0xwWGTl+KMNYVC3pL4AG8qfLeRbeZyd3ZsK1JA=";
> +    hash = "sha256-fkE2rww4xoJgeGCF/MP4ijZySTcU411NriIVa7w6NXs=";
>    };
>  
>    sourceRoot = "${finalAttrs.src.name}/pydantic_ai_slim";

Can we update the homepage to https://github.com/pydantic/pydantic-ai/tree/main/pydantic_ai_slim ?
