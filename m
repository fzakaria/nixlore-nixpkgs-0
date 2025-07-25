From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: config extend
Date: Fri, 25 Jul 2025 20:34:59 +0000
Message-ID: <428153.c3120268242@nixpkgs.nixlore.dev>
In-Reply-To: <428153@nixpkgs.nixlore.dev>
References: <428153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428153#issuecomment-3120268242
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfly Thanks for that information. OK, I thought what I was looking at seemed unrelated, but it's good to know for sure. I've noticed that the logs have changed each time I push to this branch, so I assume this is sort of slowly getting resolved by other maintainers as we speak.

I guess my strategy right now will be to just wait for the formatting errors to get resolved and then re-open and rebase my branch when that happens. A merge train/queue does sound like the fix for the future, but as for the old stuff I don't know of a way to expire jobs. Unless you add a new merge job that runs nxmt on everything before it gets merged and then figure out what fails from that, but that might just make a bigger problem.
