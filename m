From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-vcache: set platform to linux
Date: Thu, 10 Dec 2026 19:57:11 +0000
Message-ID: <600471.patch.e504633d86ae@nixpkgs.nixlore.dev>
In-Reply-To: <600471@nixpkgs.nixlore.dev>
References: <600471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600471/commits/e504633d86ae82fdb1c0457b10605fa3a708161b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-vcache/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/django-vcache/default.nix b/pkgs/development/python-modules/django-vcache/default.nix
index b23a592c357c..05e3bddd3b97 100644
--- a/pkgs/development/python-modules/django-vcache/default.nix
+++ b/pkgs/development/python-modules/django-vcache/default.nix
@@ -60,5 +60,6 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       felbinger
     ];
+    platforms = lib.platforms.linux;
   };
 })
