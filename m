From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openomf: fix icons hash
Date: Fri, 20 Nov 2026 21:50:42 +0000
Message-ID: <591022.patch.7715b1d61734@nixpkgs.nixlore.dev>
In-Reply-To: <591022@nixpkgs.nixlore.dev>
References: <591022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591022/commits/7715b1d617341577fc331e35046723a777b04e36
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openomf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openomf/package.nix b/pkgs/by-name/op/openomf/package.nix
index bed3b3f12465..d34dcf1b603a 100644
--- a/pkgs/by-name/op/openomf/package.nix
+++ b/pkgs/by-name/op/openomf/package.nix
@@ -28,7 +28,7 @@ let
   };
   icons = fetchurl {
     url = "https://www.omf2097.com/pub/files/omf/openomf-icons.zip";
-    hash = "sha256-8LWmrkY3ZiXcuVe0Zj90RQFUTwM27dJ4ev9TiBGoVk0=";
+    hash = "sha256-nsmM1daT2IKh8DIai9EzulhPFXTOCedXpKt4qvbR3w4=";
   };
   musicRemixes = fetchurl {
     url = "https://github.com/omf2097/openomf-music-mod/releases/download/1.0/openomf-mods-1.0.zip";
