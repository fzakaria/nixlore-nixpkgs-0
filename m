From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfswitch: 1.20.0 -> 1.21.0
Date: Mon, 07 Dec 2026 11:40:04 +0000
Message-ID: <598726.patch.5c6eec3fa9ae@nixpkgs.nixlore.dev>
In-Reply-To: <598726@nixpkgs.nixlore.dev>
References: <598726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598726/commits/5c6eec3fa9ae02a629d7f89152eabc9218373793
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfswitch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tf/tfswitch/package.nix b/pkgs/by-name/tf/tfswitch/package.nix
index 552287e18488..d38c46148450 100644
--- a/pkgs/by-name/tf/tfswitch/package.nix
+++ b/pkgs/by-name/tf/tfswitch/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "tfswitch";
-  version = "1.20.0";
+  version = "1.21.0";
 
   src = fetchFromGitHub {
     owner = "warrensbox";
     repo = "terraform-switcher";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-L6k3Hf9A9hL6+rlAvqCEIypSNSkAFUcDUlzvUKsby84=";
+    sha256 = "sha256-gMn2weXa0qZxqaEKOfSey9vNUifYyhFUvulegQT54lE=";
   };
 
-  vendorHash = "sha256-KEFg4sncUvNBhjEnuj/FG3jyGQvEZq4eucl5aGuwYOk=";
+  vendorHash = "sha256-hzZub1Clo+VKLFktLce0shSmp6J9fBWP+DiyBjOTYps=";
 
   # Disable tests since it requires network access and relies on the
   # presence of release.hashicorp.com
