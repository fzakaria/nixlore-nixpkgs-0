From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_audiolib: fix build on darwin
Date: Sat, 08 Nov 2025 20:24:35 +0000
Message-ID: <459827.r3438587889@nixpkgs.nixlore.dev>
In-Reply-To: <459827@nixpkgs.nixlore.dev>
References: <459827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459827#pullrequestreview-3438587889
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you!
I'll wait for @marcin-serwin to approve this too before merging, they had a look too. But i don't see any more issues.
Built on `x86_64-linux` and `aarch64-darwin`. Darwin complains about non-determinism, but i don't care enough to block on this (nor do i have an idea of what the issue might be)

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
