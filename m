From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] vimPlugins.vim-plug: 0.14.0-unstable-2026-10-15 -> 0.15.0
Date: Tue, 10 Nov 2026 21:58:34 +0000
Message-ID: <586430.patch.b6b5d32e2efa@nixpkgs.nixlore.dev>
In-Reply-To: <586430@nixpkgs.nixlore.dev>
References: <586430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586430/commits/b6b5d32e2efaa7ba4f91422a3c3caea6b66b2183
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index d2d598605b15..ba5cf98c0345 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -23562,12 +23562,12 @@ final: prev: {
 
   vim-plug = buildVimPlugin {
     pname = "vim-plug";
-    version = "0.14.0-unstable-2026-10-15";
+    version = "0.15.0";
     src = fetchFromGitHub {
       owner = "junegunn";
       repo = "vim-plug";
-      rev = "7e5aae5e1187842cb0b1d8def986e48d481c4410";
-      hash = "sha256-b2AMS15l1j/5v8IYdhz8JDGW+UvmbqUN3YS4uO4CYsE=";
+      tag = "0.15.0";
+      hash = "sha256-BMeLUcGJtP25/W96lSUFAot68zqdv+jiKnmcJguUrOI=";
     };
     meta.homepage = "https://github.com/junegunn/vim-plug/";
     meta.license = getLicenseFromSpdxId "MIT";
