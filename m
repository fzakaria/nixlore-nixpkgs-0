From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pypy: fix installPhase
Date: Mon, 15 Sep 2025 14:54:06 +0000
Message-ID: <442224.c3292606305@nixpkgs.nixlore.dev>
In-Reply-To: <442224@nixpkgs.nixlore.dev>
References: <442224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442224#issuecomment-3292606305
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to build bcrypt from pypy311_prebuilt, also failed
```
nix build nixpkgs#pythonInterpreters.pypy311_prebuilt.pkgs.bcrypt

error: Could not find _sysconfigdata*.py in /nix/store/fghx2758d4x885vdkr8866759gzdi0h0-pypy3_prebuilt-7.3.19/lib/pypy3.11
```

~~So i would consider it a matching bug of upstream bcrypt.~~
