From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensc: 0.26.1 -> test
Date: Tue, 27 Jan 2026 10:29:52 +0000
Message-ID: <484332.patch.ce2843b89724@nixpkgs.nixlore.dev>
In-Reply-To: <484332@nixpkgs.nixlore.dev>
References: <484332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484332/commits/ce2843b89724b3f31b53fa58a525778817cad749
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opensc/package.nix b/pkgs/by-name/op/opensc/package.nix
index 1fe90a5082a3..3d969ab138f4 100644
--- a/pkgs/by-name/op/opensc/package.nix
+++ b/pkgs/by-name/op/opensc/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "opensc";
-  version = "0.26.1";
+  version = "test";
 
   src = fetchFromGitHub {
     owner = "OpenSC";
     repo = "OpenSC";
     tag = version;
-    hash = "sha256-H5df+x15fz28IlL/G9zPBxbNBzc+BlDmmgNZVEYQgac=";
+    hash = "sha256-zKrxil/H70DssQgMHAk3hW+AsGRguUIkYl8wLaUC9+w=";
   };
 
   nativeBuildInputs = [
