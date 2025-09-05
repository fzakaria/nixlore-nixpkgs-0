From: "aravinda0" <aravinda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.qtile-bonsai: 0.5.0 -> 0.6.0
Date: Fri, 05 Sep 2025 14:34:11 +0000
Message-ID: <440121.rc2325274263@nixpkgs.nixlore.dev>
In-Reply-To: <440121.patch.0a1b8b83172e@nixpkgs.nixlore.dev>
References: <440121@nixpkgs.nixlore.dev> <440121.patch.0a1b8b83172e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440121#discussion_r2325274263
X-GitHub-Login: aravinda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-bonsai/default.nix b/pkgs/development/python-modules/qtile-bonsai/default.nix
> @@ -7,27 +7,26 @@
>    strenum,

This should also be removed now. As of v0.6.0 the officially supported Python versions are >=3.12, and so the package code is already updated to directly import `strenum` stuff from the `enum` module in the stdlib.
