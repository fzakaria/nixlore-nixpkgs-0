From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix a lot of failures with Darwin sandbox
Date: Fri, 01 May 2026 21:35:29 +0000
Message-ID: <513476.c4361755558@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476#issuecomment-4361755558
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that, it makes it really hard to verify the PR, when I first need to build warp manually all the time, going around the sandbox - then building the remainder of the PR with the sandbox...

Ah, annoying yeah, need a sandwich. `warp` didn't stand out to me because all the others were also failing
```
nix-build --keep-going -A haskellPackages.warp
nix-build --keep-going -A haskellPackages.warp --option sandbox false
<original command>
```
