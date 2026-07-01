From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsjtz: 2.7.0-rc7-1.48 -> 2.0.16
Date: Wed, 01 Jul 2026 04:42:50 +0000
Message-ID: <536652.rc3503329812@nixpkgs.nixlore.dev>
In-Reply-To: <536652.rc3501094720@nixpkgs.nixlore.dev>
References: <536652@nixpkgs.nixlore.dev> <536652.rc3501094720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536652#discussion_r3503329812
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
> @@ -1,30 +1,29 @@
> [...]
>    wsjtx,
>  }:
>  
>  wsjtx.overrideAttrs (
>    finalAttrs: old: {
>      pname = "wsjtz";
> -    version = "2.7.0-rc7-1.48";
> +    version = "2.0.16";

No, I think this is a version number confusion by the development team. The previous 2.7 should have indicated that it was based on WSJT-X 2.7 and the current version number of WSJT-Z is 1.48, while the current 2.0 was just released on GitHub last week, and the release note claims that it is based on WSJT-X 3.0.
