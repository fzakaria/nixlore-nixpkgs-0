From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mplus-outline-fonts.githubRelease: fix version
Date: Sun, 27 Sep 2026 00:02:41 +0000
Message-ID: <567285.patch.0cad1fbe794c@nixpkgs.nixlore.dev>
In-Reply-To: <567285@nixpkgs.nixlore.dev>
References: <567285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567285/commits/0cad1fbe794ccdcfc8c28cdceb975b24b22012cd
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/mplus-outline-fonts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/mplus-outline-fonts/default.nix b/pkgs/data/fonts/mplus-outline-fonts/default.nix
index bf56b2bdf339..26ab9133a9a6 100644
--- a/pkgs/data/fonts/mplus-outline-fonts/default.nix
+++ b/pkgs/data/fonts/mplus-outline-fonts/default.nix
@@ -32,7 +32,7 @@ in
 
   githubRelease = stdenvNoCC.mkDerivation {
     pname = "${pname}-github";
-    version = "unstable-2022-05-19";
+    version = "0-unstable-2022-03-19";
 
     src = fetchFromGitHub {
       owner = "coz-m";
