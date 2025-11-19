From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Wed, 19 Nov 2025 21:40:29 +0000
Message-ID: <461021.rc2543652249@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2543509328@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2543509328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2543652249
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

I'll bump langchain-* 1.x once `pyarrow` is fixed on Darwin. I strongly prefer to make sure both linux and Darwin are building, though I'm making an exception in this PR to unbreak `open-webui` among others.
