From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Fri, 24 Apr 2026 13:51:13 +0000
Message-ID: <512100.rc3138130651@nixpkgs.nixlore.dev>
In-Reply-To: <512100.patch.fb964eb4a361@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.patch.fb964eb4a361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3138130651
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -317,20 +309,17 @@ rec {
> [...]
>      # config = "aarch64-apple-darwin14";
> -    darwinSdkVersion = "14.3";
> -    xcodeVer = "12.3";
> -    xcodePlatform = "iPhoneOS";
> -    useiOSPrebuilt = true;
> +    darwinSdkVersion = "14";
> +    darwinMinVersion = "14";
> +    xcodeVer = "12";

unsure if we want to bump this. I tested this stack against xcode 26.3 (that's the one I had installed) and in practice i'm unsure of anyone who wouldn't be on a later xcode version
