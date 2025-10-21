From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.1.1 -> 1.2.1
Date: Tue, 21 Oct 2025 20:44:58 +0000
Message-ID: <454279.rc2449655656@nixpkgs.nixlore.dev>
In-Reply-To: <454279.patch.17da68deb35e@nixpkgs.nixlore.dev>
References: <454279@nixpkgs.nixlore.dev> <454279.patch.17da68deb35e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454279#discussion_r2449655656
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -67,20 +67,20 @@
> [...]
>      tag = version;
> -    hash = "sha256-WFN4z+LQwqy6bd59yWlglpXFqNZPEd3jcgeWhdphxYM=";
> +    hash = "sha256-xEXW88iV9lqDOGrnoH0ZsoGMajATShA9HC+G79EdS9s=";
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoVendor {
>      inherit src;
>      name = "${pname}-${version}-vendor";

```suggestion
    inherit pname version src;
```
