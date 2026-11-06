From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatext: 1.237.3.0 -> 1.238.0.0
Date: Fri, 06 Nov 2026 20:57:41 +0000
Message-ID: <584156.patch.790c32d57cde@nixpkgs.nixlore.dev>
In-Reply-To: <584156@nixpkgs.nixlore.dev>
References: <584156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584156/commits/790c32d57cde6ff5f3bc78ab50b5adfb04cc9fac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cudatext/deps.json   | 8 ++++----
 pkgs/by-name/cu/cudatext/package.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cu/cudatext/deps.json b/pkgs/by-name/cu/cudatext/deps.json
index 067c5b7dfc15..c2359997c013 100644
--- a/pkgs/by-name/cu/cudatext/deps.json
+++ b/pkgs/by-name/cu/cudatext/deps.json
@@ -16,8 +16,8 @@
   },
   "ATSynEdit": {
     "owner": "Alexey-T",
-    "rev": "2026.10.19",
-    "hash": "sha256-nWSa4F8otYasAJVGSqZVgFVMLA6J2XqYxaDC0VA1hPg="
+    "rev": "2026.10.28",
+    "hash": "sha256-GrexRlPgeZQ0rbVa+qfIGJ6G+1XMj31cOCAxsSeiigI="
   },
   "ATSynEdit_Cmp": {
     "owner": "Alexey-T",
@@ -26,8 +26,8 @@
   },
   "EControl": {
     "owner": "Alexey-T",
-    "rev": "2026.08.07",
-    "hash": "sha256-7yWFmVjME56xgDa1kVAlZ1dInaMX47MSUcfbClhmTxs="
+    "rev": "2026.11.02",
+    "hash": "sha256-ZwHwFmIkqNNZH5IWeNo+Ctj9Z320Y4388k1AzsXPzIM="
   },
   "ATSynEdit_Ex": {
     "owner": "Alexey-T",
diff --git a/pkgs/by-name/cu/cudatext/package.nix b/pkgs/by-name/cu/cudatext/package.nix
index d5531fd734b7..cc3971269375 100644
--- a/pkgs/by-name/cu/cudatext/package.nix
+++ b/pkgs/by-name/cu/cudatext/package.nix
@@ -43,13 +43,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cudatext";
-  version = "1.237.3.0";
+  version = "1.238.0.0";
 
   src = fetchFromGitHub {
     owner = "Alexey-T";
     repo = "CudaText";
     tag = finalAttrs.version;
-    hash = "sha256-17cWvMXpJC4fZ4KEBMBF0DzeLczeA8cxeMCnI6MgyN8=";
+    hash = "sha256-+M8p0ddDuNnjaekCjM6OD7wcOwXbLLaY/mFYCWpCD7c=";
   };
 
   patches = [
