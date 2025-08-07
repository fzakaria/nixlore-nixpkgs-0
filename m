From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Thu, 07 Aug 2025 15:39:39 +0000
Message-ID: <430636.rc2260716455@nixpkgs.nixlore.dev>
In-Reply-To: <430636.r3097672441@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev> <430636.r3097672441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#discussion_r2260716455
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/testing/test_baseline.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/testing/test_baseline.py
> @@ -1,153 +0,0 @@
> -import subprocess

The tests around the generated configuration and not generating any warnings here seem nice. Are they not worth preserving in some form? Maybe we could move those checks into a NixOS test to avoid having to do a bunch of mocking here?
