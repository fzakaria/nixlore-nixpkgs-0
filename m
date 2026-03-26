From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glibc: 2.42 -> 2.43
Date: Thu, 26 Mar 2026 14:09:32 +0000
Message-ID: <502924.c4135183746@nixpkgs.nixlore.dev>
In-Reply-To: <502924@nixpkgs.nixlore.dev>
References: <502924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924#issuecomment-4135183746
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for delaying, I think might be beneficial anyway.

The release is only two months old, so packages often haven't caught up yet in nixpkgs.  Lots may get fixed "by itself" on nixpkgs level just by waiting, though I can only guess how this progression looks like.  As an example, in my upstream CI we only found glibc-2.43 regressions this week, and release won't be immediate (even if bump in nixpkgs would follow immediately in this case).
