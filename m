From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.{trec-car-tools, flake8-builtins, unlzw3, warc3-wet, warc3-wet-clueweb, zlib-state, ir-datasets, flag-embedding, langchain-qdrant}: init
Date: Thu, 04 Sep 2025 12:38:09 +0000
Message-ID: <440120.rc2321970849@nixpkgs.nixlore.dev>
In-Reply-To: <440120.patch.ecea1924ef62@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev> <440120.patch.ecea1924ef62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120#discussion_r2321970849
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flake8-builtins/default.nix b/pkgs/development/python-modules/flake8-builtins/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      pytest
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "flake8_builtins"
> +  ];
> +

```suggestion

  nativeCheckInputs = [ pytestCheckHook ];

  pytestFlags = [ "run_tests.py" ];

```
