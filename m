From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termdir: init at 0.14.0
Date: Sat, 29 Aug 2026 11:48:29 +0000
Message-ID: <556829.c5462250336@nixpkgs.nixlore.dev>
In-Reply-To: <556829@nixpkgs.nixlore.dev>
References: <556829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556829#issuecomment-5462250336
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt we should include this package in nixpkgs at this point.

https://github.com/NixOS/nixpkgs/blob/0191e42a36e20dce3eb7cc1ee0b760bb1897d916/pkgs/README.md?plain=1#L32-L40

- Project seems immature, not even 2 weeks old
- No upstream license statement from what I can tell
- Project has basically no upstream traction
- Commit history also doesn't inspire confidence, with almost all commit messages being just `ok`

> Like i dont even get what happened, i wanted it to my friends PC and he as a weird OS

In case it helps, the package doesn't need to be in nixpkgs to run on NixOS or other operating systems via Nix.
