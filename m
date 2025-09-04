From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.{trec-car-tools, flake8-builtins, unlzw3, warc3-wet, warc3-wet-clueweb, zlib-state, ir-datasets, flag-embedding, langchain-qdrant}: init
Date: Thu, 04 Sep 2025 12:48:26 +0000
Message-ID: <440120.rc2322008934@nixpkgs.nixlore.dev>
In-Reply-To: <440120.patch.21ddee554815@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev> <440120.patch.21ddee554815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120#discussion_r2322008934
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-qdrant/default.nix b/pkgs/development/python-modules/langchain-qdrant/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pname = "langchain-qdrant";
> +  version = "0.2.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "langchain-ai";
> +    repo = "langchain";
> +    rev = "langchain-qdrant==${version}";

```suggestion
    tag = "langchain-qdrant==${version}";
```
