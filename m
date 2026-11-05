From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amass: 5.1.2 -> 5.1.3
Date: Thu, 05 Nov 2026 19:53:50 +0000
Message-ID: <583762.patch.3ccef178adbd@nixpkgs.nixlore.dev>
In-Reply-To: <583762@nixpkgs.nixlore.dev>
References: <583762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583762/commits/3ccef178adbd9dcf50ca578eeb77e03b704f7b48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amass/package.nix b/pkgs/by-name/am/amass/package.nix
index de9dba63bf06..6485b6466168 100644
--- a/pkgs/by-name/am/amass/package.nix
+++ b/pkgs/by-name/am/amass/package.nix
@@ -8,7 +8,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "amass";
-  version = "5.1.2";
+  version = "5.1.3";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libpostalWithData ];
@@ -17,7 +17,7 @@ buildGo127Module (finalAttrs: {
     owner = "owasp-amass";
     repo = "Amass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mcn2toApgVm9zYN/bw14fW7j0b3wJG54jm4cTEpuOmY=";
+    hash = "sha256-XypU8Z2RptwXM0vrLqsK+oglt8p4LVv7o9COIq261ro=";
   };
 
   vendorHash = "sha256-5gRMV65BmDepQyKSY78XHkxOybVav7MlRzqX7gSoi4A=";
