From: "Benjmhart" <Benjmhart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] keybind-find: init at 1.1.2
Date: Fri, 13 Nov 2026 22:46:35 +0000
Message-ID: <587873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587873
X-GitHub-Login: Benjmhart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds keybind-find, a little tool I wrote that pops up a fuzzy list of the keybindings for whatever window you're in. fzf and the X11 helpers it calls get suffixed onto PATH, and the CLI integration tests are skipped since they want stand-in programs in /usr/bin. Heads up per the AI policy: I wrote the package with help from Claude Code and reviewed it myself.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), including the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587873
base-commit: 244a318e93b7f24b1336de548c0f5406b7993664
