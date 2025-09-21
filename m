From: "semi710" <semi710@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: use makeBinaryWrapper to wrap mpv executable
Date: Sun, 21 Sep 2025 15:35:26 +0000
Message-ID: <444931.c3316071468@nixpkgs.nixlore.dev>
In-Reply-To: <444931@nixpkgs.nixlore.dev>
References: <444931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444931#issuecomment-3316071468
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just Tested on `aarch64-darwin`, Now it is working as expected.

Test command used:
```sh
$ nix build github:nixos/nixpkgs/pull/444931/head#mpv

$ open ./result/Applications/mpv.app
```
