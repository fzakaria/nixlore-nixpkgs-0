From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plastexshowmore: 0.1.0 -> 0.0.2
Date: Tue, 03 Mar 2026 05:17:40 +0000
Message-ID: <496096.patch.155747e9169b@nixpkgs.nixlore.dev>
In-Reply-To: <496096@nixpkgs.nixlore.dev>
References: <496096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496096/commits/155747e9169bf9fa3cb6f5fc5d4de6d78764c497
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plastexshowmore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plastexshowmore/default.nix b/pkgs/development/python-modules/plastexshowmore/default.nix
index 7414c8c1f865..454d9fac7ce5 100644
--- a/pkgs/development/python-modules/plastexshowmore/default.nix
+++ b/pkgs/development/python-modules/plastexshowmore/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plastexshowmore";
-  version = "0.1.0";
+  version = "0.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "plastexshowmore";
     owner = "PatrickMassot";
     tag = finalAttrs.version;
-    hash = "sha256-fKjGt3bMAGUjUAea3IDo9wmcE/IJDB9vLEvFbqgWvDM=";
+    hash = "sha256-b45VHHEwFA41FaInDteix56O7KYDzyKiRRSl7heHqEA=";
   };
 
   build-system = [ setuptools ];
