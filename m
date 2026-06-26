From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] secretspec: 0.12.0 -> 0.12.2
Date: Fri, 26 Jun 2026 15:16:12 +0000
Message-ID: <535704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535704
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps secretspec from 0.12.0 to 0.12.2.

Changelog: https://github.com/cachix/secretspec/releases/tag/v0.12.2

0.12.1 fixes a bug between secretspec and proton-pass-cli >= 2.0.3 which made the proton-pass provider unusable.

Resolves #535495

### Things done

- Built on `x86_64-linux`
- Ran the resulting binary: `secretspec 0.12.2`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535704
base-commit: cdee966b5fdf9aa6ae21194e1ab105ae33a03df9
