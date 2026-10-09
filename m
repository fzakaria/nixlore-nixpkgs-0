From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Fri, 09 Oct 2026 15:32:50 +0000
Message-ID: <512100.rc4231807967@nixpkgs.nixlore.dev>
In-Reply-To: <512100.rc4226796200@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.rc4226796200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r4231807967
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -293,21 +293,15 @@ rec {
> [...]
> -    # config = "x86_64-apple-darwin14";
> +    config = "aarch64-apple-ios-simulator";
>      darwinSdkVersion = "14.3";
> -    xcodeVer = "12.3";
> -    xcodePlatform = "iPhoneSimulator";
> -    darwinPlatform = "ios-simulator";
> -    useiOSPrebuilt = true;
> +    # useiOSPrebuilt = true;

Done, along with some other notes about the config changes I thought were relevant. lmk if I took up too many bullets; I think it should be OK, though (mostly my first time doing release notes in Nix not sure how strict it is. I followed the guidelines best I could).
