From: "kawaz" <kawaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] authsock-filter: init at 0.1.39
Date: Fri, 09 Jan 2026 08:49:58 +0000
Message-ID: <478334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478334
X-GitHub-Login: kawaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add authsock-filter, an SSH agent proxy with filtering and logging capabilities.

**Homepage**: https://github.com/kawaz/authsock-filter

## Features

- Filter SSH keys by fingerprint, key type, or comment patterns
- Logging of SSH agent operations
- Support for launchd (macOS) and systemd (Linux) service management

## Build and Test

- Tested on aarch64-darwin
- All 17 tests pass

## Maintainer

I am the author of this software and will maintain this package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478334
base-commit: 79dc0ffddaf5f1058da6a962d8021afc354097e9
