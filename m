From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Tue, 23 Dec 2025 06:23:18 +0000
Message-ID: <473079.r3606761891@nixpkgs.nixlore.dev>
In-Reply-To: <473079@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#pullrequestreview-3606761891
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

An important part of bumping elisp pkgs is to find new failed builds and fix them or report them to upstreams, which this PR seems not include.

I think it is a good idea to focus on one thing in a PR.  Let's discuss your python rewrite here and do the elisp bump in another PR.  I'll do the bump if nobody does it first.
