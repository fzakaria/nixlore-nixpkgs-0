From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 16:53:49 +0000
Message-ID: <544859.rc3639892843@nixpkgs.nixlore.dev>
In-Reply-To: <544859.rc3639806143@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.rc3639806143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3639892843
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -28,20 +28,8 @@ let
> [...]
> -        hash = "sha256-45+VkgEi1kKD/aXlWB2VogbnBPpChGv6RmL4aqDTMzs=";
> -      };
> -
> -      pytestFlags = [ ];
> -    };
> -
>      # tesseract5 may be overwritten in the paperless module and we need to propagate that to make the closure reduction effective
> -    ocrmypdf = prev.ocrmypdf_16.override { tesseract = tesseract5; };

We in fact were! Dropped it entirely
