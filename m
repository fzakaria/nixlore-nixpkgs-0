From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/pinned: update
Date: Sun, 29 Mar 2026 20:31:09 +0000
Message-ID: <504253.c4151034561@nixpkgs.nixlore.dev>
In-Reply-To: <504253@nixpkgs.nixlore.dev>
References: <504253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504253#issuecomment-4151034561
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. All of the failures I had seen were because of transient errors in the "Checkout the merge commit" step of the build workflow:

* https://github.com/NixOS/nixpkgs/actions/runs/23714760249/job/69080013097#step:3:641
* https://github.com/NixOS/nixpkgs/actions/runs/23714767235/job/69080034310#step:3:577
* https://github.com/NixOS/nixpkgs/actions/runs/23714794801/job/69081378775#step:3:619

PRs without that error were fine: e.g. https://github.com/NixOS/nixpkgs/actions/runs/23714835289/job/69081133228

I'll just reapply this and monitor, then.
