From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.14.0-unstable-2026-01-19 -> 0.16.2
Date: Fri, 15 May 2026 05:09:39 +0000
Message-ID: <520197.c4457062728@nixpkgs.nixlore.dev>
In-Reply-To: <520197@nixpkgs.nixlore.dev>
References: <520197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520197#issuecomment-4457062728
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have stable patches here: https://github.com/SUPERCILEX/clipboard-history/commits/stable/
> 
> It looks like this PR tries to use the unstable version and just remove the rust unstable feature flags? I don't see how that will compile. I'd recommend either sticking with the tag and unstable rust or using my stable rust commit rev.

This was just working around compiler errors:
It sets RUSTC_BOOTSTRAP to enable the nightly features flags.
Then i add the feature flags to the files the compiler complains about.

For me it does compile and i was able to start it,  but i might miss something. If you think this breaks your app i can close the PR.
