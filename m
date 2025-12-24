From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Wed, 24 Dec 2025 21:15:28 +0000
Message-ID: <470774.c3690504747@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3690504747
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MattSturgeon I applied your suggestions in a new commit (since I have a hard time trying to squeeze it into the existing commits).
> 
> I hope that's ok, otherwise I can try going through it piece-by-piece.

Awesome, thanks!

A separate "fixup" commit does technically conflict with https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions:

> - Create one commit for each logical unit.
> - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case.
>   Use `git rebase -i`. See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.

So it'd be _better_ if the changes were squashed into the relevant commits, if possible. I try not to _block_ on relatively minor stuff, but still prefer we get it right when possible.
