From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 6.0.0 -> 6.2.4
Date: Sun, 07 Jun 2026 16:12:42 +0000
Message-ID: <529086.c4643215423@nixpkgs.nixlore.dev>
In-Reply-To: <529086@nixpkgs.nixlore.dev>
References: <529086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529086#issuecomment-4643215423
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What should I do about the build failures in other packages? Should I try to fix them and include them in this PR or should it be fixed in other PRs?

You need to identify if such failure is a regression of the changes made in this PR. If the packages already fail to build on the target branch with similar error messages, it's likely not a regression.

You can search across our build farm Hydra to see how it builds on the unstable channel:
https://hydra.nixos.org/jobset/nixpkgs/unstable#tabs-jobs
