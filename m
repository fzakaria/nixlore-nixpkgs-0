From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] lockbook: 26.1.13 -> 26.1.27
Date: Wed, 28 Jan 2026 20:24:41 +0000
Message-ID: <484530.c3813765569@nixpkgs.nixlore.dev>
In-Reply-To: <484530@nixpkgs.nixlore.dev>
References: <484530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484530#issuecomment-3813765569
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, interestingly this seems to be a different issue. Looks like it was just the CI being flaky with the bot merge here; the issue I was referring to was haskellPackages being unable to evaluate on ARM, which required bypassing the queue to merge PRs targeting a broken release-25.11 commit.
