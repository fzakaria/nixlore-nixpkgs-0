From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpac: add patches for CVE-2026-103227, CVE-2026-108538, CVE-2026-124030, CVE-2026-124031, CVE-2026-128239 and CVE-2026-128240
Date: Fri, 20 Nov 2026 12:17:49 +0000
Message-ID: <590836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590836
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports the upstream fixes for six CVEs to `gpac` 26.07.0. `gpac-unstable` already contains all of them and is unchanged (same drv).

- CVE-2026-103227 (fixes #569068): gpac/gpac@24e52d0a6001671ab61310105a24e2874e289a24
- CVE-2026-124030 (fixes #584450, gpac/gpac#4032): gpac/gpac@1359c4da9329cedceeb8fcfeab6d97e0927236e1
- CVE-2026-124031 (fixes #584450, gpac/gpac#4030): gpac/gpac@43a8329a90ae2907716b593cc3746458516c7c39
- CVE-2026-108538 (fixes #573235, gpac/gpac#3867): gpac/gpac@563859e5f9f1640893267a7d4e0e185e81654734
- CVE-2026-128239 (fixes #588130, gpac/gpac#4029): gpac/gpac@6ef6bc65dd2b9d4c2e78806b9c122c549f82298a
- CVE-2026-128240 (fixes #588131, gpac/gpac#4031): gpac/gpac@83585cafbb1292b075e3f59dcb4083706d724f35

CVE-2026-15185 (#540326) is already fixed in 26.07.0.

Tested: `nix-build -A gpac -A gpac-unstable` on x86_64-linux, `MP4Box -version`.

This PR was prepared with AI assistance (Claude Code); I reviewed the changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590836
base-commit: 8f887b884919142003700df8fcfec034deec3e73
