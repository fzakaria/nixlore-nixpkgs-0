From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/tenstorrent: init
Date: Thu, 22 Oct 2026 00:30:24 +0000
Message-ID: <569761.c6329697591@nixpkgs.nixlore.dev>
In-Reply-To: <569761@nixpkgs.nixlore.dev>
References: <569761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569761#issuecomment-6329697591
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Joining the team
Sorry, while we were focused on that administrative part, we haven't asked if anyone else wanted to join that `tenstorrent` team?
@mert-kurttutan? @iedame? anyone else interested?

AFAIU this is mainly to:
1. get notified of any new PR touching `tenstorrent`-related packages, and
2. be [allowed to merge some of those PRs](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#nixpkgs-merge-bot) for those of us without the commit bit.

Knowing that it's technically possible and perfectly fine to keep/add yourselves out of that team as maintainers of just the packages you select.

### Project board
I just learnt about the existence of https://github.com/NixOS/nixpkgs/pull/444813 because I was explicitly curious about `tt-mlir`, so I've taken the initiative to create a Github Project: https://github.com/orgs/NixOS/projects/122/views/1 dedicated to the `tenstorrent` team (since I previously noticed that [the `cuda-maintainers` team has one](https://github.com/orgs/NixOS/projects/27/views/1)), in the hope that it would help to better signal to each others what kind of help is needed where. (I myself am only a junior reviewer there, big up at least (AFAIK) to @RossComputerGuy and @liberodark for their work and TLC on those Tenstorrent packages).

I drafted an ad hoc list of status and views trying to match those needs, but that's obviously up for discussion and change. And obviously if no one feels the need to use that Github Project, that's fine too, I'm just exploring the possibilities and proposing.

I've looked into other projects and though it's possible to automatically add PRs or issues to a Github Project based on labels, I've not found a way to do the same based on the maintainers of packages or even the title of PRs and issues (`in:title` is not supported in the query of the ["Auto-add to project" workflow](https://github.com/orgs/NixOS/projects/122/workflows)), so unless someone comes up with some Github action to the rescue, I guess the linking of PRs and issues to that Github Project will have to be done manually (on the right side of a PR or issue).

Cheers,
