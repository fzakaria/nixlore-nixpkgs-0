From: "Dolphindalt" <Dolphindalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cjson: enable windows cross compilation
Date: Sun, 30 Aug 2026 08:23:57 +0000
Message-ID: <557929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557929
X-GitHub-Login: Dolphindalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wanted to build cjson for Windows using cross compilation. It cross compiles just fine. Added windows to the meta platforms.

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557929
base-commit: b756cdf503c3dfe648f073c0407ab1facfd40ea2
