From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxls: 1.6.3 -> 1.6.4
Date: Mon, 12 Oct 2026 16:01:16 +0000
Message-ID: <573263.patch.0266a6758f9c@nixpkgs.nixlore.dev>
In-Reply-To: <573263@nixpkgs.nixlore.dev>
References: <573263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573263/commits/0266a6758f9c7a0daec9d2a7c903583c8f032d16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxls/package.nix b/pkgs/by-name/li/libxls/package.nix
index 2b05808ea436..209206e6eb1d 100644
--- a/pkgs/by-name/li/libxls/package.nix
+++ b/pkgs/by-name/li/libxls/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxls";
-  version = "1.6.3";
+  version = "1.6.4";
 
   src = fetchFromGitHub {
     owner = "libxls";
     repo = "libxls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KbITHQ9s2RUeo8zR53R9s4WUM6z8zzddz1k47So0Mlw=";
+    hash = "sha256-AOeFeUM57QVpyszC7JS1w8cU2MSzX/omQSeyrVhqD/M=";
   };
 
   # workaround required to build against gettext >= 0.25
