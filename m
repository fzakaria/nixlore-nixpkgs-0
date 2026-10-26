From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] klayout: fix build with Qt 6.12
Date: Mon, 26 Oct 2026 11:38:27 +0000
Message-ID: <579186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579186
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes klayout. I maintain/package EDA tools (OpenROAD, etc.) for nixpkgs. klayout came up as a transitive dependency of librelane, which I was rebuilding while reviewing an unrelated OpenROAD update — klayout's build was broken independently of anything I was actually working on, so I tracked it down and fixed it here.
This is the OpenROAD PR: https://github.com/NixOS/nixpkgs/pull/551828

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

---
*Drafted with AI assistance (Claude Code, Claude Sonnet 5); reviewed by me before posting.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579186
base-commit: d60ac8c7d52c9d05ba7f1e6571762356a98bee86
