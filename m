From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty-graphics: fix meta.changelog url
Date: Mon, 27 Apr 2026 19:49:04 +0000
Message-ID: <514164.patch.4d94d7d6b345@nixpkgs.nixlore.dev>
In-Reply-To: <514164@nixpkgs.nixlore.dev>
References: <514164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514164/commits/4d94d7d6b345cb6b2c1d63b0e4940ba76e753aa5
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index 5a4183634801..ef3baea985b9 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -176,6 +176,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       if !withGraphics then
         "https://github.com/alacritty/alacritty/blob/v${finalAttrs.version}/CHANGELOG.md"
       else
-        "https://github.com/ayosec/alacritty/blob/v${finalAttrs.version}/CHANGELOG.md";
+        "https://github.com/ayosec/alacritty/blob/v${finalAttrs.version}-graphics/CHANGELOG.md";
   };
 })
