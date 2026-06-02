From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 02 Jun 2026 15:03:30 +0000
Message-ID: <446307.c4603741919@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4603741919
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are the chances that this PR is still likely to be merged at some point in the future? If it still might be, is there a rough ETA on that?

I don't know ._. It all depends on the people with merge-permission :P

> It's just that the Crowdsec web dashboard is now complaining about my security engine being out of date (v1.7.6 vs latest v1.7.8), and progress on this PR seems to have stalled somewhat.

I can bump that up. Let me bump it this later.

> With NixOS 26.05 now released, it seems that the Crowdsec module in stable is now newer than the one included with this PR (stable has v.1.7.7). And, if my understanding is correct, has the module in master now implemented some of the changes from this PR separately?

No, the master branch has nothing of this PR.

> But now it's not super clear to me whether or not this PR is still being actively maintained and whether the nixpkgs Crowdsec module maintainers are working together on this or not, and the offical plan is to eventual merge this PR, or whether it's simply a hopeful PR that might never be merged?

The current state is, that this PR is finished as it's now. Some things can be improved, but those aren't necessary in my opinion to block the merge process. I'd create some follow-up PRs after this (huge) one because I don't want to increase the size of this (already big) PR for smaller fixes... I'm mostly waiting for bug reports and for a review to merge this chunk.
I also posted this PR on the discourse for "PRs ready for review".
Also this PR is still maintained by me: Feel free to post any issues (preferable bugs (for now)) you find. I'll try to fix them as soon as possible :saluting_face:

> Apologies that I probably come across as impatient. I am mostly just confused and hoping for some clarity if at all possible. Cheers

No worries https://emojis.tornaxo7.de/pikaThink.png
