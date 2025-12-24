From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/29] nemo-fileroller: move PKG_CONFIG env variables into env for structuredAttrs
Date: Wed, 24 Dec 2025 22:28:52 +0000
Message-ID: <473942.patch.0e9d5e426816@nixpkgs.nixlore.dev>
In-Reply-To: <473942@nixpkgs.nixlore.dev>
References: <473942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473942/commits/0e9d5e426816021c0ad8c90e50523f36dc326eb6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nemo-fileroller/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nemo-fileroller/package.nix b/pkgs/by-name/ne/nemo-fileroller/package.nix
index 3f2abc7be5e5..39225ebed4fa 100644
--- a/pkgs/by-name/ne/nemo-fileroller/package.nix
+++ b/pkgs/by-name/ne/nemo-fileroller/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
       --replace "GNOMELOCALEDIR" "${cinnamon-translations}/share/locale"
   '';
 
-  PKG_CONFIG_LIBNEMO_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/${nemo.extensiondir}";
+  env.PKG_CONFIG_LIBNEMO_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/${nemo.extensiondir}";
 
   meta = {
     homepage = "https://github.com/linuxmint/nemo-extensions/tree/master/nemo-fileroller";
