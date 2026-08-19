From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Wed, 19 Aug 2026 16:58:02 +0000
Message-ID: <508608.c5345363609@nixpkgs.nixlore.dev>
In-Reply-To: <508608@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#issuecomment-5345363609
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If PR is merged, will the `userborn-import-legacy` package no longer be needed? ~BTW, for users who have been using userborn from the start, the `userborn-import-legacy` package is actually somewhat redundant.~

This PR is actually extending that package to also cover sub{u,g}ids. But you should not need to run it explicitly yourself, it comes with the userborn module and runs automatically once before userborn takes over user management. If you already run userborn, it won't run, presumably you did any necessary migration yourself in that case, and it would likely only cause issues in that case.
