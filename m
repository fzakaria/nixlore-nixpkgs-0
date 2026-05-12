From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 15.0.1 -> 15.0.2
Date: Tue, 12 May 2026 16:27:47 +0000
Message-ID: <519405.c4432632864@nixpkgs.nixlore.dev>
In-Reply-To: <519405@nixpkgs.nixlore.dev>
References: <519405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519405#issuecomment-4432632864
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @6543 why did you add the _backport staging-26.05_ label?
> 
> because 26.05 is already branched out and so it would not get the security fix...

`staging-26.05` has been branched-off `staging`, yes.
`release-26.05` has not been branched-off `master` yet. As per #503391, this is scheduled to happen a week from now, on 2026-05-18.

All changes that make it into `master` before `release-26.05` branch-off will be included in `release-26.05`.

https://github.com/NixOS/nixpkgs/blob/a02c1e1578e594c4d0071414716f294b5ee53f84/CONTRIBUTING.md#staging tries to explain the relationship between `master`, `staging` and `staging-next`. The same applies to `release-26.05`, `staging-26.05` and `staging-next-26.05`.
