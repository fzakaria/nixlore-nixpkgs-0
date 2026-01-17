From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/65] pdm: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:10 +0000
Message-ID: <481065.patch.dbbbe6bf5cd6@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/dbbbe6bf5cd6660c5833a23086b0dd8f5d5526f1
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdm/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index 6cfac71c071e..3700f96f4a3e 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -33,8 +33,6 @@ python.pkgs.buildPythonApplication rec {
   version = "2.26.2";
   pyproject = true;
 
-  disabled = python.pkgs.pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "pdm-project";
     repo = "pdm";
