From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winboat: Fix build by specifying dependency versions
Date: Wed, 25 Mar 2026 09:18:30 +0000
Message-ID: <503185.c4124968360@nixpkgs.nixlore.dev>
In-Reply-To: <503185@nixpkgs.nixlore.dev>
References: <503185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503185#issuecomment-4124968360
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[0001-Winboat-Update-build-unpinning-nodejs-and-pinning-El.patch](https://github.com/user-attachments/files/26237285/0001-Winboat-Update-build-unpinning-nodejs-and-pinning-El.patch)

I've went ahead and made the modifications I've suggested, alongside removing the pin for nodejs25.

you can `git reset --soft HEAD~1` `git stash` followed by `git am /path/to/001......-pinning-El.patch` to apply it

regarding the nixpkgs-review, not quite sure what's off but I've tested this patch so I'll approve it once you push it and we'll let the the other workflows run.
