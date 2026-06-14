From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20260107.1 -> 20260526.0
Date: Sun, 14 Jun 2026 15:25:25 +0000
Message-ID: <528855.c4702186164@nixpkgs.nixlore.dev>
In-Reply-To: <528855@nixpkgs.nixlore.dev>
References: <528855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528855#issuecomment-4702186164
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Thank you for the review! I just addressed your comment with an updated commit!

> One alternative approach is to start by adding the new version as its own package on master, then wait for it to propagate to staging (a few hours) and open a PR to update the alias here.

Is there any benefit besides people being able to use the newer `abseil` package earlier? It seems like a lot of packages are just using `abseil-cpp` without a specific version, so most wouldn't be updated if I added the new package straight to `master` right?
