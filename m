From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/25] vimPlugins.astrocore: 3.1.2 -> 4.0.0
Date: Mon, 07 Dec 2026 17:51:30 +0000
Message-ID: <598848.patch.b4952e8d117d@nixpkgs.nixlore.dev>
In-Reply-To: <598848@nixpkgs.nixlore.dev>
References: <598848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598848/commits/b4952e8d117d35e864e3115f65bd17c99c191239
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AstroNvim/astrocore/releases/tag/v4.0.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 27af9a8c955a..684bd28b0296 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1079,12 +1079,12 @@ final: prev: {
 
   astrocore = buildVimPlugin {
     pname = "astrocore";
-    version = "3.1.2";
+    version = "4.0.0";
     src = fetchFromGitHub {
       owner = "AstroNvim";
       repo = "astrocore";
-      tag = "v3.1.2";
-      hash = "sha256-rdn45y1i9YgqwoyGyzLS+fy7gh83XUSfSf8L5ek/hLo=";
+      tag = "v4.0.0";
+      hash = "sha256-yAN6+gB4xwKnzqRZ6dsyXYM+wiiReOtyxgQ45T9AYw0=";
     };
     meta.homepage = "https://github.com/AstroNvim/astrocore/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
