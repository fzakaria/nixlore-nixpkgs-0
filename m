From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.concurrent-log-handler: 0.9.30 -> 0.9.31
Date: Wed, 28 Oct 2026 08:44:12 +0000
Message-ID: <579971.patch.25a31829c977@nixpkgs.nixlore.dev>
In-Reply-To: <579971@nixpkgs.nixlore.dev>
References: <579971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579971/commits/25a31829c9775e9876553250a53ef40e570cb1ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/concurrent-log-handler/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/concurrent-log-handler/default.nix b/pkgs/development/python-modules/concurrent-log-handler/default.nix
index 0fc1e695245f..4df6b0fa805f 100644
--- a/pkgs/development/python-modules/concurrent-log-handler/default.nix
+++ b/pkgs/development/python-modules/concurrent-log-handler/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "concurrent-log-handler";
-  version = "0.9.30";
+  version = "0.9.31";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Preston-Landers";
     repo = "concurrent-log-handler";
     tag = finalAttrs.version;
-    hash = "sha256-n/G5+KXVCIio9yjhV/bl9a/mDI+r1YVzC04m3fyC0wQ=";
+    hash = "sha256-Smka38ihmdaykmHCof1Ts2vgbg4R7kI18a/hpM9PZ4Q=";
   };
 
   build-system = [ hatchling ];
