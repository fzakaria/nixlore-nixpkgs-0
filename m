From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doujinshi-dl: 2.1.0 -> 2.2.0
Date: Mon, 07 Dec 2026 05:24:26 +0000
Message-ID: <598611.patch.7493f65019ef@nixpkgs.nixlore.dev>
In-Reply-To: <598611@nixpkgs.nixlore.dev>
References: <598611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598611/commits/7493f65019ef631d32c1aa93c251dc353ce6c810
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doujinshi-dl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doujinshi-dl/package.nix b/pkgs/by-name/do/doujinshi-dl/package.nix
index 4cca2777eace..f36beaf7487a 100644
--- a/pkgs/by-name/do/doujinshi-dl/package.nix
+++ b/pkgs/by-name/do/doujinshi-dl/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "doujinshi-dl";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RicterZ";
     repo = "doujinshi-dl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h/7uJThrGA4MEksHVHqAoToYgaYrFOLJd30mXP83Sfg=";
+    hash = "sha256-KB9Kt2zdD5nLo2RHIBKIWpHqxzgCIYJ1AXVvkM4XAfY=";
   };
 
   build-system = with python3Packages; [ poetry-core ];
