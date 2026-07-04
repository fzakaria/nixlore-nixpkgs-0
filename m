From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: escape ini values
Date: Sat, 04 Jul 2026 13:19:19 +0000
Message-ID: <516530.r4629650048@nixpkgs.nixlore.dev>
In-Reply-To: <516530@nixpkgs.nixlore.dev>
References: <516530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516530#pullrequestreview-4629650048
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I handpicked a few packages I know use php-fpm and ran their tests, but if someone wants to run more feel free to.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516530 --additional-package grocy.tests --additional-package firefly-iii.tests --additional-package firefly-iii-data-importer.tests --additional-package nextcloud33.tests`
Commit: `03ac107a963d2c7910be4443cdd6ed399c5d4c92`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 10 packages built:

- firefly-iii-data-importer.tests
- firefly-iii.tests
- grocy.tests.grocy
- nextcloud33.tests.basic33
- nextcloud33.tests.with-declarative-redis-and-secrets33
- nextcloud33.tests.with-mail33
- nextcloud33.tests.with-mysql-and-memcached33
- nextcloud33.tests.with-objectstore33
- nextcloud33.tests.with-postgresql-and-redis33
- nextcloud33.tests.without-admin-user33
