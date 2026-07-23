From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: remove fuse
Date: Thu, 23 Jul 2026 15:59:37 +0000
Message-ID: <542244.rc3639555365@nixpkgs.nixlore.dev>
In-Reply-To: <542244.patch.8af4a236d92b@nixpkgs.nixlore.dev>
References: <542244@nixpkgs.nixlore.dev> <542244.patch.8af4a236d92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542244#discussion_r3639555365
X-GitHub-Login: BatteredBunny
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

Shouldn't it still have fuse3 in the buildInputs? https://github.com/anacrolix/fuse/commit/9e1272bc0085f43eee36c2091516fbd48205bbd3#diff-fa8852c6988beb79b37dad5fbd5fcdd226350f0b8cba0edbe9181f75b71d3e23R59
