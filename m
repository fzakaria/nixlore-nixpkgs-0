From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation: fix handling of user activation
Date: Sun, 17 May 2026 18:55:23 +0000
Message-ID: <521094.c4472164051@nixpkgs.nixlore.dev>
In-Reply-To: <521094@nixpkgs.nixlore.dev>
References: <521094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521094#issuecomment-4472164051
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @r-vdp don't get me wrong, I do agree that your fix is something that should be merged!
> 
> My current understanding however is that both stc-ng changes are orthogonal, i.e. it's both correct that X-* needs to be honored for unit migrations, at the same time unit migration shouldn't be considered at all for units from `systemd.packages`, no?
> 
> In other words, the way I see it, both PRs fix a common symptom on their own, but IMHO the things both change are correct and should thus land. Or am I missing something?

Yeah, I got that. Check my [comment here](https://github.com/NixOS/nixpkgs/pull/517768#discussion_r3255305504) for why I think we should keep the first two commits from this PR, but replace the third one by mine.
