From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_flex-ncat:_0.5-2025031901_=E2=86=92_0.6-2025080?= =?utf-8?q?1.0?=
Date: Sun, 03 Aug 2025 05:43:40 +0000
Message-ID: <430349.rc2249544093@nixpkgs.nixlore.dev>
In-Reply-To: <430349.patch.adfa3fbab8e9@nixpkgs.nixlore.dev>
References: <430349@nixpkgs.nixlore.dev> <430349.patch.adfa3fbab8e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430349#discussion_r2249544093
X-GitHub-Login: kachick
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
> +    changelog = "https://github.com/kc2g-flex-tools/nDAX/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/kc2g-flex-tools/nDAX/releases/tag/v${finalAttrs.version}";
```

It seems a same pattern of https://github.com/NixOS/nixpkgs/pull/423741#discussion_r2194999365
