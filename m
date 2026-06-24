From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] librepods: set __structuredAttrs & strictDeps
Date: Wed, 24 Jun 2026 13:47:37 +0000
Message-ID: <534953.patch.67ee54651609@nixpkgs.nixlore.dev>
In-Reply-To: <534953@nixpkgs.nixlore.dev>
References: <534953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534953/commits/67ee54651609454a53dc49ded55b7d4f1d34be65
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b1cdb7273b59bbcee2c9ba465f68f24d30cfba25)
---
 pkgs/by-name/li/librepods/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/librepods/package.nix b/pkgs/by-name/li/librepods/package.nix
index 180d130f621a..6ec5dd872703 100644
--- a/pkgs/by-name/li/librepods/package.nix
+++ b/pkgs/by-name/li/librepods/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "librepods";
   version = "0.2.5";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "kavishdevar";
     repo = "librepods";
