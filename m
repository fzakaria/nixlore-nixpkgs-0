From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/82] glibc: 2.42-84 -> 2.44-25
Date: Fri, 28 Aug 2026 17:10:54 +0000
Message-ID: <557451.patch.1e23b1be785e@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/1e23b1be785ea5d625c65aff6de3333831a842fb
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcements:
* https://inbox.sourceware.org/libc-announce/13932477.uLZWGnKmhe@pinacolada/T/#u
* https://inbox.sourceware.org/libc-announce/teaVXxrfQH2qv0xBul7sXg@gentoo.org/T/#u

Closes #502924
---
 ...l-usage-of-BASH-or-BASH-in-installed.patch |    36 +-
 .../libraries/glibc/2.42-master.patch         | 11174 ----------------
 .../libraries/glibc/2.44-master.patch         |  4138 ++++++
 pkgs/development/libraries/glibc/common.nix   |    14 +-
 .../glibc/dont-use-system-ld-so-cache.patch   |    27 +-
 5 files changed, 4179 insertions(+), 11210 deletions(-)
 delete mode 100644 pkgs/development/libraries/glibc/2.42-master.patch
 create mode 100644 pkgs/development/libraries/glibc/2.44-master.patch

[nixlore: this patch is 610910 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch b/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
diff --git a/pkgs/development/libraries/glibc/2.42-master.patch b/pkgs/development/libraries/glibc/2.42-master.patch
diff --git a/pkgs/development/libraries/glibc/2.44-master.patch b/pkgs/development/libraries/glibc/2.44-master.patch
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
diff --git a/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch b/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/1e23b1be785ea5d625c65aff6de3333831a842fb.patch
