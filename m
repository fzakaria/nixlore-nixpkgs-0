From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiosmtplib: cleanup, fix build on darwin
Date: Wed, 16 Sep 2026 14:14:00 +0000
Message-ID: <563909.c5698930216@nixpkgs.nixlore.dev>
In-Reply-To: <563909@nixpkgs.nixlore.dev>
References: <563909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563909#issuecomment-5698930216
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 563909`
Commit: [`cbd44e0959504849a397a2d9bc64de0a888ae04d`](https://github.com/NixOS/nixpkgs/commit/cbd44e0959504849a397a2d9bc64de0a888ae04d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbd44e0959504849a397a2d9bc64de0a888ae04d..pull/563909/head))
Merge: [`186f24819b8451db18f49be63c7969b02f3ac576`](https://github.com/NixOS/nixpkgs/commit/186f24819b8451db18f49be63c7969b02f3ac576)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/35106354327/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- apache-airflow
- python313Packages.aiosmtplib
- python313Packages.fastapi-mail
- python314Packages.aiosmtplib
- python314Packages.fastapi-mail

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- apache-airflow
- python313Packages.aiosmtplib
- python313Packages.fastapi-mail
- python314Packages.aiosmtplib
- python314Packages.fastapi-mail

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- apache-airflow
- python314Packages.aiosmtplib
- python314Packages.fastapi-mail

  :white_check_mark: 2 packages built:

- python313Packages.aiosmtplib
- python313Packages.fastapi-mail
