From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: build from source
Date: Wed, 22 Apr 2026 02:12:25 +0000
Message-ID: <500048.rc3121217903@nixpkgs.nixlore.dev>
In-Reply-To: <500048.patch.cc5d4e9bc30c@nixpkgs.nixlore.dev>
References: <500048@nixpkgs.nixlore.dev> <500048.patch.cc5d4e9bc30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500048#discussion_r3121217903
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js-core/package.nix b/pkgs/by-name/ex/extism-js-core/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    description = "Write Extism plugins in JavaScript & TypeScript";
> +    homepage = "https://github.com/extism/js-pdk";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "extism-js";
> +    maintainers = [
> +      lib.maintainers.diogotcorreia
> +      lib.maintainers.dotlambda
> +    ];

```suggestion
    inherit (exitism-js.meta) license maintainers;
```
Does it have a `mainProgram`?
