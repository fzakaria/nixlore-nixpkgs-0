From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yb: 0.4.2 -> 0.5.2
Date: Mon, 12 Oct 2026 18:49:27 +0000
Message-ID: <572336.c6130535877@nixpkgs.nixlore.dev>
In-Reply-To: <572336@nixpkgs.nixlore.dev>
References: <572336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572336#issuecomment-6130535877
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Can you please split this change in two commits (or even PRs)? Or are they really coupled?"

@GaetanLepage , Indeed, yb 0.5.0 moved the tier-2 test suites from test targets to binaries, so the previous harness derivation can't build any 0.5.x release; that's why I kept the bump and the harness change together. However, I can separate the vm-test fix.

I'll rework the PR to have the `finalAttrs.src.rev` correction + separate the vm-test fix in a separate commit.
