From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uutils-coreutils: 0.8.0 package size 100x larger
Date: Wed, 08 Apr 2026 05:34:05 +0000
Message-ID: <507675.c4204060854@nixpkgs.nixlore.dev>
In-Reply-To: <507675@nixpkgs.nixlore.dev>
References: <507675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507675#issuecomment-4204060854
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our builds also pull from cache.nixos.org.
Can you try to run one of the commands we ran?

E.G.:

```
nix build github:nixos/nixpkgs/nixpkgs-unstable#uutils-coreutils-nonprefix ; ls -li result/bin | head -n 5
```
