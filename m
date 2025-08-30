From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subliminal: fix build, python3Packages.knowit: init at 0.5.11
Date: Sat, 30 Aug 2025 01:25:35 +0000
Message-ID: <437373.rc2311723563@nixpkgs.nixlore.dev>
In-Reply-To: <437373.rc2311671032@nixpkgs.nixlore.dev>
References: <437373@nixpkgs.nixlore.dev> <437373.rc2311671032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437373#discussion_r2311723563
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/knowit/default.nix b/pkgs/development/python-modules/knowit/default.nix

You could use `fetchurl` to fetch http://downloads.sourceforge.net/project/matroska/test_files/matroska_test_w1_1.zip and then patch `_videos()` so it doesn't download the file.
