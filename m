From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Fri, 04 Sep 2026 21:09:55 +0000
Message-ID: <558890.rc3937903831@nixpkgs.nixlore.dev>
In-Reply-To: <558890.patch.fb0d03977c62@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.patch.fb0d03977c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3937903831
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript_7/package.nix b/pkgs/by-name/ty/typescript_7/package.nix
> @@ -10,22 +10,24 @@
> [...]
>  }:
> -
>  let
>    buildGoModule = buildGo126Module;
>  in
>  buildGoModule (finalAttrs: {
> -  pname = "typescript-go";
> +  pname = "typescript_7";

```suggestion
  pname = "typescript";
```

We usually don't put versions in `pname`. One reason is that `typescript.name` is otherwise evaluated to `"typescript_7-7.0.2"`, which seems quite redundant.
