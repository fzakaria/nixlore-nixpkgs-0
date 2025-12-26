From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] modrinth-app: add jdk25
Date: Fri, 26 Dec 2025 19:04:19 +0000
Message-ID: <474404.patch.b0e0e079e714@nixpkgs.nixlore.dev>
In-Reply-To: <474404@nixpkgs.nixlore.dev>
References: <474404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474404/commits/b0e0e079e7143a14593f85a124243aa64b69c6b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef4e7c1c5ffb02ada24690663d159a6d93027924)
---
 pkgs/by-name/mo/modrinth-app/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index be0442eabfbb..3047fe2aa192 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -7,6 +7,7 @@
   glib,
   glib-networking,
   gsettings-desktop-schemas,
+  jdk25,
   jdk17,
   jdk21,
   jdk8,
@@ -14,6 +15,7 @@
     jdk8
     jdk17
     jdk21
+    jdk25
   ],
   libGL,
   libjack2,
