From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenspect: 1.0.6 -> 1.0.7
Date: Mon, 26 Oct 2026 23:35:02 +0000
Message-ID: <579435.patch.85dcf2f9304f@nixpkgs.nixlore.dev>
In-Reply-To: <579435@nixpkgs.nixlore.dev>
References: <579435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579435/commits/85dcf2f9304f44e60afd7901de75da4223666815
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenspect/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lenspect/package.nix b/pkgs/by-name/le/lenspect/package.nix
index 6bb4e8a3c5a5..63d1a4c63dd7 100644
--- a/pkgs/by-name/le/lenspect/package.nix
+++ b/pkgs/by-name/le/lenspect/package.nix
@@ -18,14 +18,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "lenspect";
-  version = "1.0.6";
+  version = "1.0.7";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "vmkspv";
     repo = "lenspect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Crfkha2/aKXjhIP0DqDESbS2iM2QPWR6cDweYzRrUDE=";
+    hash = "sha256-Bc5KrHr1MWe5b/hrWDZWA9SJJgmhPAXfRvK8HfL/Bas=";
   };
 
   nativeBuildInputs = [
