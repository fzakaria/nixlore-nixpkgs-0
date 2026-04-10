From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: add passthru & improve installPhase
Date: Fri, 10 Apr 2026 15:20:30 +0000
Message-ID: <508532.c4224797703@nixpkgs.nixlore.dev>
In-Reply-To: <508532@nixpkgs.nixlore.dev>
References: <508532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508532#issuecomment-4224797703
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In addition to inline comments, please also split the PR into a series of commits, one commit per logical change (e.g. one commit to introduce a version check; another for `.desktop` attribute alignment, etc.)

Before I proceed with the multi-commit split, can we iterate to a version with which you're pleased? And then I'll do the split.
Reason why I congested everything into a single commit is because that is what I saw with other packages, where everyone seems to be trying hard to have as few commits introduced to `master` as possible.
