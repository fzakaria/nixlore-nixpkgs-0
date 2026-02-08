From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6
Date: Sun, 08 Feb 2026 22:39:17 +0000
Message-ID: <488494.rc2779977723@nixpkgs.nixlore.dev>
In-Reply-To: <488494.patch.bbc4f8a7ffca@nixpkgs.nixlore.dev>
References: <488494@nixpkgs.nixlore.dev> <488494.patch.bbc4f8a7ffca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488494#discussion_r2779977723
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +  tk,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "hfsutils";
> +  version = "3.2.6";
> +
> +  src = fetchzip {

```suggestion
  src = fetchurl {
```
Single file tarballs are preferred (they are backed up to tarballs.nixos.org too)

You'd need to change the hash `sha256-vJ0i1tJSuSDsnN8Y4At2VaYYmz809C5Y1bsVKVcomEA=`
