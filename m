From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unidiff: modernize and migrate to pyproject
Date: Fri, 22 May 2026 02:02:41 +0000
Message-ID: <522858.c4514312467@nixpkgs.nixlore.dev>
In-Reply-To: <522858@nixpkgs.nixlore.dev>
References: <522858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522858#issuecomment-4514312467
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All those failures are due to a patch for debian-devscripts 404ing, because I guess the author has pushed to https://salsa.debian.org/debian/devscripts/-/merge_requests/637 since the patch's commit got written down

- upd: opened #522890 for that
