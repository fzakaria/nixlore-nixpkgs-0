From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages_6.chicken: 6.0.0 -> 6.1.0
Date: Mon, 16 Nov 2026 07:34:45 +0000
Message-ID: <587760.c6910339552@nixpkgs.nixlore.dev>
In-Reply-To: <587760@nixpkgs.nixlore.dev>
References: <587760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587760#issuecomment-6910339552
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually I base changes on a few hours old master, so that they're easier to test&review &ndash; but I keep the PR's target branch at `staging`.  (master gets merged through staging-next to staging every 6 hours, so with older master you won't have any unexpected commits appearing in the GitHub UI when opened against `staging`)

This only works if `master..staging` seems unlikely to interact badly with the particular changes.  nixpkgs-review is still a little harder in such a workflow, unfortunately.
