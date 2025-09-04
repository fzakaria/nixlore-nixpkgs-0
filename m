From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.{trec-car-tools, flake8-builtins, unlzw3, warc3-wet, warc3-wet-clueweb, zlib-state, ir-datasets, flag-embedding, langchain-qdrant}: init
Date: Thu, 04 Sep 2025 13:14:01 +0000
Message-ID: <440120.rc2322108589@nixpkgs.nixlore.dev>
In-Reply-To: <440120.patch.5925c1f79982@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev> <440120.patch.5925c1f79982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120#discussion_r2322108589
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warc3-wet/default.nix b/pkgs/development/python-modules/warc3-wet/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "warc3-wet";
> +  version = "unstable-2024-07-17";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Willian-Zhang";
> +    repo = "warc3";
> +    rev = "a882c486c2bd1a0768713cdb89bdb879d8b966d5";

```suggestion
    rev = "a882c486c2bd1a0768713cdb89bdb879d8b966d5"; # no tags
```
