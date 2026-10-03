From: "lylythechosenone" <code@lysandermealy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xcode-build-server: fix typo
Date: Sat, 03 Oct 2026 18:31:25 +0000
Message-ID: <569921.patch.25dc29a5b8ec@nixpkgs.nixlore.dev>
In-Reply-To: <569921@nixpkgs.nixlore.dev>
References: <569921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569921/commits/25dc29a5b8ec866e55c7c3fbb49544fc204e926a
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcode-build-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xc/xcode-build-server/package.nix b/pkgs/by-name/xc/xcode-build-server/package.nix
index 695a10899ed5..85dbb2eeefd8 100644
--- a/pkgs/by-name/xc/xcode-build-server/package.nix
+++ b/pkgs/by-name/xc/xcode-build-server/package.nix
@@ -11,7 +11,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "1.3.0";
 
   strictDeps = true;
-  __structuredattrs = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "SolaWing";
