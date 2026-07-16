From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomelcloudhome: 0.1.9 -> 0.2.1
Date: Thu, 16 Jul 2026 02:25:03 +0000
Message-ID: <542439.patch.929e1a048e6c@nixpkgs.nixlore.dev>
In-Reply-To: <542439@nixpkgs.nixlore.dev>
References: <542439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542439/commits/929e1a048e6cf646a955b43e321fa52ab470a0a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomelcloudhome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomelcloudhome/default.nix b/pkgs/development/python-modules/aiomelcloudhome/default.nix
index 25675dc9696f..05e689c78721 100644
--- a/pkgs/development/python-modules/aiomelcloudhome/default.nix
+++ b/pkgs/development/python-modules/aiomelcloudhome/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiomelcloudhome";
-  version = "0.1.9";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "aiomelcloudhome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aYaV7+Lj7LShO0HqoUjSFAMTOHY5piMdSACOVizGgco=";
+    hash = "sha256-OmeKkxx9/+3QYWMlv5fLplSVEOW3fPYurgBoqle8OFI=";
   };
 
   build-system = [ hatchling ];
