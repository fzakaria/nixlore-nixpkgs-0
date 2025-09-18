From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbd: 2.8.0-unstable-2025-08-12 -> 2.9.0
Date: Thu, 18 Sep 2025 10:20:38 +0000
Message-ID: <443881.r3238659139@nixpkgs.nixlore.dev>
In-Reply-To: <443881@nixpkgs.nixlore.dev>
References: <443881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443881#pullrequestreview-3238659139
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, checked kbd. `kbd` itself builds just fine, and the upstream commits after the unstable version picked here are mostly just build system and test changes, nothing that should really affect the actual behavior of the package.

There were clang-related changes, but `pkgsLLVM.kbd` fails on some very early dependency, so testing that is not viable. Similarly, some audio webrtc thingy fails on the way to VM tests, so testing that isn't super viable either. I guess reading code will have to suffice here.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
