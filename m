From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix infinite recursion with overrideAttrs
Date: Sun, 19 Apr 2026 10:41:54 +0000
Message-ID: <511341.c4275729044@nixpkgs.nixlore.dev>
In-Reply-To: <511341@nixpkgs.nixlore.dev>
References: <511341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511341#issuecomment-4275729044
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#511341](https://github.com/NixOS/nixpkgs/pull/511341)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511341 -p nixosTests.php82.fpm -p nixosTests.php82.fpm-modular -p nixosTests.php82.httpd -p nixosTests.php82.pcre -p nixosTests.php83.fpm -p nixosTests.php83.fpm-modular -p nixosTests.php83.httpd -p nixosTests.php83.pcre -p nixosTests.php84.fpm -p nixosTests.php84.fpm-modular -p nixosTests.php84.httpd -p nixosTests.php84.pcre -p nixosTests.php85.fpm -p nixosTests.php85.fpm-modular -p nixosTests.php85.httpd -p nixosTests.php85.pcre -p phpExtensions.imagick -p phpExtensions.redis -p phpExtensions.xdebug -p phpPackages.composer -p phpPackages.psalm`
Commit: [`f696ae3c9141b8347383818bb40acafa2cf86ae4`](https://github.com/NixOS/nixpkgs/commit/f696ae3c9141b8347383818bb40acafa2cf86ae4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f696ae3c9141b8347383818bb40acafa2cf86ae4..pull/511341/head))
Merge: [`bf78ed5ddbefbd89495d5708519bfd8ea8be26bb`](https://github.com/NixOS/nixpkgs/commit/bf78ed5ddbefbd89495d5708519bfd8ea8be26bb)

Logs: https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/24626928921

---
### `x86_64-linux`

  :white_check_mark: 16 tests built:

- nixosTests.php82.fpm
- nixosTests.php82.fpm-modular
- nixosTests.php82.httpd
- nixosTests.php82.pcre
- nixosTests.php83.fpm
- nixosTests.php83.fpm-modular
- nixosTests.php83.httpd
- nixosTests.php83.pcre
- nixosTests.php84.fpm
- nixosTests.php84.fpm-modular
- nixosTests.php84.httpd
- nixosTests.php84.pcre
- nixosTests.php85.fpm
- nixosTests.php85.fpm-modular
- nixosTests.php85.httpd
- nixosTests.php85.pcre

  :white_check_mark: 5 packages built:

- phpExtensions.imagick
- phpExtensions.redis
- phpExtensions.xdebug
- phpPackages.composer
- phpPackages.psalm

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- nixosTests.php82.fpm
- nixosTests.php82.fpm-modular
- nixosTests.php82.pcre
- nixosTests.php83.fpm
- nixosTests.php83.fpm-modular
- nixosTests.php83.httpd
- nixosTests.php85.fpm
- nixosTests.php85.fpm-modular
- nixosTests.php85.httpd
- nixosTests.php85.pcre

  :white_check_mark: 6 tests built:

- nixosTests.php82.httpd
- nixosTests.php83.pcre
- nixosTests.php84.fpm
- nixosTests.php84.fpm-modular
- nixosTests.php84.httpd
- nixosTests.php84.pcre

  :white_check_mark: 5 packages built:

- phpExtensions.imagick
- phpExtensions.redis
- phpExtensions.xdebug
- phpPackages.composer
- phpPackages.psalm

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- phpExtensions.imagick
- phpExtensions.redis
- phpExtensions.xdebug
- phpPackages.composer
- phpPackages.psalm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- phpExtensions.imagick
- phpExtensions.redis
- phpExtensions.xdebug
- phpPackages.composer
- phpPackages.psalm
