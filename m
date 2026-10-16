From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enumer: wrap GO path, and reduce bin size
Date: Fri, 16 Oct 2026 02:17:54 +0000
Message-ID: <574673.rc4290212182@nixpkgs.nixlore.dev>
In-Reply-To: <574673.patch.804d3117191b@nixpkgs.nixlore.dev>
References: <574673@nixpkgs.nixlore.dev> <574673.patch.804d3117191b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574673#discussion_r4290212182
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enumer/package.nix b/pkgs/by-name/en/enumer/package.nix
> @@ -17,6 +19,22 @@ buildGoModule (finalAttrs: {
> [...]
>  
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion

```
nit: `-s` implies `-w`
