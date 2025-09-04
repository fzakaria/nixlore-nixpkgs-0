From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.{trec-car-tools, flake8-builtins, unlzw3, warc3-wet, warc3-wet-clueweb, zlib-state, ir-datasets, flag-embedding, langchain-qdrant}: init
Date: Thu, 04 Sep 2025 13:26:34 +0000
Message-ID: <440120.rc2322156553@nixpkgs.nixlore.dev>
In-Reply-To: <440120.patch.98f1dab167d9@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev> <440120.patch.98f1dab167d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120#discussion_r2322156553
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zlib-state/default.nix b/pkgs/development/python-modules/zlib-state/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonImportsCheck = [ "zlib_state" ];
> +
> +  meta = {
> +    description = "Low-level interface to the zlib library that enables capturing the decoding state";
> +    homepage = "https://github.com/seanmacavaney/zlib-state";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ gurjaka ];
> +    mainProgram = "zlib-state";

```suggestion
```
