From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dhcpcd: add booxter as maintainer
Date: Fri, 27 Nov 2026 10:27:55 +0000
Message-ID: <594054.patch.ceab3225ced7@nixpkgs.nixlore.dev>
In-Reply-To: <594054@nixpkgs.nixlore.dev>
References: <594054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594054/commits/ceab3225ced736cf42b55cdad30c6b26a8ec7f71
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 595f6078ca5e8e5a64d93b1086b8eca1664d2ac0)
---
 nixos/modules/services/networking/dhcpcd.nix | 2 ++
 pkgs/by-name/dh/dhcpcd/package.nix           | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index d2705d4fa2d9..7bf48b0b0e8c 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -128,6 +128,8 @@ in
 
 {
 
+  meta.maintainers = [ lib.maintainers.booxter ];
+
   ###### interface
 
   options = {
diff --git a/pkgs/by-name/dh/dhcpcd/package.nix b/pkgs/by-name/dh/dhcpcd/package.nix
index b7ef86a31b75..713b0342bbfa 100644
--- a/pkgs/by-name/dh/dhcpcd/package.nix
+++ b/pkgs/by-name/dh/dhcpcd/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://roy.marples.name/projects/dhcpcd";
     platforms = lib.platforms.linux ++ lib.platforms.freebsd ++ lib.platforms.openbsd;
     license = lib.licenses.bsd2;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.booxter ];
     mainProgram = "dhcpcd";
   };
 })
