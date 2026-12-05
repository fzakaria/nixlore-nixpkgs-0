From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.snes9x: 0-unstable-2026-09-24 -> 0-unstable-2026-12-04
Date: Sat, 05 Dec 2026 00:42:45 +0000
Message-ID: <597737.patch.654288a1d286@nixpkgs.nixlore.dev>
In-Reply-To: <597737@nixpkgs.nixlore.dev>
References: <597737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597737/commits/654288a1d2861bf503def69aca2073919434d11d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit cd9fde8a305c7c580337cf6bddfe183011791778)
---
 pkgs/by-name/li/libretroPackages/cores/snes9x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/snes9x.nix b/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
index 6fe1f9c9fd78..95eb14014d05 100644
--- a/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "snes9x";
-  version = "0-unstable-2026-09-24";
+  version = "0-unstable-2026-12-04";
 
   src = fetchFromGitHub {
     owner = "snes9xgit";
     repo = "snes9x";
-    rev = "1bcc369e89f08243e0a462882fb1f3e42e51de3a";
-    hash = "sha256-9YK7SMHOU/v2eyzXMYb8iXhfdcQ4bDyLYE0E3j11OBI=";
+    rev = "b7fb5914329fe95fa2231915b56e71a4c65e6ae3";
+    hash = "sha256-oLcWie5BovEYve3fkRr3ejQAlALBZV6JI1tkP2GWmxk=";
   };
 
   makefile = "Makefile";
