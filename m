From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fetchedMavenDeps
Date: Wed, 14 Jan 2026 18:17:15 +0000
Message-ID: <480108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480108
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hashes keep on changing. We should figure out why. I don't think it makes sense to keep updating the hash that change every week or two.

A few examples of such failing hashes:

https://github.com/NixOS/nixpkgs/pull/475461
https://github.com/NixOS/nixpkgs/pull/475604
https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+fetchedMavenDeps

There's been enough mismatches for me to think it's a systemic issue with the fetcher similar to https://github.com/NixOS/nixpkgs/issues/475465. It's different in the sense that the hash is deterministic. But, the hash keeps changing frequently which seems bad. The user won't *really* notice this, though because most of the time cache.nixos.org has the source cached

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480108
