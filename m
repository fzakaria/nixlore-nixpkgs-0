From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_flex-ncat:_0.5-2025031901_=E2=86=92_0.6-2025080?= =?utf-8?q?1.0?=
Date: Sat, 23 Aug 2025 13:39:18 +0000
Message-ID: <430349.rc2296076844@nixpkgs.nixlore.dev>
In-Reply-To: <430349.rc2289462485@nixpkgs.nixlore.dev>
References: <430349@nixpkgs.nixlore.dev> <430349.rc2289462485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430349#discussion_r2296076844
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flex-ncat/package.nix b/pkgs/by-name/fl/flex-ncat/package.nix
> @@ -5,26 +5,27 @@
> [...]
> +  vendorHash = "sha256-daMeYk64xzDPIyZl7SdXaQbu2Dvdw/yVV87/8Agvxk0=";
>  
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
>      homepage = "https://github.com/kc2g-flex-tools/nCAT";
>      description = "FlexRadio remote control (CAT) via hamlib/rigctl protocol";
> +    changelog = "https://github.com/kc2g-flex-tools/nDAX/releases/tag/v${finalAttrs.version}";

Thank you for noticing. Looks like I mixed up the changes with #430351.
