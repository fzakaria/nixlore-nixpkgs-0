From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbolyze: use pyproject = true, clean up
Date: Wed, 16 Jul 2025 17:18:05 +0000
Message-ID: <425835.c3079533356@nixpkgs.nixlore.dev>
In-Reply-To: <425835@nixpkgs.nixlore.dev>
References: <425835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425835#issuecomment-3079533356
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird that the patch wasn’t working; I usually check the contents of the patched source when working on something like this. Good catch though, it doesn’t look like it should work. 

Broadly, these changes look like an improvement, ~but since we disable tests on this package (I wasn’t trying to set them up due to their complexity when packaging this), please run a Gerbonara build and check the outputs - that acts as an end to end test for Gerbolyze.~ Whoops, had the dependency order reversed in my head.

Further, feel free to add yourself as a maintainer to the package if you’d like! I still use this and will maintain it, but this is great work!
