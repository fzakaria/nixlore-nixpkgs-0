From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pydantic-ai-harness: init at 2.54.0 ; python3Packages.{pydantic-ai-slim,pydantic-graph}: 2.31.1 -> 2.54.0
Date: Wed, 14 Oct 2026 16:53:35 +0000
Message-ID: <567683.rc4273732929@nixpkgs.nixlore.dev>
In-Reply-To: <567683.patch.4feed5f89a68@nixpkgs.nixlore.dev>
References: <567683@nixpkgs.nixlore.dev> <567683.patch.4feed5f89a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567683#discussion_r4273732929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-graph/default.nix b/pkgs/development/python-modules/pydantic-graph/default.nix
> @@ -19,14 +19,16 @@
> [...]
>      owner = "pydantic";
>      repo = "pydantic-ai";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-7AI/a0xwWGTl+KMNYVC3pL4AG8qfLeRbeZyd3ZsK1JA=";
> +    hash = "sha256-fkE2rww4xoJgeGCF/MP4ijZySTcU411NriIVa7w6NXs=";
>    };
>  
>    sourceRoot = "${finalAttrs.src.name}/pydantic_graph";

Can we set homepage to https://github.com/pydantic/pydantic-ai/tree/main/pydantic_graph ?
