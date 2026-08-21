From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] engrampa: 1.28.3 -> 1.28.5
Date: Fri, 21 Aug 2026 16:02:04 +0000
Message-ID: <555118.patch.6d749fda8b83@nixpkgs.nixlore.dev>
In-Reply-To: <555118@nixpkgs.nixlore.dev>
References: <555118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555118/commits/6d749fda8b83240774d6423a6aca669efdbb382e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/engrampa/compare/v1.28.3...v1.28.5
---
 pkgs/by-name/en/engrampa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/engrampa/package.nix b/pkgs/by-name/en/engrampa/package.nix
index 1bf70a46bda3..c72e6e3b4228 100644
--- a/pkgs/by-name/en/engrampa/package.nix
+++ b/pkgs/by-name/en/engrampa/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "engrampa";
-  version = "1.28.3";
+  version = "1.28.5";
 
   src = fetchFromGitHub {
     owner = "mate-desktop";
     repo = "engrampa";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-bmqCsbGz49wda1sMiAvG3XTGpFEwMvDx8ojuzxZ9MAI=";
+    hash = "sha256-v23uDb9WC7t0fIAGK20z+7I3NzbgWPH+POuE28jBfSk=";
   };
 
   nativeBuildInputs = [
