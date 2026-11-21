From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch-pfn-extras: 0.9.0 -> 0.9.0.post1
Date: Sat, 21 Nov 2026 20:37:31 +0000
Message-ID: <591457.patch.c14b61e447aa@nixpkgs.nixlore.dev>
In-Reply-To: <591457@nixpkgs.nixlore.dev>
References: <591457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591457/commits/c14b61e447aa65b80c30334b8d543ea8d4afe1a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pytorch-pfn-extras/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
index 84dd0b13b373..d99122a77387 100644
--- a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
+++ b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytorch-pfn-extras";
-  version = "0.9.0";
+  version = "0.9.0.post1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pfnet";
     repo = "pytorch-pfn-extras";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4XS2Poa8lUQM0p3vks77e/HSlhaxbZOsORUyk4Iqvyw=";
+    hash = "sha256-zPhkZfSMqAl+xEzUta2KK0r+5qAHnvBxHEVFJG3AAKY=";
   };
 
   build-system = [ setuptools ];
