From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: don't make machine-learning require postgresql
Date: Sun, 01 Nov 2026 18:01:49 +0000
Message-ID: <579091.r5729472591@nixpkgs.nixlore.dev>
In-Reply-To: <579091@nixpkgs.nixlore.dev>
References: <579091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579091#pullrequestreview-5729472591
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I reviewed @Scrumplex 's commit that introduced this and it just seems like it was added to both services out of precaution. I agree that machine-learning has no apparent dependency on postgres since it does not get the DB env variables nor has any db related python dependencies that I could find.

PS: I think it would be good to sync the maintainer list of the module with the current maintainers of the package. I don't get notified when PRs are opened for the module. I'll open a separate PR for that.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579091 --package immich.tests`
Commit: `3be16930327492ad1f000e5daa73a8f369c607fb`

---
### `x86_64-linux`

  ✅ 2 tests built:

- immich.tests.immich
- immich.tests.immich-vectorchord-reindex

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
