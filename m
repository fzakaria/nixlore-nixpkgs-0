From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] modrinth-app: add jdk25
Date: Sun, 30 Nov 2025 13:58:03 +0000
Message-ID: <466573.patch.ef4e7c1c5ffb@nixpkgs.nixlore.dev>
In-Reply-To: <466573@nixpkgs.nixlore.dev>
References: <466573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466573/commits/ef4e7c1c5ffb02ada24690663d159a6d93027924
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
