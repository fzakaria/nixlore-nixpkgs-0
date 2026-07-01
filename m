From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryfs: fix static build and tests
Date: Wed, 01 Jul 2026 07:32:14 +0000
Message-ID: <530314.c4851511969@nixpkgs.nixlore.dev>
In-Reply-To: <530314@nixpkgs.nixlore.dev>
References: <530314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530314#issuecomment-4851511969
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > could be removed before 26.11 releases due to its dependence on `fuse2`.
> 
> No, `cryfs` depends on `fuse` which is FUSE 3.

`pkgs.fuse` is FUSE 2.
