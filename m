From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: fixes (WIP)
Date: Fri, 19 Sep 2025 18:00:31 +0000
Message-ID: <444403.rc2363956185@nixpkgs.nixlore.dev>
In-Reply-To: <444403.patch.e24192a98c9c@nixpkgs.nixlore.dev>
References: <444403@nixpkgs.nixlore.dev> <444403.patch.e24192a98c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444403#discussion_r2363956185
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -67,20 +67,20 @@
> [...]
>      tag = version;
> -    hash = "sha256-jwgm1IXAyctLzUi9GZfgRMiqAuq1BwpcZp/UMlV2t7g=";
> +    hash = "sha256-RVXMjniqZ0zUVhdgcYHFgYV1WrNZzBLW9jdrvV8AnRU=";
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoVendor {
>      inherit src;
>      name = "${pname}-${version}-vendor";

```suggestion
    inherit pname version src;
```
