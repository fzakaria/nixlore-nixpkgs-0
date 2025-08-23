From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isso: 0.13.0 -> 0.13.1.dev0
Date: Sat, 23 Aug 2025 01:19:29 +0000
Message-ID: <436037.patch.7dfbc56288a6@nixpkgs.nixlore.dev>
In-Reply-To: <436037@nixpkgs.nixlore.dev>
References: <436037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436037/commits/7dfbc56288a646be325df44136607ad1ed6c4502
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/isso/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
index 95ee0c9f3ad1..fd8d8665ac8b 100644
--- a/pkgs/servers/isso/default.nix
+++ b/pkgs/servers/isso/default.nix
@@ -13,19 +13,19 @@ with python3Packages;
 
 buildPythonApplication rec {
   pname = "isso";
-  version = "0.13.0";
+  version = "0.13.1.dev0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "posativ";
     repo = pname;
     tag = version;
-    sha256 = "sha256-kZNf7Rlb1DZtQe4dK1B283OkzQQcCX+pbvZzfL65gsA=";
+    sha256 = "sha256-8G10UiD5eAuuRce8wpdCpp+1xRd66dk+uWIFlcHddEI=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit src;
-    hash = "sha256-RBpuhFI0hdi8bB48Pks9Ac/UdcQ/DJw+WFnNj5f7IYE=";
+    hash = "sha256-rhPOUvWRZBc4r/pzy2D2KL4UuRBdbJTjGLHJrQfkZKs=";
   };
 
   outputs = [
