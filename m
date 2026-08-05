From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] structuresynth: rev -> tag
Date: Wed, 05 Aug 2026 15:03:05 +0000
Message-ID: <549559.patch.1913cad37cd7@nixpkgs.nixlore.dev>
In-Reply-To: <549559@nixpkgs.nixlore.dev>
References: <549559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549559/commits/1913cad37cd770d79d44fc86d862798ab7439ae0
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/structuresynth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/structuresynth/package.nix b/pkgs/by-name/st/structuresynth/package.nix
index 226fd556b304..5917c568fa04 100644
--- a/pkgs/by-name/st/structuresynth/package.nix
+++ b/pkgs/by-name/st/structuresynth/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "alemuntoni";
     repo = "structuresynth";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-uFz4WPwA586B/5p+DUJ/W8KzbHLBhLIwP6mySZJ1vPY=";
   };
 
