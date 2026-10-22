From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyelectra: 1.2.8 -> 1.2.9
Date: Thu, 22 Oct 2026 19:59:26 +0000
Message-ID: <577516.patch.32a1e30547e0@nixpkgs.nixlore.dev>
In-Reply-To: <577516@nixpkgs.nixlore.dev>
References: <577516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577516/commits/32a1e30547e0ed7435887d8b3ebefbb74d411940
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyelectra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyelectra/default.nix b/pkgs/development/python-modules/pyelectra/default.nix
index 0c2b95decac4..55967627338e 100644
--- a/pkgs/development/python-modules/pyelectra/default.nix
+++ b/pkgs/development/python-modules/pyelectra/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyelectra";
-  version = "1.2.8";
+  version = "1.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jafar-atili";
     repo = "pyelectra";
     tag = version;
-    hash = "sha256-tSrm4KFzMuYf2VHLsDj5YMF6/aulaujxmnnIludKf08=";
+    hash = "sha256-6Vv1Pd228qsutqY1ncrrwICEZTOe+75mDOAnLC9o65g=";
   };
 
   build-system = [ setuptools ];
