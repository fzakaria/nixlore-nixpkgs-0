From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl_4_1: 4.1.0 -> 4.1.1
Date: Tue, 01 Dec 2026 16:53:20 +0000
Message-ID: <596172.patch.77fc4320f8fc@nixpkgs.nixlore.dev>
In-Reply-To: <596172@nixpkgs.nixlore.dev>
References: <596172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596172/commits/77fc4320f8fc3e5e0f0a7548ea70e773022d1532
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/openssl/openssl/releases/tag/openssl-4.1.1
diff: https://github.com/openssl/openssl/compare/openssl-4.1.0...openssl-4.1.1

Fixes: CVE-2026-120665, CVE-2026-120667, CVE-2026-123780, CVE-2026-35190,
CVE-2026-84785, CVE-2026-84786, CVE-2026-88822, CVE-2026-88823,
CVE-2026-95691, CVE-2026-95692, CVE-2026-107493, CVE-2026-107494,
CVE-2026-107496, CVE-2026-120666, CVE-2026-121482, CVE-2026-124709

(cherry picked from commit 3f70e1c2c6d338de834f49f0769f98a32ddec268)
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index b09701b7aaae..bb07a17d19c3 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -567,8 +567,8 @@ in
   };
 
   openssl_4_1 = common {
-    version = "4.1.0";
-    hash = "sha256-UMF7r1TLAI9s5C1Q3rSygFChqtcRY2yr1LJBx+kMwv0=";
+    version = "4.1.1";
+    hash = "sha256-y2oQgO3S9x/Qz3hdV99Hn+Z5mKoWYVH0B8tQ5Q24/GI=";
 
     patches = [
       # Support for NIX_SSL_CERT_FILE, motivation:
