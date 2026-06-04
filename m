From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matomo: 5.10.0 -> 5.10.1
Date: Thu, 04 Jun 2026 07:56:58 +0000
Message-ID: <527883.patch.8fd11720cee4@nixpkgs.nixlore.dev>
In-Reply-To: <527883@nixpkgs.nixlore.dev>
References: <527883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527883/commits/8fd11720cee49b3588ce4a4a916401959499f0ef
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matomo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index 50b6fea94708..4cddde2a145f 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matomo";
-  version = "5.10.0";
+  version = "5.10.1";
 
   src = fetchurl {
     url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-i7nRQRY2gAzMQmRNGaksq4B516MsQuXQZbzlEUWEsQw=";
+    hash = "sha256-TP1gQ3OAhdg2IEskocvP6VhBkHUEXFdq5+PvomjUnXA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
