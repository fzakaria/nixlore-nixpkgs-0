From: "eccgecko" <eccgecko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 02 Jun 2026 13:53:17 +0000
Message-ID: <446307.c4603081516@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4603081516
X-GitHub-Login: eccgecko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are the chances that this PR is still likely to be merged at some point in the future? If it still might be, is there a rough ETA on that?

It's just that the Crowdsec web dashboard is now complaining about my security engine being out of date (v1.7.6 vs latest v1.7.8), and progress on this PR seems to have stalled somewhat.

With NixOS 26.05 now released, it seems that the Crowdsec module in stable is now newer than the one included with this PR (stable has v.1.7.7). And, if my understanding is correct, has the module in master now implemented some of the changes from this PR separately?

The current state of this PR is all a bit confusing for me tbh. I thought I was doing the right thing by setting up my new NixOS system to use this PR's Crowdsec module from the very beginning, rather than having to migrate later; and in doing so, was also getting early access to needed changes to the Module.

But now it's not super clear to me whether or not this PR is still being actively maintained and whether the nixpkgs Crowdsec module maintainers are working together on this or not, and the offical plan is to eventual merge this PR, or whether it's simply a hopeful PR that might never be merged?

Apologies that I probably come across as impatient. I am mostly just confused and hoping for some clarity if at all possible. Cheers
