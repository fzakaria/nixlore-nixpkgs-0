From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.3.5 -> 1.3.6
Date: Fri, 12 Dec 2025 17:53:10 +0000
Message-ID: <469975.rc2615100689@nixpkgs.nixlore.dev>
In-Reply-To: <469975.patch.fadcefac50e6@nixpkgs.nixlore.dev>
References: <469975@nixpkgs.nixlore.dev> <469975.patch.fadcefac50e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469975#discussion_r2615100689
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -236,6 +239,8 @@ buildPythonPackage rec {
>  
>      # ValueError: An instance of Chroma already exists for ephemeral with different settings
>      "chromadb/test/test_chroma.py"
> +
> +    "chromadb/test/property/test_schema.py"

```suggestion
    # pytest can't tell which test_schema.py to load
    # https://github.com/chroma-core/chroma/issues/6031
    "chromadb/test/property/test_schema.py"
```
