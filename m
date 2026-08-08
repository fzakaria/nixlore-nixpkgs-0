From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noriskclient-launcher: add support for jdk25
Date: Sat, 08 Aug 2026 13:50:17 +0000
Message-ID: <550490.patch.d44e0315efd5@nixpkgs.nixlore.dev>
In-Reply-To: <550490@nixpkgs.nixlore.dev>
References: <550490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550490/commits/d44e0315efd52bfa7d64c5bc0ec8bbe1a409d6d5
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noriskclient-launcher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
index 142a66b3e2fd..a81413694c15 100644
--- a/pkgs/by-name/no/noriskclient-launcher/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher/package.nix
@@ -5,6 +5,7 @@
   glib,
   glib-networking,
   gsettings-desktop-schemas,
+  jdk25,
   jdk17,
   jdk21,
   jdk8,
@@ -12,6 +13,7 @@
     jdk8
     jdk17
     jdk21
+    jdk25
   ],
   lib,
   libGL,
