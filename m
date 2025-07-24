From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.40-66 -> 2.40-142, fix CVE-2025-8058
Date: Thu, 24 Jul 2025 21:31:51 +0000
Message-ID: <428162.patch.d7024bf5034d@nixpkgs.nixlore.dev>
In-Reply-To: <428162@nixpkgs.nixlore.dev>
References: <428162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428162/commits/d7024bf5034d474cfb5eaf446bbb1d42c266b674
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://nvd.nist.gov/vuln/detail/CVE-2025-8058

Updating to the latest patch-level of the 2.40 branch to address this.

(cherry picked from commit 7c104c9ba338167903547cff25e5eb5d2d0fcd04)
---
 .../libraries/glibc/2.40-master.patch         | 17092 ++++++++++++++++
 pkgs/development/libraries/glibc/common.nix   |     2 +-
 2 files changed, 17093 insertions(+), 1 deletion(-)

[nixlore: this patch is 635427 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/2.40-master.patch b/pkgs/development/libraries/glibc/2.40-master.patch
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d7024bf5034d474cfb5eaf446bbb1d42c266b674.patch
