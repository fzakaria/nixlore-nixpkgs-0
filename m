From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-isearch: 2.20220925.4.0a-unstable-2026-01-14 -> 2.20220925.4.0a-unstable-2026-02-06
Date: Sun, 08 Feb 2026 20:58:29 +0000
Message-ID: <488463.patch.da09c90f4fcf@nixpkgs.nixlore.dev>
In-Reply-To: <488463@nixpkgs.nixlore.dev>
References: <488463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488463/commits/da09c90f4fcf71d586cb0fe7ce02fbd9ddd37d6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-isearch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
index fb527df247ad..bd4b97adb99b 100644
--- a/pkgs/by-name/re/re-isearch/package.nix
+++ b/pkgs/by-name/re/re-isearch/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "re-Isearch";
-  version = "2.20220925.4.0a-unstable-2026-01-14";
+  version = "2.20220925.4.0a-unstable-2026-02-06";
 
   src = fetchFromGitHub {
     owner = "re-Isearch";
     repo = "re-Isearch";
-    rev = "304fa432f4f364c96e99e12f362d8c1f4c02db08";
-    hash = "sha256-B8fjW9ulGgoU7nZerv893PV6Blnq/Nyj2YYZBsu+Tf8=";
+    rev = "4295a8c6716d63d04738c5a6486914b51e3b6dcd";
+    hash = "sha256-rQoF4HTtdQQEj86g2g2MRJdwwlLNTUpunP9+f1IZOzg=";
   };
 
   patches = [
