From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qrcp: 0.11.7 -> 0.12.0
Date: Sun, 22 Nov 2026 00:59:28 +0000
Message-ID: <591543.patch.0616dd6b7951@nixpkgs.nixlore.dev>
In-Reply-To: <591543@nixpkgs.nixlore.dev>
References: <591543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591543/commits/0616dd6b7951af9d83e18c686820806d200ab56b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qr/qrcp/package.nix b/pkgs/by-name/qr/qrcp/package.nix
index 004e31a59376..1af4c8a90bb0 100644
--- a/pkgs/by-name/qr/qrcp/package.nix
+++ b/pkgs/by-name/qr/qrcp/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "qrcp";
-  version = "0.11.7";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "claudiodangelis";
     repo = "qrcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1b+Npxoih41KIXsMCP3v5CXrjD6Tc7vssAcBi749Th8=";
+    hash = "sha256-2NbLv5bDg4jiMSM7z3kPcVeHZqOmgfvJ2kJPAMXgn3U=";
   };
 
-  vendorHash = "sha256-caWENdKmZCuvXkw4jAABYDmyEr6+LvZc0glpI83XhdM=";
+  vendorHash = "sha256-owEM11NgWLtP4hqHlaxtWtwDCxCgPkTccq+rKGIN9X4=";
 
   subPackages = [ "." ];
 
