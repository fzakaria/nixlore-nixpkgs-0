From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go2rtc: 1.9.14 -> 1.9.15
Date: Sun, 25 Oct 2026 14:26:44 +0000
Message-ID: <578821.patch.79e2be3c3cbe@nixpkgs.nixlore.dev>
In-Reply-To: <578821@nixpkgs.nixlore.dev>
References: <578821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578821/commits/79e2be3c3cbed09f1f3e719387b79639ca05b139
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go2rtc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go2rtc/package.nix b/pkgs/by-name/go/go2rtc/package.nix
index 1226ab9526c3..b00b1b521dcc 100644
--- a/pkgs/by-name/go/go2rtc/package.nix
+++ b/pkgs/by-name/go/go2rtc/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go2rtc";
-  version = "1.9.14";
+  version = "1.9.15";
 
   src = fetchFromGitHub {
     owner = "AlexxIT";
     repo = "go2rtc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LwMQeRUIIsbsxaX9EItmlGSab4ssidI2Eklw39hXEHQ=";
+    hash = "sha256-UQCTCc1kP6qQHSqm1CocqTmTDWoVBdYeGtn4mjmPhfc=";
   };
 
-  vendorHash = "sha256-fbDHuLuajAMOQwqyvLdQJYglcygjo4EDqPEjeiSWz2Y=";
+  vendorHash = "sha256-I8vtAQ7+NHdgghvxMrf+CGHGCtVPyP6FbGKvpbxEpgA=";
 
   env.CGO_ENABLED = 0;
 
