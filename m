From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipykernel: 7.3.0 -> 7.4.0
Date: Wed, 07 Oct 2026 20:02:18 +0000
Message-ID: <571480.patch.c368c2f4089f@nixpkgs.nixlore.dev>
In-Reply-To: <571480@nixpkgs.nixlore.dev>
References: <571480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571480/commits/c368c2f4089fdcc9ffed9a689f30c8b3eccaebd2
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipykernel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipykernel/default.nix b/pkgs/development/python-modules/ipykernel/default.nix
index 95965db6e548..cfb5cb79a49b 100644
--- a/pkgs/development/python-modules/ipykernel/default.nix
+++ b/pkgs/development/python-modules/ipykernel/default.nix
@@ -24,13 +24,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ipykernel";
-  version = "7.3.0";
+  version = "7.4.0";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-msqq+X0WNVFm5Aha/p0iW/vfK371IPnfO+jyskgnXgk=";
+    hash = "sha256-QzARTSK5szV1ssfGh1P8j6q7vPvGCwzf+fFN1M5jdC8=";
   };
 
   # debugpy is optional, see https://github.com/ipython/ipykernel/pull/767
