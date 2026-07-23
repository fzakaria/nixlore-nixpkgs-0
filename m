From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: remove fuse
Date: Thu, 23 Jul 2026 21:41:43 +0000
Message-ID: <542244.rc3641564989@nixpkgs.nixlore.dev>
In-Reply-To: <542244.rc3639555365@nixpkgs.nixlore.dev>
References: <542244@nixpkgs.nixlore.dev> <542244.rc3639555365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542244#discussion_r3641564989
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -3,29 +3,49 @@
> [...]
>      tag = "v${finalAttrs.version}";
>      hash = "sha256-Urj1BG3XGhSroaa9pl9NGiKj38J1P+H9sA7noGwIhdc=";
>    };
>  
> -  vendorHash = "sha256-aqHjSTVVxBbaHAZZNQaFbftN0Hbl/+7wgk5uFM664po=";
> +  vendorHash = "sha256-6Y9wzK0NMG/iJMR0eQFu20x4hKidJjwFv3Yx+BVNMTg=";
>  
> -  buildInputs = [

Hi,

Yes fuse is enable by default on 26.05 but is disable by default in 26.11.
And plakar don't need fuse for build.

Best Regards
