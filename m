From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.{trec-car-tools, flake8-builtins, unlzw3, warc3-wet, warc3-wet-clueweb, zlib-state, ir-datasets, flag-embedding, langchain-qdrant}: init
Date: Thu, 04 Sep 2025 13:06:08 +0000
Message-ID: <440120.rc2322076942@nixpkgs.nixlore.dev>
In-Reply-To: <440120.patch.3e0de910e23f@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev> <440120.patch.3e0de910e23f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120#discussion_r2322076942
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unlzw3/default.nix b/pkgs/development/python-modules/unlzw3/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pythonImportsCheck = [
> +    "unlzw3"
> +  ];
> +
> +  meta = {
> +    description = "Pure Python unlzw to open .Z files on any platform running Python";
> +    homepage = "https://github.com/scivision/unlzw3";
> +    license = lib.licenses.zlib;

License is marked as mit in the `pyproject.toml`, but the license file does not seems to be mit, indeed
