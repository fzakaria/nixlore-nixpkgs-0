From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomealie: 2.1.3 -> 2.1.5
Date: Sun, 08 Nov 2026 04:32:13 +0000
Message-ID: <584826.patch.637b78d177be@nixpkgs.nixlore.dev>
In-Reply-To: <584826@nixpkgs.nixlore.dev>
References: <584826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584826/commits/637b78d177be699464ecf87197919f671c232f03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomealie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomealie/default.nix b/pkgs/development/python-modules/aiomealie/default.nix
index cafc681c0ede..bdf2a34708bb 100644
--- a/pkgs/development/python-modules/aiomealie/default.nix
+++ b/pkgs/development/python-modules/aiomealie/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiomealie";
-  version = "2.1.3";
+  version = "2.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-mealie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yf/16+Yi7Wvafl9mH5ah6SYbMtrhIXsn/4ajyjidR+M=";
+    hash = "sha256-m2AVvqGTb1hIlDzcR/jZbOGH+BVJI//lCCpg483p0HQ=";
   };
 
   build-system = [ hatchling ];
