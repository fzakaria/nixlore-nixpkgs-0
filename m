From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go2rtc: 1.9.15 -> 1.10.0
Date: Sun, 29 Nov 2026 21:09:05 +0000
Message-ID: <595226.patch.bebf9a6d422d@nixpkgs.nixlore.dev>
In-Reply-To: <595226@nixpkgs.nixlore.dev>
References: <595226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595226/commits/bebf9a6d422d97803a82f57b26e123664febf057
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go2rtc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go2rtc/package.nix b/pkgs/by-name/go/go2rtc/package.nix
index b00b1b521dcc..c6ffd6458811 100644
--- a/pkgs/by-name/go/go2rtc/package.nix
+++ b/pkgs/by-name/go/go2rtc/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go2rtc";
-  version = "1.9.15";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "AlexxIT";
     repo = "go2rtc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UQCTCc1kP6qQHSqm1CocqTmTDWoVBdYeGtn4mjmPhfc=";
+    hash = "sha256-Z39GfKxBGPvcOU2Adfu+LL29eb0+z2zW5KKg1Y7edtQ=";
   };
 
-  vendorHash = "sha256-I8vtAQ7+NHdgghvxMrf+CGHGCtVPyP6FbGKvpbxEpgA=";
+  vendorHash = "sha256-wnEh1w2/G+vVtc/9upayIV5EhzTQdJ2FoZp3E4hm/5M=";
 
   env.CGO_ENABLED = 0;
 
