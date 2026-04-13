From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue for NixOS tests breakage after Dovecot 2.4/config changes
Date: Mon, 13 Apr 2026 12:58:56 +0000
Message-ID: <509564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509564
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #500271, some NixOS module tests' eval and build broke.

## Eval failures

Covered by #509499.

## Build failures

- prerequisite: https://github.com/NixOS/nixpkgs/pull/509558

Modules to check:

- [x] nixos/tests/alps.nix – https://github.com/NixOS/nixpkgs/pull/509617
- [x] nixos/tests/discourse.nix – https://github.com/NixOS/nixpkgs/pull/509634
- [x] nixos/tests/rss2email.nix – https://github.com/NixOS/nixpkgs/pull/509638
- [x] nixos/tests/gitlab/gitlab.nix – https://github.com/NixOS/nixpkgs/pull/509688
- [ ] nixos/tests/prometheus-exporters.nix
- [x] nixos/tests/opensmtpd.nix – https://github.com/NixOS/nixpkgs/pull/509568
- [x] nixos/tests/parsedmarc/default.nix – https://github.com/NixOS/nixpkgs/pull/510546
- [x] nixos/tests/opensmtpd-rspamd.nix – https://github.com/NixOS/nixpkgs/pull/509579

## Non-critical

- https://github.com/NixOS/nixpkgs/pull/509691

CC @Jappie3 @vcunat @Prince213 @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509564
