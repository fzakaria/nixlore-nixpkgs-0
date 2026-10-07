From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overpush: 0.4.7 -> 0.4.8
Date: Wed, 07 Oct 2026 12:07:04 +0000
Message-ID: <571289.patch.7385e20fccb6@nixpkgs.nixlore.dev>
In-Reply-To: <571289@nixpkgs.nixlore.dev>
References: <571289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571289/commits/7385e20fccb6187134be98175d79f85207635f1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overpush/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ov/overpush/package.nix b/pkgs/by-name/ov/overpush/package.nix
index 114de0299538..6199fc3672b3 100644
--- a/pkgs/by-name/ov/overpush/package.nix
+++ b/pkgs/by-name/ov/overpush/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "overpush";
-  version = "0.4.7";
+  version = "0.4.8";
 
   src = fetchFromGitHub {
     owner = "mrusme";
     repo = "overpush";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I4i1HhqvliSFiL8rFhKF5qrfPsUuxDTE79V/Q7Js+xs=";
+    hash = "sha256-Tzi5fJ2wiuiw7NFFtTogr6bfrmCr7vL9DCoO+cS4wrs=";
   };
 
-  vendorHash = "sha256-2KUWWATRwwtA/1Nm2JQrDS8f0ZIca/f190DSNtjemZE=";
+  vendorHash = "sha256-DSP0ptrxhDk34Pvq5U/JAsAWNYTZLXazsC5GkB/gjdo=";
 
   env.CGO_ENABLED = "0";
 
