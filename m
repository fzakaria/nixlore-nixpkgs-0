From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xprin: 0.5.0 -> 0.6.0
Date: Thu, 12 Nov 2026 15:07:15 +0000
Message-ID: <587228.patch.8a6c88cc0d8d@nixpkgs.nixlore.dev>
In-Reply-To: <587228@nixpkgs.nixlore.dev>
References: <587228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587228/commits/8a6c88cc0d8d4082dd2130e8e55f3fcdbdd0a074
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xprin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xp/xprin/package.nix b/pkgs/by-name/xp/xprin/package.nix
index bb790735f484..fdfda87c2af8 100644
--- a/pkgs/by-name/xp/xprin/package.nix
+++ b/pkgs/by-name/xp/xprin/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "xprin";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "crossplane-contrib";
     repo = "xprin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JAsiOCQo8RnNTUmnLGJn+Ro3AE5P5/IT3p/yrbV+5tI=";
+    hash = "sha256-3UtQuG9cCIzyrAbfji4vzmeHsW50gTDZk8bmuEDLgQM=";
   };
 
-  vendorHash = "sha256-8trj5T6ShvHXFB3W8F++ton71F8XDn2kyoZPIdPmEyo=";
+  vendorHash = "sha256-F16iD1+HHOyawrKLNhhIfHbwyUoXgE6wWQlcii1mcz8=";
 
   subPackages = [
     "cmd/xprin"
