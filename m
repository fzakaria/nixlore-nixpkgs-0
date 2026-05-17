From: "Leonardo Pepe" <446756+leopepe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/un/uncharles/package.nix
Date: Sun, 17 May 2026 17:39:40 +0000
Message-ID: <521315.patch.a0d2b652520a@nixpkgs.nixlore.dev>
In-Reply-To: <521315@nixpkgs.nixlore.dev>
References: <521315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521315/commits/a0d2b652520af05e9366ba1b3a492e707110d82a
X-GitHub-Login: leopepe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 pkgs/by-name/un/uncharles/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/uncharles/package.nix b/pkgs/by-name/un/uncharles/package.nix
index c0f2314e90d1..e9fe6415b3ea 100644
--- a/pkgs/by-name/un/uncharles/package.nix
+++ b/pkgs/by-name/un/uncharles/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "leopepe";
     repo = "automata-atelier";
-    rev = "uncharles-v${version}";
+    tag = "uncharles-v${version}";
     hash = "sha256-P3h/OtGga8lkSQs/OFky8Ik5S+EFEeNEmvjVaZiMArs=";
   };
 
