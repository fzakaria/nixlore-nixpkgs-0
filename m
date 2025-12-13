From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] minimal-bootstrap: Support x86_64-linux
Date: Sat, 13 Dec 2025 03:22:26 +0000
Message-ID: <469294.rc2616026598@nixpkgs.nixlore.dev>
In-Reply-To: <469294.patch.7296e7958dd2@nixpkgs.nixlore.dev>
References: <469294@nixpkgs.nixlore.dev> <469294.patch.7296e7958dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469294#discussion_r2616026598
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
> @@ -19,11 +19,11 @@
> [...]
>    pname = "bash";
> -  version = "5.2.15";
> +  version = "5.2.37";
>  
>    src = fetchurl {
>      url = "mirror://gnu/bash/bash-${version}.tar.gz";
> -    sha256 = "132qng0jy600mv1fs95ylnlisx2wavkkgpb19c6kmz7lnmjhjwhk";
> +    sha256 = "sha256-lZmyLs0dV4etfTt78MWfMSszltHigRdd0fikAU2mIf8=";

```suggestion
    hash = "sha256-lZmyLs0dV4etfTt78MWfMSszltHigRdd0fikAU2mIf8=";
```
