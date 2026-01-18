From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/43] normcap: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:46 +0000
Message-ID: <481332.patch.fe6f6ffc1a43@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/fe6f6ffc1a430f6c31bad481434690f59bc2f293
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/normcap/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
index 52f2fead7924..6ecd51425d85 100644
--- a/pkgs/by-name/no/normcap/package.nix
+++ b/pkgs/by-name/no/normcap/package.nix
@@ -32,8 +32,6 @@ ps.buildPythonApplication rec {
   version = "0.6.0";
   pyproject = true;
 
-  disabled = ps.pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "dynobo";
     repo = "normcap";
