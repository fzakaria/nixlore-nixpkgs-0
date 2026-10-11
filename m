From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fceux: 2.6.6-unstable-2026-05-30 -> 2.7.0
Date: Sun, 11 Oct 2026 09:07:05 +0000
Message-ID: <572743.patch.a1eb1d352967@nixpkgs.nixlore.dev>
In-Reply-To: <572743@nixpkgs.nixlore.dev>
References: <572743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572743/commits/a1eb1d35296715488f61d96c06ec7ce744162aeb
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TASEmulators/fceux/compare/a62b868e9247c4aafd66f597cdfa8d2609704087...fceux-2.7.0

Changelog: https://github.com/TASEmulators/fceux/releases
---
 pkgs/by-name/fc/fceux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index de7d346fbec5..834d241e8c08 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -31,13 +31,13 @@ assert lib.elem ___qtVersion [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = "fceux";
-  version = "2.6.6-unstable-2026-05-30";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "TASEmulators";
     repo = "fceux";
-    rev = "a62b868e9247c4aafd66f597cdfa8d2609704087";
-    hash = "sha256-nwlBRlIMUoLJO4T6Grle2AJYTpHt+as/cBMBegsL748=";
+    rev = "fceux-${finalAttrs.version}";
+    hash = "sha256-SJ9axFIW3T8PykPnN6Itvxl6tkXKfrmbF880TtpcOVg=";
   };
 
   nativeBuildInputs = [
