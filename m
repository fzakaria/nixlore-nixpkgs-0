From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] nixos/apparmor: fix lsm loading order
Date: Thu, 25 Jun 2026 16:58:12 +0000
Message-ID: <535329.r4573163752@nixpkgs.nixlore.dev>
In-Reply-To: <535329@nixpkgs.nixlore.dev>
References: <535329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535329#pullrequestreview-4573163752
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes to incusd are *technically* breaking, though i don't think many people actually run that.
The bpf/apparmor part is fine, but i'll wait for LXC people to take a look and merge in ~a week if no objections against a backport are raised and noone complains on the original PR.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
