From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate buildPythonPackage to `finalAttrs`
Date: Sun, 19 Apr 2026 22:27:11 +0000
Message-ID: <510587.c4276967823@nixpkgs.nixlore.dev>
In-Reply-To: <510587@nixpkgs.nixlore.dev>
References: <510587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510587#issuecomment-4276967823
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since non-meta eval failures has an annoying tendency to sneak past ci, i took a crack at this with my collection of scripts

Any touched file not referenced in `packages.json` i checked manually

https://gist.github.com/pbsds/23c31378e803ec84852caff1b1773041

build failures match hydra

I read the full diff.

I'll go ahead and revert the merge-conflicting files and squash this.
