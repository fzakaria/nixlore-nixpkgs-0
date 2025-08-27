From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [update request] retroarch: build against Qt6
Date: Wed, 27 Aug 2025 19:46:38 +0000
Message-ID: <437639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437639
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt5 is increasingly unmaintained. Retroarch allows building against Qt6 since version 1.20.0, see the [changelog](https://github.com/libretro/RetroArch/blob/5a29ee2c8fd0bf8e19eabd433c88646234ebc8bb/CHANGES.md?plain=1#L295). See also the initial Qt6 migration PR: https://github.com/libretro/RetroArch/pull/17167.

In nixpkgs, we still build against qt5, see https://github.com/NixOS/nixpkgs/blob/3b9f00d7a7bf68acd4c4abb9d43695afb04e03a5/pkgs/by-name/re/retroarch-bare/package.nix#L86

Imo we should try to do this update soon-ish. After https://github.com/NixOS/nixpkgs/pull/430298, `retroarch` is now the largest remaining consumer of Qt5, and it does have a clear upgrade path.

cc retroarch maintainers: @matthewbauer @kolbycrouch @aanderse @edwtjo @hrdinka @thiagokokada @aanderse @edwtjo @hrdinka @thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437639
