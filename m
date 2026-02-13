From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] js8call: replace with js8call-improved
Date: Fri, 13 Feb 2026 01:33:21 +0000
Message-ID: <489709.r3794589450@nixpkgs.nixlore.dev>
In-Reply-To: <489709@nixpkgs.nixlore.dev>
References: <489709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489709#pullrequestreview-3794589450
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Okay, done. That simplified my later cherry-picks, but now package `cloudlog` is left without a maintainer, is that okay or should I also cherry-pick [73197c5](https://github.com/NixOS/nixpkgs/commit/73197c5a15ed91595109fc3e6a12c0112292a4e9)?
> 
> [567e8df](https://github.com/NixOS/nixpkgs/commit/567e8dfd8eddc5468e6380fc563ab8a27422ab1d) causes hundreds of conflicts so I skipped that one.

Looks good! I wouldnt worry about `cloudlog`

> https://github.com/NixOS/nixpkgs/commit/567e8dfd8eddc5468e6380fc563ab8a27422ab1d causes hundreds of conflicts so I skipped that one.

Ya I figured :laughing: I tried to warn you in my comment in my origin comment:

"I believe we can omit the treewide commit: https://github.com/NixOS/nixpkgs/commit/567e8dfd8eddc5468e6380fc563ab8a27422ab1d since it seems to be backported to release-25.11 already https://github.com/NixOS/nixpkgs/commit/cca3b04b44a5c57502fe2440cc3d2114779cc40c (although different according to git which I didnt dig into why)"

Reviewed-by: sarcasticadmin <sarcasticadmin@users.noreply.github.com>
