From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: allow edition to be overridden
Date: Thu, 04 Jun 2026 15:01:14 +0000
Message-ID: <526560.c4623367569@nixpkgs.nixlore.dev>
In-Reply-To: <526560@nixpkgs.nixlore.dev>
References: <526560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526560#issuecomment-4623367569
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confused by the licensing bit, but I also don't understand it fully. I did find a thread in Pangolin's issues about licensing.

Some months ago they gated some features behind the managed/enterprise edition, after saying they would not. The OSS version remains free (as in FOSS), but the others are not. 

> I was hoping that simply adding the license for the unfree version was enough?

It is, you've done nothing wrong. I am just unwilling to (indirectly) maintain the enterprise edition. It will likely require more changes than this, since EE adds features such as pangolin ssh. 

> ... does that mean I can change this commit to remove the addition of the enterprise package, but still be able to override what set ends up running?

Yes, that's what the deletion suggestions were for :))
