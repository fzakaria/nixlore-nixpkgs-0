From: "SUPERCILEX" <SUPERCILEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.14.0-unstable-2026-01-19 -> 0.16.2
Date: Thu, 14 May 2026 23:34:49 +0000
Message-ID: <520197.c4455587888@nixpkgs.nixlore.dev>
In-Reply-To: <520197@nixpkgs.nixlore.dev>
References: <520197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520197#issuecomment-4455587888
X-GitHub-Login: SUPERCILEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have stable patches here: https://github.com/SUPERCILEX/clipboard-history/commits/stable/

It looks like this PR tries to use the unstable version and just remove the rust unstable feature flags? I don't see how that will compile. I'd recommend either sticking with the tag and unstable rust or using my stable rust commit rev.
