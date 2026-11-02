From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.chromadb: update dependencies
Date: Mon, 02 Nov 2026 09:57:31 +0000
Message-ID: <580508.rc4440991610@nixpkgs.nixlore.dev>
In-Reply-To: <580508.rc4416317212@nixpkgs.nixlore.dev>
References: <580508@nixpkgs.nixlore.dev> <580508.rc4416317212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580508#discussion_r4440991610
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -169,11 +159,17 @@ buildPythonPackage (finalAttrs: {
> [...]
> +      opentelemetry-instrumentation-fastapi
> +    ];
>    };
>  
>    nativeCheckInputs = [
>      chroma-hnswlib
> +    fastapi
> +    opentelemetry-instrumentation-fastapi

sorry, overlooked that. Fixed.
