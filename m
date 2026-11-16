From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fmt_{9,10,11,12}: enable structuredAttrs
Date: Mon, 16 Nov 2026 18:14:16 +0000
Message-ID: <589113.patch.8572bb7bfb9a@nixpkgs.nixlore.dev>
In-Reply-To: <589113@nixpkgs.nixlore.dev>
References: <589113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589113/commits/8572bb7bfb9a51bea47e13ae3fd3199d54511354
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fmt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index bd49d0b8e424..0bb3408e4a84 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -55,6 +55,8 @@ let
           ;
       };
 
+      __structuredAttrs = true;
+
       meta = {
         # last successful hydra build on darwin was in 2025
         broken = lib.versionOlder version "11" && stdenv.hostPlatform.isDarwin;
