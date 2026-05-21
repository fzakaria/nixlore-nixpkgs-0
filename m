From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virtualbox: remove not required default.nix from callPackage
Date: Thu, 21 May 2026 15:39:10 +0000
Message-ID: <522696.patch.740b34f29682@nixpkgs.nixlore.dev>
In-Reply-To: <522696@nixpkgs.nixlore.dev>
References: <522696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522696/commits/740b34f2968262db257876c8d60cda97f6b95967
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virtualbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index c9b151a4e15b..449c2cbac455 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -84,7 +84,7 @@ let
   # modsrc at all.
   withModsrc = !enableKvm;
 
-  virtualboxGuestAdditionsIso = callPackage ./guest-additions-iso/default.nix {
+  virtualboxGuestAdditionsIso = callPackage ./guest-additions-iso {
     inherit virtualboxVersion;
   };
 
