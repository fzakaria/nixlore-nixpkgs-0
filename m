From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchvision: add a lib output to expose the cpp library
Date: Tue, 19 Aug 2025 14:40:11 +0000
Message-ID: <434993.rc2285494663@nixpkgs.nixlore.dev>
In-Reply-To: <434993.patch.baccbc871702@nixpkgs.nixlore.dev>
References: <434993@nixpkgs.nixlore.dev> <434993.patch.baccbc871702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434993#discussion_r2285494663
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix

I suspect `setup.py` doesn't actually run the relevant parts of cmake/cmake-generated build system. There should be some `*.cmake` files in the output judging by the install statements in cmakelists
