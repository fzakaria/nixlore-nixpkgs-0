From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stylelint: 17.16.0 -> 18.0.0-next.0
Date: Mon, 16 Nov 2026 13:32:55 +0000
Message-ID: <589016.patch.1560a505e3cb@nixpkgs.nixlore.dev>
In-Reply-To: <589016@nixpkgs.nixlore.dev>
References: <589016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589016/commits/1560a505e3cbdcca03e026dfd398691a5c878c46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stylelint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stylelint/package.nix b/pkgs/by-name/st/stylelint/package.nix
index 5550fdcbe5d0..eeb54d86b4ed 100644
--- a/pkgs/by-name/st/stylelint/package.nix
+++ b/pkgs/by-name/st/stylelint/package.nix
@@ -6,16 +6,16 @@
 }:
 buildNpmPackage rec {
   pname = "stylelint";
-  version = "17.16.0";
+  version = "18.0.0-next.0";
 
   src = fetchFromGitHub {
     owner = "stylelint";
     repo = "stylelint";
     tag = version;
-    hash = "sha256-PKOmPhDQpY63//gVLjt81Zvb9aNKW63l7dyTYfq5xQc=";
+    hash = "sha256-NjqgNiFDDjwdElobMXbAnUqcpaFLcBoi3rzjoZu51Wg=";
   };
 
-  npmDepsHash = "sha256-6QXOKwMxXy5+ncl0R3ATFmo59974Wc+ZU4mvr1DIO1g=";
+  npmDepsHash = "sha256-sPrlxzwxyXLPDcfTxoSOZRO145MapL7KdcRK6afq16Q=";
 
   npmFlags = [ "--legacy-peer-deps" ];
 
