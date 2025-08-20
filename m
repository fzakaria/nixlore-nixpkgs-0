From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tutanota-desktop: 299.250725.1 -> 301.250806.1, adopt
Date: Wed, 20 Aug 2025 21:29:04 +0000
Message-ID: <435402.rc2289342972@nixpkgs.nixlore.dev>
In-Reply-To: <435402.patch.f1bd6cc58327@nixpkgs.nixlore.dev>
References: <435402@nixpkgs.nixlore.dev> <435402.patch.f1bd6cc58327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435402#discussion_r2289342972
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
> @@ -46,7 +46,7 @@ appimageTools.wrapType2 rec {
>      changelog = "https://github.com/tutao/tutanota/releases/tag/tutanota-desktop-release-${version}";
>      license = lib.licenses.gpl3Only;
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> -    maintainers = [ lib.maintainers.awwpotato ];
> +    maintainers = [ lib.maintainers.awwpotato lib.maintainers.s0ssh ];

```suggestion
    maintainers = with lib.maintainers; [ awwpotato s0ssh ];
```
