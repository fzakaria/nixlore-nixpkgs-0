From: "FazalAAli" <FazalAAli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] streamcontroller: 1.5.0-beta.12 -> 1.5.0-beta.13
Date: Mon, 09 Mar 2026 15:00:04 +0000
Message-ID: <498256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498256
X-GitHub-Login: FazalAAli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Update streamcontroller from 1.5.0-beta.12 to 1.5.0-beta.13.

[Release notes](https://github.com/StreamController/StreamController/releases/tag/1.5.0-beta.13)

### Notable changes

**Features:**
- New CLI options

**Improvements:**
- Scroll delay for lengthy labels
- More distinct icon path usage

**Bug fixes:**
- Resolved crashes related to ComboRow functionality
- Fixed missing translation in onboarding dialog
- Fixed store status code checks
- Fixed plugin loading when attribution files are missing
- Fixed thread management on shutdown
- Fixed image sizing in KeyGrid

**Other:**
- Added support for mk.2 deck devices via udev rules
- Added label alignment properties

## Things done

- Built package locally with `nix-build -A streamcontroller`
- No dependency changes (requirements.txt is identical between releases)

cc: @sifmelcara

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498256
base-commit: 32fe9748a4d59ef7bfe3375604be4c74bcbfd835
