From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Thu, 13 Nov 2025 12:36:37 +0000
Message-ID: <461163.rc2523303043@nixpkgs.nixlore.dev>
In-Reply-To: <461163.r3459583574@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.r3459583574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2523303043
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadercross/package.nix b/pkgs/by-name/sh/shadercross/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "shadercross";
> +  version = "3e572c3219ea438bff849cebea34f3aad7e1859b";
> +
> +  outputs = [
> +    "out"
> +  ];

already a default value
```suggestion

```
