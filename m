From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-authenticator: 1.1.2 -> 1.1.3
Date: Sun, 14 Sep 2025 11:38:13 +0000
Message-ID: <442888.patch.c7ba80893fd9@nixpkgs.nixlore.dev>
In-Reply-To: <442888@nixpkgs.nixlore.dev>
References: <442888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442888/commits/c7ba80893fd9388f61f7257191cd4703078fbfd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-authenticator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-authenticator/package.nix b/pkgs/by-name/pr/proton-authenticator/package.nix
index 28efc429ec04..d3d044edd47f 100644
--- a/pkgs/by-name/pr/proton-authenticator/package.nix
+++ b/pkgs/by-name/pr/proton-authenticator/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-authenticator";
-  version = "1.1.2";
+  version = "1.1.3";
 
   src = fetchurl {
     url = "https://proton.me/download/authenticator/linux/ProtonAuthenticator_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-66OqxTlW0DsKH8+HcxzH7zettNm1eXP0ZjUp7ksYpXc=";
+    hash = "sha256-DJ1IquyRky7F1MxCQtlC8YkNlniFVrGvUhPwFS+BLfw=";
   };
 
   dontConfigure = true;
