From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuclei-templates: 10.5.3 -> 10.5.4
Date: Mon, 07 Dec 2026 09:36:47 +0000
Message-ID: <598677.patch.3ad0a5d5876a@nixpkgs.nixlore.dev>
In-Reply-To: <598677@nixpkgs.nixlore.dev>
References: <598677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598677/commits/3ad0a5d5876a3b26b60846b9c183078748764861
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuclei-templates/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nuclei-templates/package.nix b/pkgs/by-name/nu/nuclei-templates/package.nix
index 67c8c81aebad..717640f2310c 100644
--- a/pkgs/by-name/nu/nuclei-templates/package.nix
+++ b/pkgs/by-name/nu/nuclei-templates/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nuclei-templates";
-  version = "10.5.3";
+  version = "10.5.4";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "nuclei-templates";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mTSeSVnni+CkQ64cAzHKGQMV3KhLbKP0XXNdmkyRVTU=";
+    hash = "sha256-S4+nlF+ktvajUigNff7nfzovemjowrvCbCJpt1pIQX4=";
   };
 
   installPhase = ''
