From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] quickjs-ng: 0.17.0 -> 0.18.0
Date: Sun, 15 Nov 2026 09:53:45 +0000
Message-ID: <588526.patch.108330f98f11@nixpkgs.nixlore.dev>
In-Reply-To: <588526@nixpkgs.nixlore.dev>
References: <588526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588526/commits/108330f98f11369e1912190e9339fef16e8c2311
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0ababe4bb6cf1fa03f1b1e94f71f4752025e021c)
---
 pkgs/by-name/qu/quickjs-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quickjs-ng/package.nix b/pkgs/by-name/qu/quickjs-ng/package.nix
index e4764ad7d236..223476f454f4 100644
--- a/pkgs/by-name/qu/quickjs-ng/package.nix
+++ b/pkgs/by-name/qu/quickjs-ng/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quickjs-ng";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "quickjs-ng";
     repo = "quickjs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TmKpLIrGeTSYk77hfuIQtxT/k9cxUo30bICqFumgDrY=";
+    hash = "sha256-QRXB2TueNulfb451iCyumAdmewYRBdQwTlmIzETdPZY=";
   };
 
   outputs = [
