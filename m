From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-ml: rename from immich-machine-learning
Date: Fri, 13 Nov 2026 22:42:25 +0000
Message-ID: <587862.r5899070129@nixpkgs.nixlore.dev>
In-Reply-To: <587862@nixpkgs.nixlore.dev>
References: <587862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587862#pullrequestreview-5899070129
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I assume this is related to https://github.com/NixOS/nixpkgs/pull/586294?

I have nothing against renaming it if that's what is in `pyproject.toml`.

Does it make sense to add an alias as well? There might be people running the machine learning separately from immich-server, I remember at least that was requested for the module (https://github.com/NixOS/nixpkgs/issues/436487).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587862 --additional-package immich.tests`
Commit: `2cee35f64d0be2cae1316c00c728b66f3fe4317c`

---
### `x86_64-linux`

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- immich-machine-learning

  ✅ 2 tests built:

- immich.tests.immich
- immich.tests.immich-vectorchord-reindex

  ✅ 1 package built:

- immich-ml

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
