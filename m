From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs/types: Generic types should not require a pkgs instance
Date: Mon, 08 Dec 2025 09:08:30 +0000
Message-ID: <468919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468919
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem 

For example a `json` type exists; but it is in pkgs.formats.json

- Usage in a context where there is no `system` is not possible
- Usage requires a pkgs instance (expensive)
- Type is entangled/coupled with the formatter.

## Solution 

It should be possible to use the type standalone.

-> The type should live in lib.types

This might be true for all types in pkgs.formats

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468919
