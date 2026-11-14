From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nexttrace: 1.7.3 -> 1.7.6
Date: Sat, 14 Nov 2026 08:23:23 +0000
Message-ID: <588014.patch.8e3f0b46dd86@nixpkgs.nixlore.dev>
In-Reply-To: <588014@nixpkgs.nixlore.dev>
References: <588014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588014/commits/8e3f0b46dd864adfd0b09c8e1420516372f4df01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexttrace/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nexttrace/package.nix b/pkgs/by-name/ne/nexttrace/package.nix
index 0102f0b764f1..8f8112a5c605 100644
--- a/pkgs/by-name/ne/nexttrace/package.nix
+++ b/pkgs/by-name/ne/nexttrace/package.nix
@@ -7,15 +7,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "nexttrace";
-  version = "1.7.3";
+  version = "1.7.6";
 
   src = fetchFromGitHub {
     owner = "nxtrace";
     repo = "NTrace-core";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-0F03rcEFjUU1igbA3JSMN8rTyf96wVa2r/4gvwkiZHk=";
+    sha256 = "sha256-wcS/HgErLkP3YhWeHujtjJU3c/5GrW0vl2IrnYuWAPs=";
   };
-  vendorHash = "sha256-97XoiGVBQMwvQUmayKP7l6/PrxOiw1W6xUJQvbxOudA=";
+  vendorHash = "sha256-SRrWYyv8aDOBtGPSHat8umNArrIn+henPwb1l5JRN3s=";
 
   buildInputs = [ libpcap ];
 
