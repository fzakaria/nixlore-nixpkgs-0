From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crispy-doom: 7.1 -> 7.2
Date: Mon, 12 Oct 2026 12:47:58 +0000
Message-ID: <573183.patch.40e5b1759004@nixpkgs.nixlore.dev>
In-Reply-To: <573183@nixpkgs.nixlore.dev>
References: <573183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573183/commits/40e5b1759004de9a0873c8eb35e7fc6dca8f5049
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crispy-doom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crispy-doom/package.nix b/pkgs/by-name/cr/crispy-doom/package.nix
index 31a013f1ec56..f7804982f5ff 100644
--- a/pkgs/by-name/cr/crispy-doom/package.nix
+++ b/pkgs/by-name/cr/crispy-doom/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "crispy-doom";
-  version = "7.1";
+  version = "7.2";
 
   src = fetchFromGitHub {
     owner = "fabiangreffrath";
     repo = "crispy-doom";
     tag = "crispy-doom-${finalAttrs.version}";
-    hash = "sha256-LJLqlPSOarmm5oqSLMilxNMJl4+uKukDl/b58NpZ8VI=";
+    hash = "sha256-OzhhiuU6IH2SqMFG8y2UeOeOvzTB4F3Uu2Vp+96VgFk=";
   };
 
   postPatch = ''
