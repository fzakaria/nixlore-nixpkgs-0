From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cytoolz: 1.1.0 -> 1.2.0
Date: Sat, 10 Oct 2026 10:03:49 +0000
Message-ID: <572436.patch.8a91c92e0ca3@nixpkgs.nixlore.dev>
In-Reply-To: <572436@nixpkgs.nixlore.dev>
References: <572436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572436/commits/8a91c92e0ca3e017a4272f79a3359cc0d0d807aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cytoolz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cytoolz/default.nix b/pkgs/development/python-modules/cytoolz/default.nix
index 8f6f04b9db22..4a27ccdfa31a 100644
--- a/pkgs/development/python-modules/cytoolz/default.nix
+++ b/pkgs/development/python-modules/cytoolz/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cytoolz";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytoolz";
     repo = "cytoolz";
     tag = finalAttrs.version;
-    hash = "sha256-beOEhm7+Nq7oA7iDcdORz03D1InHmypqsYUDUXEUPC0=";
+    hash = "sha256-dIrhekZTxfdaxwcQYc00gIt45GAzH/qiHpVXHc9x3Pw=";
   };
 
   postPatch = ''
