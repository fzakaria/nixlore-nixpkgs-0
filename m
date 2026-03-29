From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inject: 5.3.0 -> 5.3.0-unstable-2026-01-05
Date: Sun, 29 Mar 2026 20:05:03 +0000
Message-ID: <504717.rc3006704093@nixpkgs.nixlore.dev>
In-Reply-To: <504717.rc3006467036@nixpkgs.nixlore.dev>
References: <504717@nixpkgs.nixlore.dev> <504717.rc3006467036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504717#discussion_r3006704093
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inject/default.nix b/pkgs/development/python-modules/inject/default.nix

Yeah, I just thought the changes were small enough that choosing to bump was the best choice for fixing the build. The others were not so attractive.

1. Concocting a version of 3d525d0 that applies on the release
2. Making a pretty complicated sed in lieu of a patch
3. Disabling the package for Python 3.14

These all seemed worse. So I bumped the package.
