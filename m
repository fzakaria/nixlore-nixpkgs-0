From: "grahamnorris" <grahamnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superlu_dist: 9.2.0 -> 9.3.1
Date: Wed, 02 Dec 2026 04:34:38 +0000
Message-ID: <595936.c7335047453@nixpkgs.nixlore.dev>
In-Reply-To: <595936@nixpkgs.nixlore.dev>
References: <595936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595936#issuecomment-7335047453
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, forgot to mention in the PR body. I caught those in nixpkgs-review as well. Both `python3{13,14}Packages.firedrake` fail with this update, but they have the same failure on `master` (an undefined `libspatialindex` symbol in `supermeshimpl`).
