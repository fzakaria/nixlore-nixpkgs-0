From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.postgresql-types: unbreak
Date: Mon, 20 Apr 2026 10:17:26 +0000
Message-ID: <511704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511704
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Unbreaks `postgresql-types`.

We cannot run the full `integration-tests` because they rely on docker, but instead of `dontCheck` we atleast run the unit tests.

## Things done

- [x] ofBorg / haskell-updates CI


(extracted from the ihp pr https://github.com/NixOS/nixpkgs/pull/505221)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511704
base-commit: 3ea91fc736613f2063bc15e781d418ab206b72fd
