From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iana-etc: mark as supported on all platforms
Date: Sat, 26 Sep 2026 21:05:50 +0000
Message-ID: <567244.patch.fd1865285699@nixpkgs.nixlore.dev>
In-Reply-To: <567244@nixpkgs.nixlore.dev>
References: <567244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567244/commits/fd186528569982f708e40c72d8c92b7367d5420f
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iana-etc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ia/iana-etc/package.nix b/pkgs/by-name/ia/iana-etc/package.nix
index da283674f11c..69c28df61807 100644
--- a/pkgs/by-name/ia/iana-etc/package.nix
+++ b/pkgs/by-name/ia/iana-etc/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     homepage = "https://github.com/Mic92/iana-etc";
     description = "IANA protocol and port number assignments (/etc/protocols and /etc/services)";
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.all;
     license = lib.licenses.mit;
   };
 }
