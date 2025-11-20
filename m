From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Thu, 20 Nov 2025 21:47:28 +0000
Message-ID: <461021.rc2547772017@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2543509328@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2543509328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2547772017
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    pytest-xdist
> +    pytestCheckHook
> +    requests-mock
> +    responses
> +    syrupy
> +    toml
> +  ];
> +

I wound up bumping more than I thought I would (and the rest can go in new PRs). Bumped `langchain-core` and removed the test exclusion on `test_incremental_fails_with_bad_source_ids`
