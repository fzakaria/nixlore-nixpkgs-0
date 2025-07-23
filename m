From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: fix build, enable most tests
Date: Wed, 23 Jul 2025 17:02:03 +0000
Message-ID: <427800.rc2226178657@nixpkgs.nixlore.dev>
In-Reply-To: <427800.rc2226170277@nixpkgs.nixlore.dev>
References: <427800@nixpkgs.nixlore.dev> <427800.rc2226170277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427800#discussion_r2226178657
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/0003-tests-replace-libgl-runtime-lookup-with-build-time-l.patch b/pkgs/development/python-modules/imageio/0003-tests-replace-libgl-runtime-lookup-with-build-time-l.patch

The only actual change is to rebase it so that it applies cleanly (no fuzzing.)

I prefer patches to be in `git format-patch` format, exported like so:
```
git format-patch --zero-commit --signoff --minimal --full-index --no-signature <tag>
```
Can revert if you think it ought to be completely minimal.
