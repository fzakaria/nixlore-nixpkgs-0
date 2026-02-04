From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.klayout: 0.30.4.post1 -> 0.30.5
Date: Wed, 04 Feb 2026 22:40:49 +0000
Message-ID: <482632.c3850102347@nixpkgs.nixlore.dev>
In-Reply-To: <482632@nixpkgs.nixlore.dev>
References: <482632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482632#issuecomment-3850102347
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gonsolo do you own (or have access to), by any chance, powerful-enough hardware to run `nixpkgs-review` on this one?

I can try to run it overnight. That would be only x86_64 Linux. I skimmed through some failures at https://github.com/gonsolo/nixpkgs-review-gha/actions, one was a failing test for arrow-cpp, one an ancient "extern atan2();" declaration in xcircuit, all unrelated to this PR. Would a successful run on x86_64 Linux be enough to get this merged?
