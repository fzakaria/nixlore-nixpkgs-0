From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ziptools: init at 0.1.0
Date: Sat, 23 Aug 2025 04:55:09 +0000
Message-ID: <436029.c3216247531@nixpkgs.nixlore.dev>
In-Reply-To: <436029@nixpkgs.nixlore.dev>
References: <436029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436029#issuecomment-3216247531
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked the unzip and zip myself as well. Works just fine. `nixpkgs-review-gha` should show up in a second and check the other systems.

This package seems really new though. At the moment the repo seems like the first commit was 8-ish hours ago. Might be worth taking a look at or using in a derivation for now if you need it, and then adding it here once the package is more mature.

I just checked the CONTRIBUTING.md, and there's _technically_ nothing there about maturity requirements, but just wanted to bring ^ to the attention of the committer who takes a look at this.
