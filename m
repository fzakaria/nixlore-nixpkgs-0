From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?`linuxPackages.perf`_is_non=E2=80=90redistributable?=
Date: Mon, 25 Aug 2025 05:16:54 +0000
Message-ID: <436678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436678
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libbfd` is `gpl3Plus`, but `perf` is `gpl2Only`. The combination is not redistributable and the current package definition creates a licence violation; see https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=911815#15.

cc @tobim @NixOS/linux-kernel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436678
