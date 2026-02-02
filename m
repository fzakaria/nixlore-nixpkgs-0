From: "savedra1" <savedra1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: 1.1.0 -> 1.2.1
Date: Mon, 02 Feb 2026 14:09:10 +0000
Message-ID: <484504.c3835360448@nixpkgs.nixlore.dev>
In-Reply-To: <484504@nixpkgs.nixlore.dev>
References: <484504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484504#issuecomment-3835360448
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should probably be split into 3 commits:
> - update
> - refactor (The creation of the let looks very redundant to me, these seem all like things that can be inline)
> - adding of enable options

Hi @jopejoe1,

Thanks for the review.

Just curious, what is the need for the 3 separate commits? As this package would no longer function properly without all three once updated, I can't think of an instance where isolating one of the three would be useful. Is it just for more self-explanatory history? 

Happy to refactor to remove the let if you think that's best.
