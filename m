From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol4: fix build
Date: Sat, 16 May 2026 14:32:04 +0000
Message-ID: <520949.patch.ee9ff5eb0f51@nixpkgs.nixlore.dev>
In-Reply-To: <520949@nixpkgs.nixlore.dev>
References: <520949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520949/commits/ee9ff5eb0f51d7b56dd706c55f0ff5560759b355
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol4/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exegol4/package.nix b/pkgs/by-name/ex/exegol4/package.nix
index be9950a4a0e4..532cd5a4e94f 100644
--- a/pkgs/by-name/ex/exegol4/package.nix
+++ b/pkgs/by-name/ex/exegol4/package.nix
@@ -17,8 +17,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   build-system = with python3Packages; [ pdm-backend ];
 
   pythonRelaxDeps = [
-    "rich"
     "argcomplete"
+    "requests"
+    "rich"
   ];
 
   dependencies =
