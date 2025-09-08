From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvas-smb: 22.5.6 -> 22.5.10
Date: Mon, 08 Sep 2025 17:34:49 +0000
Message-ID: <441260.patch.1c4e5f50f076@nixpkgs.nixlore.dev>
In-Reply-To: <441260@nixpkgs.nixlore.dev>
References: <441260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441260/commits/1c4e5f50f076b1de002ad3f85330b82ebeea54ad
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvas-smb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvas-smb/package.nix b/pkgs/by-name/op/openvas-smb/package.nix
index fd6e14ea407f..9b1d2ec9aca2 100644
--- a/pkgs/by-name/op/openvas-smb/package.nix
+++ b/pkgs/by-name/op/openvas-smb/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "openvas-smb";
-  version = "22.5.6";
+  version = "22.5.10";
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "openvas-smb";
     tag = "v${version}";
-    hash = "sha256-wnlBOHYOTWNbwzoHCpsXbuhp0uH3wBH6+Oo4Y+zSsfg=";
+    hash = "sha256-H0nG+0DPBQmXVQDVLTEhxhoFeU9ryU5N6qz64+PxV+g=";
   };
 
   nativeBuildInputs = [
