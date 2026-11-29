From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chainsaw: 2.18.0 -> 2.18.1
Date: Sun, 29 Nov 2026 22:08:40 +0000
Message-ID: <595254.patch.efc374355b53@nixpkgs.nixlore.dev>
In-Reply-To: <595254@nixpkgs.nixlore.dev>
References: <595254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595254/commits/efc374355b53d828db420dc867085bda86e119e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chainsaw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chainsaw/package.nix b/pkgs/by-name/ch/chainsaw/package.nix
index 20a20d2746a6..e7d6acf719a5 100644
--- a/pkgs/by-name/ch/chainsaw/package.nix
+++ b/pkgs/by-name/ch/chainsaw/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chainsaw";
-  version = "2.18.0";
+  version = "2.18.1";
 
   src = fetchFromGitHub {
     owner = "WithSecureOpenSource";
     repo = "chainsaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JHKpA4KssnU2MDGDmQ+r4vIFzMAxKRyYbSr81MWI1YE=";
+    hash = "sha256-1ksDBfSDhq79oTqynMuFlxXrDoy6+yjbGjRfA9evOSc=";
   };
 
-  cargoHash = "sha256-qZPdTEySJJvQ5/VOHeS3PjxLdqYWClerUXXq4lNI/Gc=";
+  cargoHash = "sha256-LPIsC7NhpZbZ1KcYj+4D1tQah+daLah5p0qrAtpECUM=";
 
   ldflags = [ "-s" ];
 
