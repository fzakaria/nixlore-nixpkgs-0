From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fcitx5: 5.1.23 -> 5.1.25
Date: Sat, 05 Dec 2026 11:52:04 +0000
Message-ID: <597903.patch.9cd3c581be62@nixpkgs.nixlore.dev>
In-Reply-To: <597903@nixpkgs.nixlore.dev>
References: <597903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597903/commits/9cd3c581be62281adf7b2da332fb472b36b03ba7
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5/package.nix b/pkgs/by-name/fc/fcitx5/package.nix
index c85319bf48fd..37036adeca1c 100644
--- a/pkgs/by-name/fc/fcitx5/package.nix
+++ b/pkgs/by-name/fc/fcitx5/package.nix
@@ -46,13 +46,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5";
-  version = "5.1.23";
+  version = "5.1.25";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = finalAttrs.pname;
     tag = finalAttrs.version;
-    hash = "sha256-5RDLAUqIOQiDt8CsMFXof8Y7F79Reyhpv7tcW57uw+Y=";
+    hash = "sha256-1/sJErKz/fiLDzJcRs6YinVYQZ90M6fsxal/40bdeLQ=";
     fetchSubmodules = true;
   };
 
