From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liana: fix build with system sqlite
Date: Tue, 17 Nov 2026 18:59:11 +0000
Message-ID: <589615.patch.a4e9cba4ff2e@nixpkgs.nixlore.dev>
In-Reply-To: <589615@nixpkgs.nixlore.dev>
References: <589615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589615/commits/a4e9cba4ff2e5b4916afdde71e0ae4b4e84daa9c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/liana/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/liana/package.nix b/pkgs/by-name/li/liana/package.nix
index e7b0fe6031f9..806e273cf192 100644
--- a/pkgs/by-name/li/liana/package.nix
+++ b/pkgs/by-name/li/liana/package.nix
@@ -12,6 +12,7 @@
   fontconfig,
   freetype,
   libGL,
+  sqlite,
   udev,
   libxkbcommon,
   wayland,
@@ -62,6 +63,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     fontconfig
+    sqlite
     udev
   ];
 
