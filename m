From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: 5.4 -> 6.0
Date: Wed, 27 Aug 2025 15:52:04 +0000
Message-ID: <436212.r3160498313@nixpkgs.nixlore.dev>
In-Reply-To: <436212@nixpkgs.nixlore.dev>
References: <436212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436212#pullrequestreview-3160498313
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah, you're absolutely right, I read the checkPhase too fast. Not only t does wrap the runner to deselect test_concurrent, but it also manually executres tests/run.sh.

Ok, this LGTM

Again, sorry for the confusion :sweat_smile:

Reviewed-by: picnoir <picnoir@users.noreply.github.com>
