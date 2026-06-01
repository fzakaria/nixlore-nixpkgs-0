From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: 3.4.8 -> 3.4.10
Date: Mon, 01 Jun 2026 06:32:55 +0000
Message-ID: <526486.r4398893172@nixpkgs.nixlore.dev>
In-Reply-To: <526486@nixpkgs.nixlore.dev>
References: <526486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526486#pullrequestreview-4398893172
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Skimmed upstream changes,
- built on `x86_64-linux` and `aarch64-linux`
- ran `installedTests/libexec/installed-tests/SDL3/testautomation` on `x86_64-linux`

I ran into https://github.com/NixOS/nixpkgs/pull/526570 while building on my underpowered aarch64 builder (flaky), but that is an issue with 3.4.8 already, not blocking this PR.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
