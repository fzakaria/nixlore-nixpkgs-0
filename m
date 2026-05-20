From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add `packages` option
Date: Wed, 20 May 2026 13:45:56 +0000
Message-ID: <481862.r4329063843@nixpkgs.nixlore.dev>
In-Reply-To: <481862@nixpkgs.nixlore.dev>
References: <481862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481862#pullrequestreview-4329063843
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does indeed look interesting.
I like the approach, though i got to this too late to make it for 26.05. Needs a rebase to fix merge conflicts, and needs to wait for branch-off.

Validation of polkit rule files would be nice, though doing that is somewhat more complicated. Maybe just some JS linter?

`pam-u2f-polkit` and maybe the other pam tests may make sense to check too.
