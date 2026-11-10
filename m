From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datalad: 1.7.4 -> 1.8.0
Date: Tue, 10 Nov 2026 02:34:31 +0000
Message-ID: <585875.patch.c2baf69dfce6@nixpkgs.nixlore.dev>
In-Reply-To: <585875@nixpkgs.nixlore.dev>
References: <585875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585875/commits/c2baf69dfce66b39f66daac4884dd2b59ffa1f28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index 16bb04294aae..961f5322843c 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -48,14 +48,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datalad";
-  version = "1.7.4";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "datalad";
     repo = "datalad";
     tag = finalAttrs.version;
-    hash = "sha256-Z29wsWG9+1aNwEezlDBmkUWC5O44CQJOucJxLzIyGng=";
+    hash = "sha256-oQV+6bc8FVbd2HlOKErf4eoCnDZc8KFqWB3AqHdXkQU=";
   };
 
   # Hash variance between Darwin and Linux
