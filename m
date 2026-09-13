From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] consul: 1.22.7 -> 2.0.4
Date: Sun, 13 Sep 2026 11:55:35 +0000
Message-ID: <562640.c5653104154@nixpkgs.nixlore.dev>
In-Reply-To: <562640@nixpkgs.nixlore.dev>
References: <562640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562640#issuecomment-5653104154
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I get it now:

> Difference between [9ac6c40](https://github.com/NixOS/nixpkgs/commit/9ac6c406feac528067390caf784234d182545d3c) and original [bf54603](https://github.com/NixOS/nixpkgs/commit/bf546038f89a0116b479f629f160422b9af06a06) may warrant inspection.

The bot is saying that it isn't a clean cherry-pick, because the versions are different. Indeed the commit message is misleading, because it says `consul: 2.0.3 -> 2.0.4` when in fact it's `1.22.7 -> 2.0.4` here.

@RumBugen Could you update the commit message accordingly?
