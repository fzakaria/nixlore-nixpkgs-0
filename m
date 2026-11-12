From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libvirt-python: 12.8.0 -> 12.10.0
Date: Thu, 12 Nov 2026 03:41:04 +0000
Message-ID: <587007.patch.9718dbb69876@nixpkgs.nixlore.dev>
In-Reply-To: <587007@nixpkgs.nixlore.dev>
References: <587007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587007/commits/9718dbb69876e909fc04d30eef6ac86316e73174
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libvirt-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libvirt-python/default.nix b/pkgs/development/python-modules/libvirt-python/default.nix
index a2e5d5ba417d..edf57d59a260 100644
--- a/pkgs/development/python-modules/libvirt-python/default.nix
+++ b/pkgs/development/python-modules/libvirt-python/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "libvirt-python";
-  version = "12.8.0";
+  version = "12.10.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "libvirt";
     repo = "libvirt-python";
     tag = "v${version}";
-    hash = "sha256-x6ThBAgTOa73kRcsomztqcTNQRpDRNfSYXKNH+SxSXU=";
+    hash = "sha256-UYRSDdiHIl03YVFiPwEHBhMgSxG+EduTcV0NWazzCm8=";
   };
 
   postPatch = ''
