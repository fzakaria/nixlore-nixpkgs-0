From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pingouin: init at 0.6.1
Date: Sun, 21 Jun 2026 11:51:20 +0000
Message-ID: <528779.rc3448359535@nixpkgs.nixlore.dev>
In-Reply-To: <528779.patch.c67d9af39c06@nixpkgs.nixlore.dev>
References: <528779@nixpkgs.nixlore.dev> <528779.patch.c67d9af39c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528779#discussion_r3448359535
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pingouin/default.nix b/pkgs/development/python-modules/pingouin/default.nix

This dependence requires you to put the pandas-flavor commit before the pingouin commit.
