From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lirc: add doronbehar to maintainers
Date: Wed, 27 May 2026 13:26:27 +0000
Message-ID: <524844.patch.434af9b74678@nixpkgs.nixlore.dev>
In-Reply-To: <524844@nixpkgs.nixlore.dev>
References: <524844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524844/commits/434af9b746784f4f5fe92bc9924f9bc784ebc1cb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lirc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lirc/package.nix b/pkgs/by-name/li/lirc/package.nix
index 8804bc81cf74..b05832c3b77c 100644
--- a/pkgs/by-name/li/lirc/package.nix
+++ b/pkgs/by-name/li/lirc/package.nix
@@ -141,6 +141,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.lirc.org/";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ pSub ];
+    maintainers = with lib.maintainers; [
+      pSub
+      doronbehar
+    ];
   };
 })
