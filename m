From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.solaredge-web: 0.1.0 -> 0.2.0
Date: Fri, 06 Feb 2026 06:50:40 +0000
Message-ID: <487544.patch.90eb50051bbd@nixpkgs.nixlore.dev>
In-Reply-To: <487544@nixpkgs.nixlore.dev>
References: <487544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487544/commits/90eb50051bbd128cce3c77fc08dcf25c848db503
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/solaredge-web/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/solaredge-web/default.nix b/pkgs/development/python-modules/solaredge-web/default.nix
index 71f0e29d018f..9bddf00e7cdb 100644
--- a/pkgs/development/python-modules/solaredge-web/default.nix
+++ b/pkgs/development/python-modules/solaredge-web/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "solaredge-web";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Solarlibs";
     repo = "solaredge-web";
     tag = "v${version}";
-    hash = "sha256-kVjhXW+MPIh41IIaTHCKXz+SOfZ0w61fCBsutNszrAY=";
+    hash = "sha256-bONCD7dE8U0Y55UuQ0VYQE5r/q7ihtki33ZkPssiIJ4=";
   };
 
   build-system = [ setuptools ];
