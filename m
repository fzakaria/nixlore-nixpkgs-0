From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/pinned: update
Date: Sun, 29 Mar 2026 21:18:43 +0000
Message-ID: <504253.c4151111875@nixpkgs.nixlore.dev>
In-Reply-To: <504253@nixpkgs.nixlore.dev>
References: <504253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504253#issuecomment-4151111875
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like your faith in me was misplaced: the Darwin shell failures seem to have continued:
* https://github.com/NixOS/nixpkgs/actions/runs/23718942920 (and previous attempts)
* https://github.com/NixOS/nixpkgs/actions/runs/23718896692 (and previous attempts)

Perhaps some sort of race condition in the checkout action, git, and/or node? Ugh.

Reverted.
