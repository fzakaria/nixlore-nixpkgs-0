From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtabmap: split dev output
Date: Thu, 01 Oct 2026 14:13:51 +0000
Message-ID: <569009.rc4156401228@nixpkgs.nixlore.dev>
In-Reply-To: <569009.patch.fbc0670fbf66@nixpkgs.nixlore.dev>
References: <569009@nixpkgs.nixlore.dev> <569009.patch.fbc0670fbf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569009#discussion_r4156401228
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
> @@ -43,6 +43,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-+KyaajJM0I5CAcr8AiOLC4TkGV3Gm73a0/X8LQWFZMI=";
>    };
>  
> +  # Keeps headers, PCLConfig.cmake and the propagated dependencies (and their
> +  # own dev outputs, vtk's in particular) out of the runtime closure.

```suggestion
```
This comment is not to relevant.
