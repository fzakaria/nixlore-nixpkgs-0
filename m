From: "ynty" <ynty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: direnv
Date: Fri, 24 Apr 2026 13:05:47 +0000
Message-ID: <513019.c4313415467@nixpkgs.nixlore.dev>
In-Reply-To: <513019@nixpkgs.nixlore.dev>
References: <513019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513019#issuecomment-4313415467
X-GitHub-Login: ynty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can try to `codesign` related binaries in Nixpkgs as a workaround.

I'm new to Nix and don't know how many binaries should be `codesign`ed.

I've tried:
```sh
sudo codesign -s - -f /run/current-system/sw/bin/*
sudo codesign -s - -f /etc/profiles/per-user/<username>/bin/*
```
But it didn't work.
