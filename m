From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/43] octodns: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:47 +0000
Message-ID: <481332.patch.2f2573aa1712@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/2f2573aa1712410de57a0b488cfe28c8b3e8e738
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/package.nix b/pkgs/by-name/oc/octodns/package.nix
index f52003327919..8f3e57e49d76 100644
--- a/pkgs/by-name/oc/octodns/package.nix
+++ b/pkgs/by-name/oc/octodns/package.nix
@@ -22,8 +22,6 @@ python3Packages.buildPythonApplication rec {
   version = "1.15.0";
   pyproject = true;
 
-  disabled = python.pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns";
