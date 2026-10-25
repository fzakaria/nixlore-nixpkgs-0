From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zwave-js-ui: 11.24.3 -> 11.25.1
Date: Sun, 25 Oct 2026 17:16:02 +0000
Message-ID: <578905.patch.2e3eedede2e7@nixpkgs.nixlore.dev>
In-Reply-To: <578905@nixpkgs.nixlore.dev>
References: <578905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578905/commits/2e3eedede2e74645d2e84a2895c600913df10d5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zw/zwave-js-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zw/zwave-js-ui/package.nix b/pkgs/by-name/zw/zwave-js-ui/package.nix
index 41e82b10d473..1e1a2cf8a420 100644
--- a/pkgs/by-name/zw/zwave-js-ui/package.nix
+++ b/pkgs/by-name/zw/zwave-js-ui/package.nix
@@ -7,15 +7,15 @@
 
 buildNpmPackage rec {
   pname = "zwave-js-ui";
-  version = "11.24.3";
+  version = "11.25.1";
 
   src = fetchFromGitHub {
     owner = "zwave-js";
     repo = "zwave-js-ui";
     tag = "v${version}";
-    hash = "sha256-Td93QUARvZHK1FZEB4ard6Lo43TgMKpz129/Knu4OQI=";
+    hash = "sha256-E+EqbaznNUxmntrbdLNfZZUbunyCP/XA/T8Rpz1hg78=";
   };
-  npmDepsHash = "sha256-VS//DmkU/wP595PMslQIioAoOnW52kl8m5VX2qd+Geo=";
+  npmDepsHash = "sha256-QErifbWxobLCVyAr9PbOkGXCJD7NC8etnOmjji+L2Mg=";
 
   passthru.tests.zwave-js-ui = nixosTests.zwave-js-ui;
 
