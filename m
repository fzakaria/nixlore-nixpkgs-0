From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/65] python3Packages.gptcache: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:41 +0000
Message-ID: <481065.patch.216e84884fdc@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/216e84884fdcc5bf30d8eb3d12c1c1b96fb71dbd
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gptcache/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/gptcache/default.nix b/pkgs/development/python-modules/gptcache/default.nix
index 7b79d8d9d261..2815ecef5615 100644
--- a/pkgs/development/python-modules/gptcache/default.nix
+++ b/pkgs/development/python-modules/gptcache/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   cachetools,
   numpy,
-  pythonOlder,
   redis,
   redis-om,
   requests,
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "0.1.44";
   format = "setuptools";
 
-  disabled = pythonOlder "3.8.1";
-
   src = fetchFromGitHub {
     owner = "zilliztech";
     repo = "GPTCache";
