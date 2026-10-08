From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libvirt-python: 12.7.0 -> 12.8.0
Date: Thu, 08 Oct 2026 02:12:00 +0000
Message-ID: <571587.patch.79e4539bd440@nixpkgs.nixlore.dev>
In-Reply-To: <571587@nixpkgs.nixlore.dev>
References: <571587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571587/commits/79e4539bd4400be3ec4d6de346a742d0954bfcfb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libvirt-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libvirt-python/default.nix b/pkgs/development/python-modules/libvirt-python/default.nix
index 835dc3a781bd..a2e5d5ba417d 100644
--- a/pkgs/development/python-modules/libvirt-python/default.nix
+++ b/pkgs/development/python-modules/libvirt-python/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "libvirt-python";
-  version = "12.7.0";
+  version = "12.8.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "libvirt";
     repo = "libvirt-python";
     tag = "v${version}";
-    hash = "sha256-i26Ve2MZITOlrlVcykyI74K7ACKJr0bXloG88x6yZgA=";
+    hash = "sha256-x6ThBAgTOa73kRcsomztqcTNQRpDRNfSYXKNH+SxSXU=";
   };
 
   postPatch = ''
