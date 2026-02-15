From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: move environment variables into env for structuredAttrs
Date: Sun, 15 Feb 2026 09:35:20 +0000
Message-ID: <489960.c3903983837@nixpkgs.nixlore.dev>
In-Reply-To: <489960@nixpkgs.nixlore.dev>
References: <489960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489960#issuecomment-3903983837
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi what is the impact / urgency of that?

Not urgent. I noticed it as part of attribute evaluation tests I do time to time (https://trofi.github.io/posts/309-listing-all-nixpkgs-packages.html). They frequently expose real bugs.

> why does lix even have `aws-sdk-cpp` in passthru?

Not sure. Maybe `lix` maintainers know: @lf- @9999years @Qyriad @RaitoBezarius
