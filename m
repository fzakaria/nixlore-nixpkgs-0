From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.langchain-core: 1.0.7 -> 1.1.0; python3Packages.langchain-tests: 1.0.1 -> 1.0.2; python3Packages.anthropic: 0.71.0 -> 0.75.0; python3Packages.langchain-anthropic: 1.0.0 -> 1.2.0
Date: Wed, 26 Nov 2025 14:55:45 +0000
Message-ID: <464062.rc2565327543@nixpkgs.nixlore.dev>
In-Reply-To: <464062.patch.fb86236f64e3@nixpkgs.nixlore.dev>
References: <464062@nixpkgs.nixlore.dev> <464062.patch.fb86236f64e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464062#discussion_r2565327543
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
> @@ -34,14 +34,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "anthropics";
>      repo = "anthropic-sdk-python";
>      tag = "v${version}";
> -    hash = "sha256-n8hu2RFuZN0ojHhhU4qPQaT2DUvqSglFhBo2ORln/mc=";
> +    hash = "sha256-GTY4af+/eDftRog3yvxf/ImQcCDoSZVu6YPTbF41/Uk=";

```suggestion
    hash = "sha256-wwaH9/o7qr8eXKvmKpj+/ubOdDydcXId/qiA6dXpd2I=";
```
