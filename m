From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-librespot: 0.9.0 -> 0.10.3
Date: Sun, 02 Aug 2026 20:24:32 +0000
Message-ID: <548552.patch.bc24c8da2950@nixpkgs.nixlore.dev>
In-Reply-To: <548552@nixpkgs.nixlore.dev>
References: <548552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548552/commits/bc24c8da295012198f6ed5b6ea1fde92d5e5cb4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-librespot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-librespot/package.nix b/pkgs/by-name/go/go-librespot/package.nix
index 8af2bdf9730c..25ce94dbd69d 100644
--- a/pkgs/by-name/go/go-librespot/package.nix
+++ b/pkgs/by-name/go/go-librespot/package.nix
@@ -13,7 +13,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-librespot";
-  version = "0.9.0";
+  version = "0.10.3";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "devgianlu";
     repo = "go-librespot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eslGEBJnx6mzmmhH+EW+ziDon/cSzbVUTR5HRaGqJrk=";
+    hash = "sha256-wjqi20q1YuZ///sdPGYSyBxvW6G51Ydw+9boXYyzZoc=";
   };
 
-  vendorHash = "sha256-FOoW1SdTTB2u5EX/Pktld7mBZCEgF85H4KM+/1puWgg=";
+  vendorHash = "sha256-fxB99qZE+U355iKJHIl7LgxqHmYgCiU1FpbyObTXVcQ=";
 
   subPackages = [ "cmd/daemon" ];
 
