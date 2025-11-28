From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nextcloud: follow variable rename
Date: Fri, 28 Nov 2025 22:30:01 +0000
Message-ID: <466054.c3590640533@nixpkgs.nixlore.dev>
In-Reply-To: <466054@nixpkgs.nixlore.dev>
References: <466054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466054#issuecomment-3590640533
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected, no warnings of renamed options anymore.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466054 -p nixosTests.nextcloud`
Commit: [`fb9b54f50757012f261f010a7df3cc9d21ce97b9`](https://github.com/NixOS/nixpkgs/commit/fb9b54f50757012f261f010a7df3cc9d21ce97b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb9b54f50757012f261f010a7df3cc9d21ce97b9..pull/466054/head))
Merge: [`fd0661aa98bd445c593449c13c0e162e94540772`](https://github.com/NixOS/nixpkgs/commit/fd0661aa98bd445c593449c13c0e162e94540772)

Logs: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/19774510240

---
### `aarch64-linux`

  :white_check_mark: 13 tests built:

- nixosTests.nextcloud.basic31
- nixosTests.nextcloud.basic32
- nixosTests.nextcloud.with-declarative-redis-and-secrets31
- nixosTests.nextcloud.with-declarative-redis-and-secrets32
- nixosTests.nextcloud.with-mail31
- nixosTests.nextcloud.with-mail32
- nixosTests.nextcloud.with-mysql-and-memcached31
- nixosTests.nextcloud.with-mysql-and-memcached32
- nixosTests.nextcloud.with-objectstore31
- nixosTests.nextcloud.with-objectstore32
- nixosTests.nextcloud.with-postgresql-and-redis31
- nixosTests.nextcloud.with-postgresql-and-redis32
- nixosTests.nextcloud.without-admin-user32
