From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] recaf-launcher: bump to jdk 25
Date: Tue, 04 Nov 2025 11:14:10 +0000
Message-ID: <458428.patch.8d52e5c0f818@nixpkgs.nixlore.dev>
In-Reply-To: <458428@nixpkgs.nixlore.dev>
References: <458428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458428/commits/8d52e5c0f8184d47ee992ae551a997eb7e7f1a70
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recaf-launcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/recaf-launcher/package.nix b/pkgs/by-name/re/recaf-launcher/package.nix
index 1c869bf20cba..f43ced0657e9 100644
--- a/pkgs/by-name/re/recaf-launcher/package.nix
+++ b/pkgs/by-name/re/recaf-launcher/package.nix
@@ -19,7 +19,7 @@ buildFHSEnv {
     p: with p; [
       jar
 
-      openjdk23
+      jdk25
       xorg.libX11
       at-spi2-atk
       cairo
