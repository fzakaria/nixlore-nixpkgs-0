From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oasdiff: init at 1.35.0
Date: Thu, 29 Oct 2026 05:50:44 +0000
Message-ID: <580200.c6489111224@nixpkgs.nixlore.dev>
In-Reply-To: <580200@nixpkgs.nixlore.dev>
References: <580200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580200#issuecomment-6489111224
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my experience on nixpkgs there isn't an expectation for an approval from another person or not to self-merge (and there are more core/critical packages changes like linux kernel updates that regularly get merged without approval or interaction from another person other that the author)

Double checking the commiter responsabilities/expectations it is explictly allowed:

> Merging your own PRs is acceptable.
>   Don't do so to avoid community discussion.
>   Don't do so and break things. Again, you are responsible for what you merge.

From the current [HEAD](https://github.com/NixOS/nixpkgs-committers/blob/53e1e80561bae68d0b0a03191c0e4f1bd96aeab5/README.md) of https://github.com/NixOS/nixpkgs-committers

Currently there is a need of more reviewers and more reviews of existing PRs. However I made an oversight of not checking/searching first for existing PRs introducing oasdiff and will make a more diligent effort in the future to search for previous PRs before opening one myself (regardless of the change, initing a new package or changing an existing package/NixOS module)

Thanks for the feedback, I think this might have negatively impacted the experience of zlatkoc and I will apologies with them and offer to help them get set up as maintainer of this package. (Using them as a neutral pronoun due to the user not having listed pronouns in their profile)

EDIT: https://github.com/NixOS/nixpkgs/pull/571231#issuecomment-6489211848

The accounts are due to upstreaming a change from a work account that is isolated from my personal account. (On separate computers and no accounts being shared between them)
