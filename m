From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Sun, 28 Jun 2026 23:27:22 +0000
Message-ID: <536132.c4827734736@nixpkgs.nixlore.dev>
In-Reply-To: <536132@nixpkgs.nixlore.dev>
References: <536132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536132#issuecomment-4827734736
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing the backport while I sort out the right way to do this (namely: doesn't break any builds)

UPDATE: I have a mostly-good build and am wrestling with js dependencies in `yarn`. I think it's patchable, and I'll look again in the morning.
