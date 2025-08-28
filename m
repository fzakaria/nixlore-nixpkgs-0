From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-on-whales: remove unused dependencies
Date: Thu, 28 Aug 2025 19:16:56 +0000
Message-ID: <437995.c3234660127@nixpkgs.nixlore.dev>
In-Reply-To: <437995@nixpkgs.nixlore.dev>
References: <437995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437995#issuecomment-3234660127
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, probably doesn't remove the mass-rebuild status of tkinter, because it still goes into `tkinter` -> `matplotlib` (as `checkInput`) -> `pytest-regressions` -> everything
