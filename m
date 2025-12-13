From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] minimal-bootstrap: Support x86_64-linux
Date: Sat, 13 Dec 2025 03:21:24 +0000
Message-ID: <469294.rc2616026157@nixpkgs.nixlore.dev>
In-Reply-To: <469294.patch.839e2de5d856@nixpkgs.nixlore.dev>
References: <469294@nixpkgs.nixlore.dev> <469294.patch.839e2de5d856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469294#discussion_r2616026157
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/nyacc.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/nyacc.nix
> @@ -9,11 +9,16 @@ let
> [...]
> +  # versions of mes.
> +  # https://gitlab.com/janneke/commencement.scm/-/blob/fdc718f050171f12da58524f60c4d52c03e83df3/gcc-bootstrap.scm#L621
> +  version = "1.09.1";
>  
>    src = fetchurl {
>      url = "mirror://savannah/nyacc/nyacc-${version}.tar.gz";
> -    hash = "sha256-aRpTcKU6c6Lc+onZL4EbPlZIOmf5IZnNAGGUTQRLAgU=";
> +    sha256 = "sha256-DsmuU34NlReBpQ3jx5KayXqFwdS16F5dUVQuN1ECJxc=";

```suggestion
    hash = "sha256-DsmuU34NlReBpQ3jx5KayXqFwdS16F5dUVQuN1ECJxc=";
```
