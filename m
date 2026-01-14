From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] mutmut: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:38 +0000
Message-ID: <479981.patch.ce00a7aab35f@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/ce00a7aab35f50a25305f3c9eafcd9f5ac91f86e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mutmut/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
index 9fcec251b046..3604b653a107 100644
--- a/pkgs/by-name/mu/mutmut/package.nix
+++ b/pkgs/by-name/mu/mutmut/package.nix
@@ -20,8 +20,6 @@ python3Packages.buildPythonApplication rec {
     substituteInPlace requirements.txt --replace-fail 'junit-xml==1.8' 'junit-xml==1.9'
   '';
 
-  disabled = python3Packages.pythonOlder "3.7";
-
   doCheck = false;
 
   build-system = with python3Packages; [ setuptools ];
