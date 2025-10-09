From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openzl: init at 0.1.0
Date: Thu, 09 Oct 2025 05:32:15 +0000
Message-ID: <450160.rc2415612380@nixpkgs.nixlore.dev>
In-Reply-To: <450160.patch.256234f33a2b@nixpkgs.nixlore.dev>
References: <450160@nixpkgs.nixlore.dev> <450160.patch.256234f33a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450160#discussion_r2415612380
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openzl/package.nix b/pkgs/by-name/op/openzl/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  cmakeFlags = [
> +    "-GNinja"
> +    (lib.cmakeBool "OPENZL_BUILD_CLI" enableTools)
> +    (lib.cmakeBool "OPENZL_BUILD_TOOLS" enableTools)
> +  ];
> +
> +  meta = {
> +    description = "Novel data compression framework";

```suggestion
    description = "Graph-based data compression framework";
```
from your PR text sounds more descriptive
