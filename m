From: "Emilia" <emilia@emilia.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] finalmouse-udev-rules: 2026-01-27 -> 2026-10-16
Date: Wed, 28 Oct 2026 21:32:10 +0000
Message-ID: <580241.patch.79802e759295@nixpkgs.nixlore.dev>
In-Reply-To: <580241@nixpkgs.nixlore.dev>
References: <580241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580241/commits/79802e759295a4882f6cb6553cc5fdeb0c03a830
X-GitHub-Login: Emiliaaah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finalmouse-udev-rules/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
index ef6e1ee4b15b..37d98a69a51a 100644
--- a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
+++ b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation {
   pname = "finalmouse-udev-rules";
-  version = "0-unstable-2026-01-27";
+  version = "0-unstable-2026-10-16";
 
   src = fetchFromGitHub {
     owner = "teamfinalmouse";
     repo = "xpanel-linux-permissions";
-    rev = "49ba1bf19e7d1f05306baaf72e4514c1f12f139a";
-    hash = "sha256-+tStBzGrPop0zKNf0qIp2PCrVRy2CcFpIrvgft9YkbE=";
+    rev = "153b46312ef4cd2775d7e0c8b3e256f2c0398265";
+    hash = "sha256-oDufIqFVW2rRRB8oWc36BZMYkeZvW5phJsbL9Ai7JaU=";
   };
 
   dontUnpack = true;
