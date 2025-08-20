From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_flex-ndax:_0.4-20240818_=E2=86=92_0.5-20250801.?= =?utf-8?q?0?=
Date: Wed, 20 Aug 2025 22:50:15 +0000
Message-ID: <430351.rc2289462112@nixpkgs.nixlore.dev>
In-Reply-To: <430351.patch.6df05c756006@nixpkgs.nixlore.dev>
References: <430351@nixpkgs.nixlore.dev> <430351.patch.6df05c756006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430351#discussion_r2289462112
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flex-ndax/package.nix b/pkgs/by-name/fl/flex-ndax/package.nix
> @@ -7,29 +7,30 @@
> [...]
>  
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
>      broken = stdenv.hostPlatform.isDarwin;
>      homepage = "https://github.com/kc2g-flex-tools/nDAX";
>      description = "FlexRadio digital audio transport (DAX) connector for PulseAudio";
> +    changelog = "https://github.com/kc2g-flex-tools/nCAT/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/kc2g-flex-tools/nDAX/releases/tag/v${finalAttrs.version}";
```
