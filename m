From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] asgiref: 3.8.1 -> 3.9.1
Date: Thu, 21 Aug 2025 21:18:59 +0000
Message-ID: <435665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435665
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/django/asgiref/blob/fbe9506df140a437921a01ea824dbe51d8c38c24/CHANGELOG.txt#L1-L28

⚠️ THIS IS NOT A PLACE OF HONOR ⚠️

What lies below 3.9.1 is cursed.

This bump from asgiref 3.8.1 fixes deep, hard-to-reproduce deadlocks when sync meets async, particularly in WSGI/async apps (Django, Starlette, etc.) with compatibility code with another asynchronous engine, e.g. Tornado. (For example: Zulip's event server)

These are not simple bugs.
They are coroutine limbo. You will wait forever.

Here lies peace between sync and async, until the next time.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tested in production.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/435665
base-commit: 0da46582cfd4fc064743cf6faea376b005bfd486
