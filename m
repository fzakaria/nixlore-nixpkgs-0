From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/53] wooting-udev-rules: set license to publicDomain we think that these rules are so simple that they are uncopyrightable.
Date: Wed, 03 Sep 2025 21:24:39 +0000
Message-ID: <439982.patch.da0a91673558@nixpkgs.nixlore.dev>
In-Reply-To: <439982@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982/commits/da0a91673558120f253068f49d15b7c44f676176
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wooting-udev-rules/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/wooting-udev-rules/package.nix b/pkgs/by-name/wo/wooting-udev-rules/package.nix
index 40047cdade55..94cb0fee812a 100644
--- a/pkgs/by-name/wo/wooting-udev-rules/package.nix
+++ b/pkgs/by-name/wo/wooting-udev-rules/package.nix
@@ -27,7 +27,8 @@ stdenv.mkDerivation {
     homepage = "https://help.wooting.io/article/147-configuring-device-access-for-wootility-under-linux-udev-rules";
     description = "udev rules that give NixOS permission to communicate with Wooting keyboards";
     platforms = platforms.linux;
-    license = "unknown";
+    # We think they are so simple that they are uncopyrightable
+    license = lib.licenses.publicDomain;
     maintainers = with maintainers; [
       returntoreality
     ];
