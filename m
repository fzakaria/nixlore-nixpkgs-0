From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ugdb: move env variable into env for structuredAttrs
Date: Sat, 28 Feb 2026 11:26:19 +0000
Message-ID: <495169.patch.159563f23e31@nixpkgs.nixlore.dev>
In-Reply-To: <495169@nixpkgs.nixlore.dev>
References: <495169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495169/commits/159563f23e3174d980697e57b1e9912c3bfff4a8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/ugdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ug/ugdb/package.nix b/pkgs/by-name/ug/ugdb/package.nix
index 89a62cdd16f7..dfaf43225f4f 100644
--- a/pkgs/by-name/ug/ugdb/package.nix
+++ b/pkgs/by-name/ug/ugdb/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-+J4gwjQXB905yk4b2GwpamXO/bHpwqMxw6GsnusbJKU=";
 
-  RUSTONIG_SYSTEM_LIBONIG = 1;
+  env.RUSTONIG_SYSTEM_LIBONIG = 1;
 
   # Upstream has a failing test :<
   doCheck = false;
