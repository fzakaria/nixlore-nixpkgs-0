From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Wed, 11 Nov 2026 15:19:59 +0000
Message-ID: <574874.r5861049578@nixpkgs.nixlore.dev>
In-Reply-To: <574874@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#pullrequestreview-5861049578
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I’ve switched to fetcher v5, regenerated the pnpm dependency hash, squashed the commits and rebased on master.

Awesome, thanks!

> I’m probably being a bit overcautious about the CEF locale packs. How about we remove them with the next update unless we find a reason to keep them by then? I’d like to get this PR over the finish line for now, if that’s alright with you.

Sure, I'm okay with this.

Had one last look and everything LGTM. As an added bonus, the closure size is now down from ~1.22 GiB to ~869 MiB, which is very nice!

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
