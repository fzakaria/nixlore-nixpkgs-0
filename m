From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_replaceVarsWith:_make_pname=E2=89=88name?=
Date: Fri, 21 Aug 2026 15:24:14 +0000
Message-ID: <554845.c5371850455@nixpkgs.nixlore.dev>
In-Reply-To: <554845@nixpkgs.nixlore.dev>
References: <554845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554845#issuecomment-5371850455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would make changing from name to pname, and setting version on some uses of replaceVarsWith produce the same binary name, which would make staging not break, if such changes were to be applied.

Can you test this? I would recommend to run diffoscope on the store path before and after.

> And if I understood #485742 correctly, it's desired to set pname + version for all packages.

yep

> Although I'm not exactly sure if this is wanted as is.
> 
> I don't know if the commit title is correct as is, so that would also be appreciated, and review-requesting everyone who approved #545009 to get their thoughts.

I am not sure what double squiggle lines mean, probably something math.
