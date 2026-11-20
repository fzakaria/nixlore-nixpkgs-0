From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oci: 2.190.0 -> 2.192.0
Date: Fri, 20 Nov 2026 21:24:07 +0000
Message-ID: <591010.patch.55c38bdc0f9d@nixpkgs.nixlore.dev>
In-Reply-To: <591010@nixpkgs.nixlore.dev>
References: <591010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591010/commits/55c38bdc0f9dce1fb18a12aea0df0f1e3caa558f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oci/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index 8eb3cb50e8c4..6a247afc9d2b 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "oci";
-  version = "2.190.0";
+  version = "2.192.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-python-sdk";
     tag = "v${version}";
-    hash = "sha256-FaKjwSV+d1+Syv8OwbDTRUJK8JYf7MJZGcZVv5STtvE=";
+    hash = "sha256-fHs86ecOIvAwHldU8JjTICgzVFv2eIbv4lgLY4R2miU=";
   };
 
   pythonRelaxDeps = [
