From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Thu, 04 Dec 2025 14:04:57 +0000
Message-ID: <466331.c3612424734@nixpkgs.nixlore.dev>
In-Reply-To: <466331@nixpkgs.nixlore.dev>
References: <466331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331#issuecomment-3612424734
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to split like this now:
- All deprecations (this PR)
- All src updates and src build fixes
- (The follow up PR later to clear TODOs and remove things for 26.05)

I rebased and removed all updates from this PR. Will do src-updates in a follow-up then when 2025.3 is released and we can do bin updates using #463570.

All changes previously on this PR can be found here for reference for the future src PR (mostly a reminder for me :) ): https://github.com/theCapypara/nixpkgs/tree/jetbrains-oss-bak

From my point of view this is ready to be reviewed & merged. I'd like some opinions on the backport-ability.
