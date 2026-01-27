From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot_4: add missing gettext dependency
Date: Tue, 27 Jan 2026 17:43:42 +0000
Message-ID: <484456.patch.75e83f1d9cda@nixpkgs.nixlore.dev>
In-Reply-To: <484456@nixpkgs.nixlore.dev>
References: <484456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484456/commits/75e83f1d9cda218fda10a27d5f77af02cff5d18a
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 5f312cdb6937..41605a7a3734 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -12,6 +12,7 @@
   fetchpatch,
   fontconfig,
   freetype,
+  gettext,
   glib,
   glslang,
   graphite2,
@@ -526,6 +527,7 @@ let
         ++ lib.optional withUdev udev;
 
         nativeBuildInputs = [
+          gettext
           installShellFiles
           perl
           pkg-config
