From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stats: fix app bundle signing; 2.12.7 -> 3.0.3
Date: Mon, 08 Jun 2026 10:59:27 +0000
Message-ID: <529479.rc3372655878@nixpkgs.nixlore.dev>
In-Reply-To: <529479.patch.fc4dd33f627b@nixpkgs.nixlore.dev>
References: <529479@nixpkgs.nixlore.dev> <529479.patch.fc4dd33f627b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529479#discussion_r3372655878
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -312,12 +316,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        "Stats/Supporting Files/Assets.xcassets"
>  
> -    actool \
> -      --compile "$app/Contents/Frameworks/Kit.framework/Resources" \
> -      --platform macosx \
> -      --minimum-deployment-target 14.0 \
> -      "Kit/Supporting Files/Assets.xcassets"
> -

Kit no longer ships its own asset catalog in Stats 3.x
