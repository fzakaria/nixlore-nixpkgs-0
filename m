From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdcc-cli: Init with 0.1.0
Date: Mon, 21 Jul 2025 18:20:19 +0000
Message-ID: <427039.c3097915035@nixpkgs.nixlore.dev>
In-Reply-To: <427039@nixpkgs.nixlore.dev>
References: <427039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427039#issuecomment-3097915035
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it have to be in that order?

Yes, every commit should work by itself and not depend on its child commits.

> Already grouped into 2 commits

Welp, your 2 commits are quite random: first adds the package (with a call to a yet nonexistent maintainer variable), the second -- adds the maintainer and corrects the package.

upd: an example https://github.com/NixOS/nixpkgs/pull/425185/commits
