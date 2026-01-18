From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/43] ki: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:45 +0000
Message-ID: <481332.patch.e4731135b53c@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/e4731135b53ce5c08decf60758e94a7f1dc900ff
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/ki/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ki/ki/package.nix b/pkgs/by-name/ki/ki/package.nix
index 4dac23993144..3806ca6a23f3 100644
--- a/pkgs/by-name/ki/ki/package.nix
+++ b/pkgs/by-name/ki/ki/package.nix
@@ -11,8 +11,6 @@ python3Packages.buildPythonApplication {
 
   pyproject = true;
 
-  disabled = python3Packages.pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "langfield";
     repo = "ki";
