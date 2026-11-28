From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.firecrawl-anydoc: 0.2.4 -> 0.2.5
Date: Sat, 28 Nov 2026 05:54:43 +0000
Message-ID: <594455.patch.d1af12019a6a@nixpkgs.nixlore.dev>
In-Reply-To: <594455@nixpkgs.nixlore.dev>
References: <594455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594455/commits/d1af12019a6a4a1d06dbc0b0888b930ab34f36c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/firecrawl-anydoc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/firecrawl-anydoc/default.nix b/pkgs/development/python-modules/firecrawl-anydoc/default.nix
index 165df6bfd403..72905091ff5b 100644
--- a/pkgs/development/python-modules/firecrawl-anydoc/default.nix
+++ b/pkgs/development/python-modules/firecrawl-anydoc/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "firecrawl-anydoc";
-  version = "0.2.4";
+  version = "0.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firecrawl";
     repo = "anydoc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rGv3Bh+zmF9xFUgf8RaSmfyB/gfuQ13iC389i6VZIlM=";
+    hash = "sha256-iez4SnQxpQlwOfznq3wPHSgmeLAIqWEiq4wd0DF6e20=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
       cargoRoot
       sourceRoot
       ;
-    hash = "sha256-yhW5HSzVrZCms4x36J2NGIn1e5YLIgjuNKXM9EJ9J8c=";
+    hash = "sha256-WwGQEQD1/DkV+vjXMT0Ai7EBZ1SUK+ipxgNoRRQeZpw=";
   };
 
   nativeCheckInputs = [
