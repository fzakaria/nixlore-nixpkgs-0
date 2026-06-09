From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ihm: 2.10 -> 2.13
Date: Tue, 09 Jun 2026 04:28:45 +0000
Message-ID: <529766.patch.9d30dbba4783@nixpkgs.nixlore.dev>
In-Reply-To: <529766@nixpkgs.nixlore.dev>
References: <529766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529766/commits/9d30dbba47836957fc664d81df7af18c1fe7dba2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ihm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ihm/default.nix b/pkgs/development/python-modules/ihm/default.nix
index c6cabaca5718..24deba24647c 100644
--- a/pkgs/development/python-modules/ihm/default.nix
+++ b/pkgs/development/python-modules/ihm/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ihm";
-  version = "2.10";
+  version = "2.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ihmwg";
     repo = "python-ihm";
     tag = finalAttrs.version;
-    hash = "sha256-X7hWuSltv6XZ7ugRcJQRYR0MNoqqVbl+i7tF9JafwFg=";
+    hash = "sha256-nWlD+aZBj+NtX1oZ8TPLhaIS93PqSPdtt2oXWTnXTX8=";
   };
 
   nativeBuildInputs = [ swig ];
