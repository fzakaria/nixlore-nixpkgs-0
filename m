From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Wed, 28 Oct 2026 10:43:09 +0000
Message-ID: <579996.rc4399593919@nixpkgs.nixlore.dev>
In-Reply-To: <579996.patch.9eaff3b9b33c@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev> <579996.patch.9eaff3b9b33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#discussion_r4399593919
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -49,104 +45,48 @@ let
> [...]
>    dirname = "Isabelle${finalAttrs.version}";
>  
>    src =
>      if stdenv.hostPlatform.isDarwin then
>        fetchurl {
>          url = "https://isabelle.in.tum.de/website-${finalAttrs.dirname}/dist/${finalAttrs.dirname}_macos.tar.gz";
> -        hash = "sha256-jxh0luKV8WmVLpRHRa+eSuAMnBzS7UytvPfYmOREkT4=";
> +        hash = lib.fakeHash;

```suggestion
        hash = "sha256-eDW6+j5vpjlVij4RF+OR5ApdbMt0eyARCS1YeP40kjk=";
```
