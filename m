From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pocl: 7.0-unstable-2025-09-30 -> 7.1
Date: Sat, 11 Oct 2025 10:51:23 +0000
Message-ID: <450965.patch.a9c117801477@nixpkgs.nixlore.dev>
In-Reply-To: <450965@nixpkgs.nixlore.dev>
References: <450965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450965/commits/a9c11780147765e5116ce603e5715fd503cb9d67
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index 24289dcd6eba..02757f7d4557 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -41,13 +41,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pocl";
-  version = "7.0-unstable-2025-09-30";
+  version = "7.1";
 
   src = fetchFromGitHub {
     owner = "pocl";
     repo = "pocl";
-    rev = "f24d07da32bdd639538d3016cad2ab920cd16ce3";
-    hash = "sha256-D7sMZ2B7Ex840ZhM07nrdnlek0HhI5GkvUNA4k5hsPk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bS6vTIjLO7YLs7qYLKW0cYYbEJ/hRS/+IjjAKbkj8ac=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
