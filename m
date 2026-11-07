From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyreqwest: fix build with system libs
Date: Sat, 07 Nov 2026 21:15:43 +0000
Message-ID: <584288.rc4503775779@nixpkgs.nixlore.dev>
In-Reply-To: <584288.rc4503759813@nixpkgs.nixlore.dev>
References: <584288@nixpkgs.nixlore.dev> <584288.rc4503759813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584288#discussion_r4503775779
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyreqwest/default.nix b/pkgs/development/python-modules/pyreqwest/default.nix
> @@ -16,6 +18,7 @@
>    syrupy,
>    trustme,
>    yarl,
> +  zstd-c,

I've been getting conflicting information on this (see above). I'd prefer to not battle on this, and just merge it to fix the failure. Changing it is a 0 rebuild operation and can be done later.
