From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wshowkeys: update to maintained repparw fork
Date: Wed, 18 Feb 2026 18:57:30 +0000
Message-ID: <491839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491839
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Update wshowkeys to use the maintained fork at repparw/wshowkeys
- The original ammgws/wshowkeys repository has gone unmaintained
- Added repparw as a maintainer

## Testing
- Package evaluates correctly: `nix-instantiate --eval -E '(import ./. {}).wshowkeys.version'`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491839
base-commit: 8cb8f896983571463db567ccfe6c98925afef48d
