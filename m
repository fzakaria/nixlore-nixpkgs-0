From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numdifftools: 0.11.1 -> 0.11.2
Date: Mon, 26 Oct 2026 10:20:18 +0000
Message-ID: <579165.patch.3d2d45a51f15@nixpkgs.nixlore.dev>
In-Reply-To: <579165@nixpkgs.nixlore.dev>
References: <579165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579165/commits/3d2d45a51f157ebda3bf186509f2912610dbc359
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numdifftools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numdifftools/default.nix b/pkgs/development/python-modules/numdifftools/default.nix
index 263249c8555b..01781852e7fe 100644
--- a/pkgs/development/python-modules/numdifftools/default.nix
+++ b/pkgs/development/python-modules/numdifftools/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "numdifftools";
-  version = "0.11.1";
+  version = "0.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pbrod";
     repo = "numdifftools";
     tag = "v${version}";
-    hash = "sha256-NgMqnIMRGdm33v+iH++tFL9a7MczyLGVBKiL6eAC5xw=";
+    hash = "sha256-WHJcNHRVvcKyVvlwBFH4cjvwnCyhpaty8UVZm48IC4s=";
   };
 
   build-system = [ pdm-backend ];
