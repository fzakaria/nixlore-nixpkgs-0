From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mplus-outline-fonts.*: enable strictDeps, structuredAttrs
Date: Sun, 27 Sep 2026 00:02:42 +0000
Message-ID: <567285.patch.2e53c9f7fbe8@nixpkgs.nixlore.dev>
In-Reply-To: <567285@nixpkgs.nixlore.dev>
References: <567285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567285/commits/2e53c9f7fbe8f961a9e2d32c436f1aecd66f917c
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/mplus-outline-fonts/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/data/fonts/mplus-outline-fonts/default.nix b/pkgs/data/fonts/mplus-outline-fonts/default.nix
index 26ab9133a9a6..1bd59f65642e 100644
--- a/pkgs/data/fonts/mplus-outline-fonts/default.nix
+++ b/pkgs/data/fonts/mplus-outline-fonts/default.nix
@@ -14,6 +14,9 @@ in
     pname = "${pname}-osdn";
     version = "063a";
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     src = fetchurl {
       url = "mirror://osdn/mplus-fonts/62344/mplus-TESTFLIGHT-063a.tar.xz";
       hash = "sha256-ROuXO0tq/1dN5FTbEF3cI+Z0nCKUc0vZyx4Nc05M3Xk=";
@@ -34,6 +37,9 @@ in
     pname = "${pname}-github";
     version = "0-unstable-2022-03-19";
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     src = fetchFromGitHub {
       owner = "coz-m";
       repo = "MPLUS_FONTS";
