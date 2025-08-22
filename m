From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] Enable systemd stage 1 by default
Date: Fri, 22 Aug 2025 05:45:14 +0000
Message-ID: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] https://github.com/NixOS/nixpkgs/pull/434312
- [x] Release notes
- [x] Improve assertions for unsupported features by pointing to releasenotes
- [x] Assert on `cryptsetup-askpass`
- [x] Double check options are unhidden (`crypttabExtraOpts` slipped through)
- [x] One of #441682 or #444829
- [x] #441777

---
GitHub: https://github.com/NixOS/nixpkgs/pull/435781
base-commit: 5e63c449589503ef5430a1e2e4db3691d6e8d7d2
