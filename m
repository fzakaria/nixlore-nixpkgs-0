From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intersphinx-registry: 0.2705.27 -> 0.2611.10
Date: Fri, 11 Sep 2026 22:59:39 +0000
Message-ID: <562417.patch.29229950dfb8@nixpkgs.nixlore.dev>
In-Reply-To: <562417@nixpkgs.nixlore.dev>
References: <562417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562417/commits/29229950dfb8830d7e2a23296c9fbcdeec782719
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/intersphinx-registry/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/intersphinx-registry/default.nix b/pkgs/development/python-modules/intersphinx-registry/default.nix
index 88d64ae1161d..315448861334 100644
--- a/pkgs/development/python-modules/intersphinx-registry/default.nix
+++ b/pkgs/development/python-modules/intersphinx-registry/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "intersphinx-registry";
-  version = "0.2705.27";
+  version = "0.2611.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Quansight-labs";
     repo = "intersphinx_registry";
     tag = finalAttrs.version;
-    hash = "sha256-yFpk3NZO2iCjuJ43WvssbDYxNJ6G6KfY5pcTCilsGQs=";
+    hash = "sha256-wnhIBuTHWOAkw5pFEe83kpTo4Qc6mynnihOyYhcicvY=";
   };
 
   nativeBuildInputs = [
