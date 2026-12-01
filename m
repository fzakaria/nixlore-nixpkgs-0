From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-dash: 4.26.3 -> 4.27.0
Date: Tue, 01 Dec 2026 01:29:11 +0000
Message-ID: <595898.patch.a80f806d5b69@nixpkgs.nixlore.dev>
In-Reply-To: <595898@nixpkgs.nixlore.dev>
References: <595898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595898/commits/a80f806d5b69cbe7521febb1d2935eae473ddc38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-dash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh-dash/package.nix b/pkgs/by-name/gh/gh-dash/package.nix
index 55fa615e11de..e3fa5af252fa 100644
--- a/pkgs/by-name/gh/gh-dash/package.nix
+++ b/pkgs/by-name/gh/gh-dash/package.nix
@@ -8,13 +8,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gh-dash";
-  version = "4.26.3";
+  version = "4.27.0";
 
   src = fetchFromGitHub {
     owner = "dlvhdr";
     repo = "gh-dash";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-OxU3gJyRD37nHzk2UyB3eQwulKmftcE8ZPsUZbJXHe0=";
+    hash = "sha256-1P0QuGBrOqdgFDZYrcEH4vxOB5lPt5aWP7pXUaJbsgk=";
   };
 
   vendorHash = "sha256-edFzZpM1DIwFnMLQlOuh5c8CFzYm3X2YheGFDgOLZ0I=";
