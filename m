From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cef-binary: 142.0.10 -> 147.0.10
Date: Sun, 26 Apr 2026 18:55:44 +0000
Message-ID: <513755.c4322754926@nixpkgs.nixlore.dev>
In-Reply-To: <513755@nixpkgs.nixlore.dev>
References: <513755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513755#issuecomment-4322754926
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few other packages based on CEF currently pin CEF, and therefore Chromium, to ancient versions because they haven't been updated in a long time. Imo we should work towards removing pins of security-critical components like Chromium where possible. In fact, I was explicitly discouraged from pinning CEF in a [previous PR](https://github.com/NixOS/nixpkgs/pull/468728#discussion_r2793392476). I also expected issues when unpinning CEF in that PR, but that was unwarranted, minus a minor patch I had to vendor.

I'm not a CEF expert, but looking at upstream cef-rs, the compatibility guarantees between cef-rs and CEF don't seem to be documented, so maybe it's worth a try? Of course I'm not sure how much work this would be for graphite, specifically. Just wanted to get your opinion on this before I sink too much time into this, maybe you've seen this issue before.
