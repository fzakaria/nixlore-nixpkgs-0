From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semcode: init at 0.1.1
Date: Sat, 18 Jul 2026 22:13:53 +0000
Message-ID: <543230.rc3609290773@nixpkgs.nixlore.dev>
In-Reply-To: <543230.patch.690ba546c221@nixpkgs.nixlore.dev>
References: <543230@nixpkgs.nixlore.dev> <543230.patch.690ba546c221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543230#discussion_r3609290773
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/semcode/package.nix b/pkgs/by-name/se/semcode/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  meta = {
> +    description = "Semantic code search tool for C/C++";
> +    homepage = "https://github.com/facebookexperimental/semcode";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];

```suggestion
    license =
      with lib.licenses; 
      OR [
        asl20
        mit
      ];
```
Per the README ([source](https://github.com/facebookexperimental/semcode#license)):
>Licensed under either of
>
>* Apache License, Version 2.0 ([LICENSE-APACHE](https://github.com/facebookexperimental/semcode/blob/main/LICENSE-APACHE) or http://www.apache.org/licenses/LICENSE-2.0)
>* MIT license ([LICENSE-MIT](https://github.com/facebookexperimental/semcode/blob/main/LICENSE-MIT) or http://opensource.org/licenses/MIT)
>
>at your option.

The weird formatting is just what `nixfmt-tree` wants once the `OR` part is added.
