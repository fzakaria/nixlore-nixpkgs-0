From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: drop, replace with floorp-bin; init at 12.1.4
Date: Thu, 04 Sep 2025 14:12:32 +0000
Message-ID: <439994.r3185392324@nixpkgs.nixlore.dev>
In-Reply-To: <439994@nixpkgs.nixlore.dev>
References: <439994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439994#pullrequestreview-3185392324
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Upstream became pretty much unfeasible to build from source starting with the 12.x release line, so let's replace it with a `-bin` variant.

Yeah... I tried to do the same for chaotic-nyx, but also found out that deno-only projects cannot really get vendored... it's a shame. I also cannot test darwin, but since it's a binary package I think a successful build is enough to me.

I did provide some feedback, but that's far from a blocker to me. Looks good for the most part. Thanks!

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
