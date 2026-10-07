From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.pythonkuma: 0.5.2 -> 0.5.3
Date: Wed, 07 Oct 2026 16:29:56 +0000
Message-ID: <571402.patch.528d3b165787@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/528d3b165787ba1ed178ff3374913158490d0b4b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tr4nt0r/pythonkuma/releases/tag/v0.5.3
---
 pkgs/development/python-modules/pythonkuma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pythonkuma/default.nix b/pkgs/development/python-modules/pythonkuma/default.nix
index 8019ecddc01b..24a38f022e8c 100644
--- a/pkgs/development/python-modules/pythonkuma/default.nix
+++ b/pkgs/development/python-modules/pythonkuma/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pythonkuma";
-  version = "0.5.2";
+  version = "0.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "pythonkuma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EEglMS8KwzlPrtcnJ3QpBYWfeur0QdEtJQuC+6WBHWg=";
+    hash = "sha256-1Uv4JNnIx/chqgGSWZGvza5C7h3s6UrHJtJUnOv0A7s=";
   };
 
   build-system = [
