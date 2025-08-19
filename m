From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchvision: add a lib output to expose the cpp library
Date: Tue, 19 Aug 2025 15:27:50 +0000
Message-ID: <434993.rc2285624098@nixpkgs.nixlore.dev>
In-Reply-To: <434993.rc2285494663@nixpkgs.nixlore.dev>
References: <434993@nixpkgs.nixlore.dev> <434993.rc2285494663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434993#discussion_r2285624098
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix

Being able to build https://github.com/pytorch/vision/blob/main/examples/cpp/run_model.cpp with Nix is probably a good test case.
