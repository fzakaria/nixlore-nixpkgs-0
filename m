From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beeper: 4.2.957 -> 4.2.985
Date: Wed, 15 Jul 2026 19:42:35 +0000
Message-ID: <542338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542338
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump Beeper **4.2.957 → 4.2.985** (x86_64-linux only)
- Restore AppImage type-2 magic bytes for 4.2.985+ (upstream dropped them; required by `appimageTools.extract`)
- Add `aspauldingcode` as a package maintainer

## Follow-ups (merge in order)
1. This PR (version update)
2. aarch64-linux support (stacked on this)
3. aarch64-darwin support (stacked on linux arm)

## Test plan
- [ ] OfBorg `x86_64-linux`
- [x] AppImage extract works after magic-byte restore

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542338
base-commit: e9cb937b803e0d82d910e0322ec7b8474ee285f0
