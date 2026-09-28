From: "r-xyz" <100710244+r-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ideamaker: 5.2.2.8570 --> 5.5.0.8810
Date: Mon, 28 Sep 2026 21:29:59 +0000
Message-ID: <568031.patch.b9e01a4ee967@nixpkgs.nixlore.dev>
In-Reply-To: <568031@nixpkgs.nixlore.dev>
References: <568031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568031/commits/b9e01a4ee9671b9640f54a19fb6cbb719869ce87
X-GitHub-Login: r-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ideamaker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/id/ideamaker/package.nix b/pkgs/by-name/id/ideamaker/package.nix
index 3cf22b635dc9..e5dfe6ef5823 100644
--- a/pkgs/by-name/id/ideamaker/package.nix
+++ b/pkgs/by-name/id/ideamaker/package.nix
@@ -26,7 +26,7 @@
 }:
 let
   pname = "ideamaker";
-  version = "5.2.2.8570";
+  version = "5.5.0.8810";
   semver = lib.strings.concatStringsSep "." (lib.lists.init (builtins.splitVersion version));
   description = "Raise3D's 3D slicer software";
 in
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
   inherit pname version;
   src = fetchurl {
     url = "https://downcdn.raise3d.com/ideamaker/release/${semver}/ideaMaker_${version}-ubuntu_amd64.deb";
-    hash = "sha256-kXcgVuuPTMWoOCrEztiedJrZrTbFx1xHyzzh4y2b0UA=";
+    hash = "sha256-EXvRxU5AWbFSn4acw9n9Q003r/GB9q/iL5qD0wo+LDM=";
   };
 
   nativeBuildInputs = [
