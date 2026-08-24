From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbc-parser-cpp: init at 0.5.0
Date: Mon, 24 Aug 2026 11:02:43 +0000
Message-ID: <555793.rc3842852079@nixpkgs.nixlore.dev>
In-Reply-To: <555793.patch.d5cce8e78953@nixpkgs.nixlore.dev>
References: <555793@nixpkgs.nixlore.dev> <555793.patch.d5cce8e78953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555793#discussion_r3842852079
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbc-parser-cpp/package.nix b/pkgs/by-name/db/dbc-parser-cpp/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  doCheck = true;
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  meta = {
> +    description = "A DBC file parsing library written in C++";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> * `meta.description` must:
>  ...
>  * Not start with the definite or an indefinite article.

```suggestion
    description = "DBC file parsing library written in C++";
```
