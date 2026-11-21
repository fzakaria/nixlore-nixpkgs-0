From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-currentuser: relax setuptools build constraint
Date: Sat, 21 Nov 2026 23:07:49 +0000
Message-ID: <591464.c7070664061@nixpkgs.nixlore.dev>
In-Reply-To: <591464@nixpkgs.nixlore.dev>
References: <591464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591464#issuecomment-7070664061
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux review is successful too: both variants for Python 3.13 and 3.14 were built without problems. There were neither failed nor skipped builds.

For context: all six reviews were run locally on x86_64-linux with `nixpkgs-review pr <number>` against the current master. In each case only the changed packages were built, no additional dependent packages. All builds were successful. Together with the aarch64-darwin results already documented, both platforms have now been checked.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591464`
Commit: `21faf35ff270d14aff63edef097cd0f41a45dc09`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.django-currentuser
- python314Packages.django-currentuser

---

This comment was written by me in German and machine-translated.
