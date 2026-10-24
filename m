From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.line-profiler: add maintainers
Date: Sat, 24 Oct 2026 08:10:30 +0000
Message-ID: <578202.patch.a7ce2254a6c2@nixpkgs.nixlore.dev>
In-Reply-To: <578202@nixpkgs.nixlore.dev>
References: <578202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578202/commits/a7ce2254a6c2956bda7526243379e42b7ab3b40b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/line-profiler/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/line-profiler/default.nix b/pkgs/development/python-modules/line-profiler/default.nix
index 7ca47ca59739..440f9ed98e1c 100644
--- a/pkgs/development/python-modules/line-profiler/default.nix
+++ b/pkgs/development/python-modules/line-profiler/default.nix
@@ -64,9 +64,10 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Line-by-line profiler";
-    mainProgram = "kernprof";
     homepage = "https://github.com/pyutils/line_profiler";
     changelog = "https://github.com/pyutils/line_profiler/blob/v${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
+    mainProgram = "kernprof";
   };
 })
