From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: fix build
Date: Mon, 01 Sep 2025 08:48:34 +0000
Message-ID: <438551.c3241464755@nixpkgs.nixlore.dev>
In-Reply-To: <438551@nixpkgs.nixlore.dev>
References: <438551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438551#issuecomment-3241464755
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Versioned attributes are not allowed in python-packages.nix

`python-packages.nix` indeed contains versioned attributes:

https://github.com/NixOS/nixpkgs/blob/b4c2c57c31e68544982226d07e4719a2d86302a8/pkgs/top-level/python-packages.nix#L13952

> In fact, I suggest we add a new package python3Packages.rapidocr...

I'll make a new PR to do that. Maybe we can just fix open-webui's build in this PR.
