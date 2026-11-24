From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.thriftpy2: 0.7.1 -> 0.8.0b1
Date: Tue, 24 Nov 2026 08:09:10 +0000
Message-ID: <592471.patch.4f565ec503e4@nixpkgs.nixlore.dev>
In-Reply-To: <592471@nixpkgs.nixlore.dev>
References: <592471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592471/commits/4f565ec503e43ea75fe2413be27ef96cc7e96ddc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/thriftpy2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/thriftpy2/default.nix b/pkgs/development/python-modules/thriftpy2/default.nix
index 614851572dee..936e62f2ef38 100644
--- a/pkgs/development/python-modules/thriftpy2/default.nix
+++ b/pkgs/development/python-modules/thriftpy2/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "thriftpy2";
-  version = "0.7.1";
+  version = "0.8.0b1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Thriftpy";
     repo = "thriftpy2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mpCPE1bDE4bpJMwC71QW/4aJs/82/Oj+jYloXOmZyGA=";
+    hash = "sha256-tOW6YXNuwBom7Xn5aP3F1o3aWV1vLJBI6llJlAhRQEs=";
   };
 
   build-system = [ setuptools ];
