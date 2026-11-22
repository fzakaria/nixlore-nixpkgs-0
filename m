From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysmt: 0.9.6 -> 0.10.0
Date: Sun, 22 Nov 2026 22:33:20 +0000
Message-ID: <591888.patch.1aee4844ab2b@nixpkgs.nixlore.dev>
In-Reply-To: <591888@nixpkgs.nixlore.dev>
References: <591888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591888/commits/1aee4844ab2b64611620f92c9e545ffcf9a8e3ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmt/default.nix b/pkgs/development/python-modules/pysmt/default.nix
index d0badb696c75..9c8dc2ede326 100644
--- a/pkgs/development/python-modules/pysmt/default.nix
+++ b/pkgs/development/python-modules/pysmt/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pysmt";
-  version = "0.9.6";
+  version = "0.10.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "pysmt";
     repo = "pysmt";
     rev = "v${version}";
-    hash = "sha256-HmEdCJOF04h0z5UPpfYa07b78EEBj5KyVAk6aNRFPEo=";
+    hash = "sha256-MCw2a3KLROBwc0NHBz0Qf6YAsVfDt8pqyVL3G2ZkbZg=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
