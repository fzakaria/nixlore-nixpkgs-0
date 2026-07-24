From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell: pin a Nixpkgs that supports x86_64-darwin
Date: Fri, 24 Jul 2026 21:36:11 +0000
Message-ID: <545390.c5074650530@nixpkgs.nixlore.dev>
In-Reply-To: <545390@nixpkgs.nixlore.dev>
References: <545390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545390#issuecomment-5074650530
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested against 26.05, together with the recent `ci/pinned` bumps from master: https://github.com/NixOS/nixpkgs/actions/runs/30127775588/job/89595329084?pr=545390#step:5:70

([treefmt failure](https://github.com/NixOS/nixpkgs/actions/runs/30127775588/job/89595329029?pr=545390) is expected, because I didn't cherry-pick the relevant zizmore fixes)

I'll rebase on master now:
