From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eddy: 3.7.1 -> 3.9
Date: Fri, 23 Jan 2026 21:39:13 +0000
Message-ID: <483192.patch.abe7708cc157@nixpkgs.nixlore.dev>
In-Reply-To: <483192@nixpkgs.nixlore.dev>
References: <483192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483192/commits/abe7708cc15731da7f32b99b7130119729257d3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eddy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/eddy/package.nix b/pkgs/by-name/ed/eddy/package.nix
index 382fb04bb4bc..563126b6de20 100644
--- a/pkgs/by-name/ed/eddy/package.nix
+++ b/pkgs/by-name/ed/eddy/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "eddy";
-  version = "3.7.1";
+  version = "3.9";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "obdasystems";
     repo = "eddy";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-K8yd7A4D1LAgwuaJvxdF0oqACuMxX/CZ6yKbR7D+uEQ=";
+    sha256 = "sha256-In99djOboH6rVXXE+pwYFyBTD7AaFJ9fE3fhIGsNr4Y=";
   };
 
   propagatedBuildInputs = [
