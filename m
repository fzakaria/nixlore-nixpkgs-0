From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 16:44:34 +0000
Message-ID: <541746.c4994387335@nixpkgs.nixlore.dev>
In-Reply-To: <541746@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#issuecomment-4994387335
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I understand now. You were referring to the complete commit history, not only the final tree: the temporary `singlePluginTest = false` design should never have appeared in the test commit or any intermediate commit, and bpsync should be marked deprecated directly in its own follow-up commit.
When I said that this was old code which had already been removed, I was looking only at the final file, so I misunderstood your review.

I have reviewed the rewritten history and the additional `doCheck`, `lib.pipe`, and `GStreamer` test cleanups. They make sense to me. I also checked the current head locally: the package builds and all 78 single-plugin tests pass. Thanks @doronbehar for taking the time to make the history consistently reviewable.
