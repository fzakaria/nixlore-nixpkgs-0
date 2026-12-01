From: "otakutyrant" <otakutyrant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wayshot: install Nushell completion
Date: Tue, 01 Dec 2026 22:04:04 +0000
Message-ID: <596305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596305
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## What

Install the Nushell completion script that Wayshot already generates through `--completions nushell`.

## Why

`installShellCompletion` supports `--nushell`, but the Wayshot package currently installs only Bash, Fish, and Zsh completions. This change works with the packaged 1.6.0 release and is independent of the pending 1.7.1 update in #586575.

## Testing

- Built the patched Wayshot 1.6.0 package on x86_64-linux using the pinned nixpkgs 26.11 package set in an isolated sandbox.
- Confirmed the output contains `share/nushell/vendor/autoload/wayshot.nu`.
- Confirmed the packaged Wayshot 1.6.0 binary emits the Nushell completion module.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596305
base-commit: 67dd5f7268941a7080adfe5af0d4818c368990be
