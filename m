From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentelemetry-resourcedetector-gcp: build now uses hatchling
Date: Mon, 19 Oct 2026 17:02:29 +0000
Message-ID: <576047.patch.c87046b928c8@nixpkgs.nixlore.dev>
In-Reply-To: <576047@nixpkgs.nixlore.dev>
References: <576047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576047/commits/c87046b928c89eb76ca98d016d5f0b978cd00e1d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-resourcedetector-gcp/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix b/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
index 9f1425c52a24..e3218d69bdb5 100644
--- a/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  setuptools,
+  hatchling,
   opentelemetry-api,
   opentelemetry-sdk,
   requests,
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ELQYAqz4FYOKhcn+Ha4C9dJ+vBdSe3dEERHAEL6tlbw=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     opentelemetry-api
