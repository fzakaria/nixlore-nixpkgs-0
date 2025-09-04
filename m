From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.{trec-car-tools, flake8-builtins, unlzw3, warc3-wet, warc3-wet-clueweb, zlib-state, ir-datasets, flag-embedding, langchain-qdrant}: init
Date: Thu, 04 Sep 2025 13:22:26 +0000
Message-ID: <440120.rc2322139420@nixpkgs.nixlore.dev>
In-Reply-To: <440120.rc2322135502@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev> <440120.rc2322135502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120#discussion_r2322139420
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zlib-state/default.nix b/pkgs/development/python-modules/zlib-state/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  nativeBuildInputs = [ zlib ];
> +
> +  # Tell setuptools where to find zlib
> +  buildInputs = [ zlib ];
> +  NIX_CFLAGS_COMPILE = "-I${zlib.dev}/include";
> +  NIX_LDFLAGS = "-L${zlib.out}/lib";

This does not seems require to build properly
