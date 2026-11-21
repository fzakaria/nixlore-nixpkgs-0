From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_similarity: pg_similarity_1_0-unstable-2021-01-12 -> pg_similarity_1_0-unstable-2026-11-22
Date: Sat, 21 Nov 2026 23:07:56 +0000
Message-ID: <591466.c7070665474@nixpkgs.nixlore.dev>
In-Reply-To: <591466@nixpkgs.nixlore.dev>
References: <591466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591466#issuecomment-7070665474
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux review is fully green as well. pg_similarity was built successfully for all five PostgreSQL versions from 15 to 19. This now also covers PostgreSQL 16 and 17, which I had not tested locally before. So the patch from upstream PR eulerto/pg_similarity#45 does not cause any problems with the older versions either.

For context: all six reviews were run locally on x86_64-linux with `nixpkgs-review pr <number>` against the current master. In each case only the changed packages were built, no additional dependent packages. All builds were successful. Together with the aarch64-darwin results already documented, both platforms have now been checked.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591466`
Commit: `e92ec8d08d3201a3165388f04dde59916fb07d75`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- postgresql15Packages.pg_similarity
- postgresql16Packages.pg_similarity
- postgresql17Packages.pg_similarity
- postgresql18Packages.pg_similarity
- postgresql19Packages.pg_similarity

---

This comment was written by me in German and machine-translated.
