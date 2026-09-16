From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pprof: 0-unstable-2026-03-02 -> 0-unstable-2026-09-03
Date: Wed, 16 Sep 2026 08:11:57 +0000
Message-ID: <559856.c5694253578@nixpkgs.nixlore.dev>
In-Reply-To: <559856@nixpkgs.nixlore.dev>
References: <559856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559856#issuecomment-5694253578
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the aarch64-darwin build fails because the test suite tries to bind localhost, which fails in the sandbox. Could you add `__darwinAllowLocalNetworking = true;` to the derivation?
