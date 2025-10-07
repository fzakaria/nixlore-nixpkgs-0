From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typr: 1.0.1.21 -> 1.0.21
Date: Tue, 07 Oct 2025 01:56:02 +0000
Message-ID: <449320.patch.1b0ad83df9df@nixpkgs.nixlore.dev>
In-Reply-To: <449320@nixpkgs.nixlore.dev>
References: <449320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449320/commits/1b0ad83df9df4633fddaa28987968bf4861c9d9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/typr/package.nix b/pkgs/by-name/ty/typr/package.nix
index 5cefd1e1be40..b556b48520aa 100644
--- a/pkgs/by-name/ty/typr/package.nix
+++ b/pkgs/by-name/ty/typr/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "typr";
-  version = "1.0.1.21";
+  version = "1.0.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DriftingOtter";
     repo = "Typr";
     tag = version;
-    hash = "sha256-49e5tnX/vea3xLJP62Sj2gCdjbfsulIU48X/AR/3IBI=";
+    hash = "sha256-p9+Xk5iUr4QjSXtdgYboRqZjPOmpKje6z6DEdOLDu3U=";
   };
 
   build-system = with python3Packages; [ setuptools ];
