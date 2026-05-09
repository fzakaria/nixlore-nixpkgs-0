From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plastexshowmore: 0.0.2 -> 0.1.0
Date: Sat, 09 May 2026 15:10:02 +0000
Message-ID: <518416.patch.c1c73dc1f5e9@nixpkgs.nixlore.dev>
In-Reply-To: <518416@nixpkgs.nixlore.dev>
References: <518416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518416/commits/c1c73dc1f5e9c9187beb5aff57ede2861cc7c8a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plastexshowmore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plastexshowmore/default.nix b/pkgs/development/python-modules/plastexshowmore/default.nix
index 454d9fac7ce5..7414c8c1f865 100644
--- a/pkgs/development/python-modules/plastexshowmore/default.nix
+++ b/pkgs/development/python-modules/plastexshowmore/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plastexshowmore";
-  version = "0.0.2";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "plastexshowmore";
     owner = "PatrickMassot";
     tag = finalAttrs.version;
-    hash = "sha256-b45VHHEwFA41FaInDteix56O7KYDzyKiRRSl7heHqEA=";
+    hash = "sha256-fKjGt3bMAGUjUAea3IDo9wmcE/IJDB9vLEvFbqgWvDM=";
   };
 
   build-system = [ setuptools ];
