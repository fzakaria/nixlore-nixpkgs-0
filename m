From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sun, 01 Feb 2026 02:35:37 +0000
Message-ID: <485596.c3830131285@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#issuecomment-3830131285
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am thankful I somehow found this PR before merging, as otherwise this would have likely lead to an immediate revert. [...] But at an absolute minimum, please don't just ping pong PRs between you and your buddy without at least review requesting the existing `meta.maintainers`.

This may be just a wording issue, but I take offense at the accusation that "we're ping-ponging PRs" to bypass the usual review and ownership process. This was not ready for merge in any capacity at the time you blocked it, and neither of us intended to somehow usurp your authority on Forgejo. Hexa would at least be asked for a review before this is merged.

My intention was, as with most PRs in Nixpkgs, to fix something that someone would benefit from and hasn't already been done.

> Major parts of this actively conflict with ongoing work, I am sorry.

It's okay to have a plan for the future of this module and such, but please understand that I cannot peer into your mind nor go through the mostly inactive Forgejo room hunting for this plan. There are no PRs or issues related to this module that even mention a major refactor. If you'd like others to keep away from a module while the Forgejo team works on it, please open a tracking issue, and everyone will know how to contribute to your vision instead of opening disparate PRs like these.

I understand why you're blocking this, which is why this is closed, but I feel like you're assuming bad faith where there is none. I certainly hope you wouldn't have said the same to a new contributor.
