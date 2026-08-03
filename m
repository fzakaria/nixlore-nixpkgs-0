From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxcrypt: enable structuredAttrs
Date: Mon, 03 Aug 2026 10:32:32 +0000
Message-ID: <548758.patch.50f56da2541d@nixpkgs.nixlore.dev>
In-Reply-To: <548758@nixpkgs.nixlore.dev>
References: <548758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548758/commits/50f56da2541d6ac0a9b304a237201d2ad256aa16
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxcrypt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index 4387d24a61e4..c648cc46383a 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -97,6 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/besser82/libxcrypt/blob/v${finalAttrs.version}/NEWS";
     description = "Extended crypt library for descrypt, md5crypt, bcrypt, and others";
