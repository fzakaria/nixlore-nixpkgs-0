From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_CloudCompare_2.13.2_=E2=86=92_master?=
Date: Mon, 17 Aug 2026 04:04:07 +0000
Message-ID: <553490.c5311628894@nixpkgs.nixlore.dev>
In-Reply-To: <553490@nixpkgs.nixlore.dev>
References: <553490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553490#issuecomment-5311628894
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another idea though, maybe a fetchpatch up to a commit that solves big issues with current releases? Would be a big patch so might slow down build. What do you think?

The size of a patch has no effect on the build time in nix; any change is a full CloudCompare rebuild. So I'd rather use the proper upstream beta version without patching around in it.
