From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lan-mouse: fix build with system libgit2
Date: Tue, 10 Nov 2026 01:45:54 +0000
Message-ID: <585842.patch.26366a173969@nixpkgs.nixlore.dev>
In-Reply-To: <585842@nixpkgs.nixlore.dev>
References: <585842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585842/commits/26366a173969e4f8adb012e9889e429277f7fb89
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lan-mouse/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
index 0c086a58ef8a..91f6270734ca 100644
--- a/pkgs/by-name/la/lan-mouse/package.nix
+++ b/pkgs/by-name/la/lan-mouse/package.nix
@@ -6,6 +6,7 @@
   glib,
   gtk4,
   libadwaita,
+  libgit2,
   libx11,
   libxtst,
   pkg-config,
@@ -32,6 +33,7 @@ rustPlatform.buildRustPackage rec {
     glib
     gtk4
     libadwaita
+    libgit2
     libx11
     libxtst
   ];
