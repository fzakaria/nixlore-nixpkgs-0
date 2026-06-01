From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] various: migrate to finalAttrs pattern
Date: Mon, 01 Jun 2026 20:24:54 +0000
Message-ID: <524874.c4596218404@nixpkgs.nixlore.dev>
In-Reply-To: <524874@nixpkgs.nixlore.dev>
References: <524874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524874#issuecomment-4596218404
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @guylamar2006,

I'm writing this with my moderator hat on.

The [Nixpkgs automation policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) asks contributors to disclose what automation tools they've used to write non-trivial amounts of code. We think it's likely that this PR was written with the assistance of some sort of agent or script, and does not disclose this.

You've submitted several other PRs in recent months with similar breadth of scope:
* https://github.com/NixOS/nixpkgs/pull/519173
* https://github.com/NixOS/nixpkgs/pull/516961
* https://github.com/NixOS/nixpkgs/pull/514031

You've received feedback recently from reviewers, both asking you to disclose your use of automation (https://github.com/NixOS/nixpkgs/pull/524558#issuecomment-4550971187, https://github.com/NixOS/nixpkgs/pull/524261#issuecomment-4538660196) and asking you to refrain from large ‘various:’ PRs (https://github.com/NixOS/nixpkgs/pull/514031#issuecomment-4532634624, https://github.com/NixOS/nixpkgs/pull/484768#issuecomment-3812319461, https://github.com/NixOS/nixpkgs/pull/481410#issuecomment-3770249638). You have not responded to any of these comments, nor changed your behavior with respect to the automation policy or the scope of your PRs.

This is a problem. The Nixpkgs contribution process only works if reviewers can expect contributors to have an actual dialogue with them. A contributor who submits a large number of PRs is requesting a large amount of review time and labor from the community; in return for that time and labor, the contributor needs to be accessible and responsive. Your pattern of behavior is unacceptable in this respect.

Consider this a formal warning. Please make an effort to respond to your reviewers, going forward. In particular:
* Disclose your use of automation in PRs.
* Refrain from making treewide changes in large ‘various:’ PRs.

If you don't change your behavior, the next step is blocking your account from submitting PRs. We would much rather continue to benefit from your contributions, but we can't do that if we have no way of even communicating with you.

Regards,
rhendric, for the moderation team
