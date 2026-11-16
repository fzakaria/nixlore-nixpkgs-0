From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fontconfig: enable structuredAttrs
Date: Mon, 16 Nov 2026 13:18:17 +0000
Message-ID: <589008.patch.5b9060e820fb@nixpkgs.nixlore.dev>
In-Reply-To: <589008@nixpkgs.nixlore.dev>
References: <589008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589008/commits/5b9060e820fba46bfab70602988ab926ec5cc94c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 5a0bd5f49d12..cbfbc632d445 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -121,6 +121,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for font customization and configuration";
     homepage = "http://fontconfig.org/";
