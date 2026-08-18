From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6ct: add kdeSupport patch
Date: Tue, 18 Aug 2026 10:41:03 +0000
Message-ID: <553358.c5327035757@nixpkgs.nixlore.dev>
In-Reply-To: <553358@nixpkgs.nixlore.dev>
References: <553358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553358#issuecomment-5327035757
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Shouldn't we use the upstream MR here? [opencode.net/trialuser/qt6ct/-/merge_requests/9](https://www.opencode.net/trialuser/qt6ct/-/merge_requests/9)
> > 
> > 
> > The author of this patch and the author of PR are the same person :D so there is no difference in the code
> 
> From what I could tell there were differences at a glance. Sadly I haven't had time to look into it yet.

I looked more closely.  The patch contains everything that was in the PR and a little more. 
These are mainly minor reworkings in the build system for new versions of Qt, safer loading of palettes (returning nullptr in some places), improved theme updating in runtime and getting fonts was done more intelligently
