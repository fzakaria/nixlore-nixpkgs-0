From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] glibc: 2.40-66 -> 2.40-142, fix CVE-2025-8058
Date: Thu, 31 Jul 2025 00:45:19 +0000
Message-ID: <429719.patch.7c104c9ba338@nixpkgs.nixlore.dev>
In-Reply-To: <429719@nixpkgs.nixlore.dev>
References: <429719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429719/commits/7c104c9ba338167903547cff25e5eb5d2d0fcd04
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://nvd.nist.gov/vuln/detail/CVE-2025-8058

Updating to the latest patch-level of the 2.40 branch to address this.
---
 .../libraries/glibc/2.40-master.patch         | 17092 ++++++++++++++++
 pkgs/development/libraries/glibc/common.nix   |     2 +-
 2 files changed, 17093 insertions(+), 1 deletion(-)

[nixlore: this patch is 635357 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/2.40-master.patch b/pkgs/development/libraries/glibc/2.40-master.patch
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7c104c9ba338167903547cff25e5eb5d2d0fcd04.patch
