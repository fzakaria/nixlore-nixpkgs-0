From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zigpy-deconz: 0.25.2 -> 0.25.4
Date: Thu, 23 Oct 2025 20:07:01 +0000
Message-ID: <455014.patch.2a0984e17b36@nixpkgs.nixlore.dev>
In-Reply-To: <455014@nixpkgs.nixlore.dev>
References: <455014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455014/commits/2a0984e17b3643163053c85c41bde6a0b1706084
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy-deconz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy-deconz/default.nix b/pkgs/development/python-modules/zigpy-deconz/default.nix
index e340705e0280..fc989e774cc0 100644
--- a/pkgs/development/python-modules/zigpy-deconz/default.nix
+++ b/pkgs/development/python-modules/zigpy-deconz/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "zigpy-deconz";
-  version = "0.25.2";
+  version = "0.25.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy-deconz";
     tag = version;
-    hash = "sha256-9wsdL2mtT6Q6+4Z6f+Aoae7d0x7EDqkZ5n2O3Ml4PbA=";
+    hash = "sha256-fzjfU8igoXssfJnN2wsl4Wa+vmI1TRQSITk8cAuhuCQ=";
   };
 
   postPatch = ''
