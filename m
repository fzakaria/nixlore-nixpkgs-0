From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchvision: add a lib output to expose the cpp library
Date: Tue, 19 Aug 2025 15:27:16 +0000
Message-ID: <434993.rc2285622279@nixpkgs.nixlore.dev>
In-Reply-To: <434993.rc2285494663@nixpkgs.nixlore.dev>
References: <434993@nixpkgs.nixlore.dev> <434993.rc2285494663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434993#discussion_r2285622279
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix

Yea, I was a little sus it was this simple. I think for `torchvision`, getting all the C stuff (header files, `.so`s, etc) it's more work.
