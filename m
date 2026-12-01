From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl_3_5: 3.5.9 -> 3.5.10
Date: Tue, 01 Dec 2026 16:54:10 +0000
Message-ID: <596174.patch.1caa35a3bcf0@nixpkgs.nixlore.dev>
In-Reply-To: <596174@nixpkgs.nixlore.dev>
References: <596174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596174/commits/1caa35a3bcf0babf131c67a9e81b378657ede3f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/openssl/openssl/releases/tag/openssl-3.5.10
diff: https://github.com/openssl/openssl/compare/openssl-3.5.9...openssl-3.5.10

Fixes: CVE-2026-35190, CVE-2026-84785, CVE-2026-84786, CVE-2026-88822,
CVE-2026-88823, CVE-2026-95691, CVE-2026-95692, CVE-2026-107493,
CVE-2026-107494, CVE-2026-107496, CVE-2026-120666, CVE-2026-121482,
CVE-2026-124709

(cherry picked from commit 029f527cf58bbc221dc08a9a013b41bd17045b0e)
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index b09701b7aaae..43557a4ded02 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -477,8 +477,8 @@ in
   };
 
   openssl_3_5 = common {
-    version = "3.5.9";
-    hash = "sha256-YD9WAuLu8A13+9Qp003NWCK7MBdXobyc2yTGcPHrhZo=";
+    version = "3.5.10";
+    hash = "sha256-gJxzAi372l3HxsaQjLg41Zy7rOYcAvTmtcvws8RWygM=";
 
     patches = [
       # Support for NIX_SSL_CERT_FILE, motivation:
