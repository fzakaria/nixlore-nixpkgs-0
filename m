From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zinvolt: 1.0.1 -> 1.1.0
Date: Sun, 25 Oct 2026 03:20:13 +0000
Message-ID: <578614.patch.01fd5c469d03@nixpkgs.nixlore.dev>
In-Reply-To: <578614@nixpkgs.nixlore.dev>
References: <578614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578614/commits/01fd5c469d030bec2376eb44c22e59b461e69b00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zinvolt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zinvolt/default.nix b/pkgs/development/python-modules/zinvolt/default.nix
index e8f83954d639..0020a567b8a7 100644
--- a/pkgs/development/python-modules/zinvolt/default.nix
+++ b/pkgs/development/python-modules/zinvolt/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zinvolt";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-zinvolt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BFdvRQMVXeTkh0TidvwH8vu/rpdE+xWDsKSx6Pc+c+4=";
+    hash = "sha256-Zt4iWfd0UXSwzOit5IBMkwg15kk0WQn3hPkTrFooa8k=";
   };
 
   nativeBuildInputs = [
