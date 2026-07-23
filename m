From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ddccontrol: substitute in configure.ac with --replace-fail
Date: Thu, 23 Jul 2026 15:01:51 +0000
Message-ID: <544891.patch.aa14d09fcc8e@nixpkgs.nixlore.dev>
In-Reply-To: <544891@nixpkgs.nixlore.dev>
References: <544891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544891/commits/aa14d09fcc8ee1c10b011442bb9d759ffbdef9e9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddccontrol/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dd/ddccontrol/package.nix b/pkgs/by-name/dd/ddccontrol/package.nix
index 57b148c4ce92..31279ec0d5ea 100644
--- a/pkgs/by-name/dd/ddccontrol/package.nix
+++ b/pkgs/by-name/dd/ddccontrol/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   prePatch = ''
     substituteInPlace configure.ac              \
-      --replace                                 \
+      --replace-fail                            \
       "\$""{datadir}/ddccontrol-db"             \
       "${ddccontrol-db}/share/ddccontrol-db"
 
