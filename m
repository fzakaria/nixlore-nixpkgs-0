From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] lincity: add maintainer iedame
Date: Wed, 21 Jan 2026 21:55:23 +0000
Message-ID: <482436.patch.54a7799fa4d4@nixpkgs.nixlore.dev>
In-Reply-To: <482436@nixpkgs.nixlore.dev>
References: <482436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482436/commits/54a7799fa4d46e62ffc634414ea1c6098956ac37
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97d35d94bf4b08ae00af91ed8114ec3e9feae8b1)
---
 pkgs/by-name/li/lincity/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lincity/package.nix b/pkgs/by-name/li/lincity/package.nix
index 5b49bb1feb20..571a59053726 100644
--- a/pkgs/by-name/li/lincity/package.nix
+++ b/pkgs/by-name/li/lincity/package.nix
@@ -80,6 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "xlincity";
     license = lib.licenses.gpl2Plus;
     homepage = "https://sourceforge.net/projects/lincity";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
   };
 })
