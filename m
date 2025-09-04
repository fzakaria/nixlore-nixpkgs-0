From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.{trec-car-tools, flake8-builtins, unlzw3, warc3-wet, warc3-wet-clueweb, zlib-state, ir-datasets, flag-embedding, langchain-qdrant}: init
Date: Thu, 04 Sep 2025 13:20:23 +0000
Message-ID: <440120.rc2322132058@nixpkgs.nixlore.dev>
In-Reply-To: <440120.patch.5925c1f79982@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev> <440120.patch.5925c1f79982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120#discussion_r2322132058
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warc3-wet/default.nix b/pkgs/development/python-modules/warc3-wet/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Python 3 library for reading and writing warc files";
> +    homepage = "https://github.com/Willian-Zhang/warc3";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ gurjaka ];
> +    mainProgram = "warc";

```suggestion
```
again here
