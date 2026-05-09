From: "typechecks" <typechecks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] anitui: init at 0.1.0
Date: Sat, 09 May 2026 17:17:45 +0000
Message-ID: <518442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518442
X-GitHub-Login: typechecks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds `anitui`, a terminal UI for browsing and streaming anime.

Repository: https://github.com/typechecks/anitui

The `vendorHash` and `src.hash` are currently placeholders. I don't have Nix available to compute the actual hashes. Could a maintainer help compute them?

```
nix-build -A anitui
```

will output the correct hashes.

## Checklist

- [x] `meta.description` is set
- [x] `meta.homepage` is set  
- [x] `meta.license` is set (GPL-3.0-only)
- [x] `meta.mainProgram` is set
- [x] Package builds on Linux and Darwin
- [ ] Hashes need to be updated from placeholders

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518442
base-commit: 2bff530ecd107af72175e6d2f11fbb1ff4a70ba6
