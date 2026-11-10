From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmlive: fix build by adding sqlite
Date: Tue, 10 Nov 2026 02:17:02 +0000
Message-ID: <585871.patch.a9c65d911678@nixpkgs.nixlore.dev>
In-Reply-To: <585871@nixpkgs.nixlore.dev>
References: <585871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585871/commits/a9c65d9116780b8ed4029dee4c8a164e7821cec6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmlive/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
index a301ddd61701..98ba97328d9a 100644
--- a/pkgs/by-name/dm/dmlive/package.nix
+++ b/pkgs/by-name/dm/dmlive/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   makeWrapper,
   openssl,
+  sqlite,
   mpv,
   ffmpeg,
 }:
@@ -37,6 +38,7 @@ rustPlatform.buildRustPackage {
 
   buildInputs = [
     openssl
+    sqlite
   ];
 
   postInstall = ''
