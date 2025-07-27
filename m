From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/waydroid-script: init
Date: Sun, 27 Jul 2025 15:17:22 +0000
Message-ID: <428862.rc2234027378@nixpkgs.nixlore.dev>
In-Reply-To: <428862.patch.2061ae346971@nixpkgs.nixlore.dev>
References: <428862@nixpkgs.nixlore.dev> <428862.patch.2061ae346971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428862#discussion_r2234027378
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid-script/package.nix b/pkgs/by-name/wa/waydroid-script/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "casualsnek";
> +    repo = "waydroid_script";
> +    rev = "3e344b360f64f4a417c4f5e9a3b1aae3da9fdfb9";
> +    sha256 = "sha256-l4L11Ilz3Y2lmKceg0+ZROPADgqhOwxzR/8V+ffyTjY=";

```suggestion
    hash = "sha256-l4L11Ilz3Y2lmKceg0+ZROPADgqhOwxzR/8V+ffyTjY=";
```
