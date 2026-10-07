From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssdp: fix build failure
Date: Wed, 07 Oct 2026 05:36:09 +0000
Message-ID: <545739.rc4203446675@nixpkgs.nixlore.dev>
In-Reply-To: <545739.patch.741ec72eb349@nixpkgs.nixlore.dev>
References: <545739@nixpkgs.nixlore.dev> <545739.patch.741ec72eb349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545739#discussion_r4203446675
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssdp/default.nix b/pkgs/development/python-modules/ssdp/default.nix
> @@ -36,6 +36,11 @@ buildPythonPackage (finalAttrs: {
>      flit-scm
>    ];
>  
> +  dependencies = [
> +    click
> +    pygments
> +  ];
> +

Those are the optional dependencies.

```suggestion
```
