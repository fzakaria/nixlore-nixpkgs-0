From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kapp: 0.66.0 -> 0.66.2
Date: Sun, 29 Nov 2026 16:09:49 +0000
Message-ID: <595103.patch.d82febfb3706@nixpkgs.nixlore.dev>
In-Reply-To: <595103@nixpkgs.nixlore.dev>
References: <595103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595103/commits/d82febfb3706b9b92764c38dc96743d79fa6420e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kapp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kapp/package.nix b/pkgs/by-name/ka/kapp/package.nix
index 3fc2fbc8d2c5..3fc8ebc09e97 100644
--- a/pkgs/by-name/ka/kapp/package.nix
+++ b/pkgs/by-name/ka/kapp/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kapp";
-  version = "0.66.0";
+  version = "0.66.2";
 
   src = fetchFromGitHub {
     owner = "carvel-dev";
     repo = "kapp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Fs15mvxg3MxQpis1f9eOGOE516THazTIKs0ZiqV15Xk=";
+    hash = "sha256-6C1+9EZ252UGpLZDz3qFgnYp1/3llArZmI6lAiq3HGk=";
   };
 
   vendorHash = null;
