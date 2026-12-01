From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl_3_5: 3.5.9 -> 3.5.10
Date: Tue, 01 Dec 2026 16:54:20 +0000
Message-ID: <596175.patch.5b075e77882d@nixpkgs.nixlore.dev>
In-Reply-To: <596175@nixpkgs.nixlore.dev>
References: <596175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596175/commits/5b075e77882d4eae65d2873ed723977a55ab6937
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
index 402ecd4e31c6..999b1aeef5bd 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -419,8 +419,8 @@ in
   # - backport every security critical fix release e.g. 3.0.y -> 3.0.y+1 but no new version, e.g. 3.1 -> 3.2
 
   openssl_3_5 = common {
-    version = "3.5.9";
-    hash = "sha256-YD9WAuLu8A13+9Qp003NWCK7MBdXobyc2yTGcPHrhZo=";
+    version = "3.5.10";
+    hash = "sha256-gJxzAi372l3HxsaQjLg41Zy7rOYcAvTmtcvws8RWygM=";
 
     patches = [
       # Support for NIX_SSL_CERT_FILE, motivation:
