From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heimer: enable darwin support
Date: Wed, 06 May 2026 12:04:09 +0000
Message-ID: <517286.patch.ed92e59848db@nixpkgs.nixlore.dev>
In-Reply-To: <517286@nixpkgs.nixlore.dev>
References: <517286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517286/commits/ed92e59848db5eed8264c0f1cfee1040c354d617
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heimer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heimer/package.nix b/pkgs/by-name/he/heimer/package.nix
index 93c1718fbe49..3524b6bc75f8 100644
--- a/pkgs/by-name/he/heimer/package.nix
+++ b/pkgs/by-name/he/heimer/package.nix
@@ -49,6 +49,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/juzzlin/Heimer/blob/${version}/CHANGELOG";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
