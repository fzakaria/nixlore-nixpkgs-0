From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nexttrace: 1.7.6 -> 1.7.7
Date: Sun, 06 Dec 2026 14:41:36 +0000
Message-ID: <598328.patch.66fd7ff44890@nixpkgs.nixlore.dev>
In-Reply-To: <598328@nixpkgs.nixlore.dev>
References: <598328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598328/commits/66fd7ff44890a358fe8c8babcdca6893b7364500
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexttrace/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nexttrace/package.nix b/pkgs/by-name/ne/nexttrace/package.nix
index defff9781782..a7ca63793838 100644
--- a/pkgs/by-name/ne/nexttrace/package.nix
+++ b/pkgs/by-name/ne/nexttrace/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nexttrace";
-  version = "1.7.6";
+  version = "1.7.7";
 
   src = fetchFromGitHub {
     owner = "nxtrace";
     repo = "NTrace-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wcS/HgErLkP3YhWeHujtjJU3c/5GrW0vl2IrnYuWAPs=";
+    hash = "sha256-8AQ85OUMAxZWThcPjw082on4wmZqxK/cGa60A8iLxyc=";
   };
 
-  vendorHash = "sha256-SRrWYyv8aDOBtGPSHat8umNArrIn+henPwb1l5JRN3s=";
+  vendorHash = "sha256-po4yen3LHner7He7xiB2DImG6TedOCFdQLx+Zri7koE=";
 
   buildInputs = [ libpcap ];
 
