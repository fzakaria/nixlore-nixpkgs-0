From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] norminette: 3.3.58 -> 3.3.59
Date: Sat, 19 Jul 2025 21:23:50 +0000
Message-ID: <426764.patch.b4912b7b8239@nixpkgs.nixlore.dev>
In-Reply-To: <426764@nixpkgs.nixlore.dev>
References: <426764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426764/commits/b4912b7b82394ffb10652de2cab90ac714de78d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/norminette/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/norminette/package.nix b/pkgs/by-name/no/norminette/package.nix
index a7a639f0eacf..72f5d783c936 100644
--- a/pkgs/by-name/no/norminette/package.nix
+++ b/pkgs/by-name/no/norminette/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "norminette";
-  version = "3.3.58";
+  version = "3.3.59";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "42School";
     repo = "norminette";
     tag = version;
-    hash = "sha256-6hBBbfW2PQFb8rcDihvtWK0df7WcvOk0il1E82GOxaU=";
+    hash = "sha256-XPaMQCziL9/h+AHx6I6MIRAlzscWvOTkxUP9dMI4y0o=";
   };
 
   build-system = with python3Packages; [
