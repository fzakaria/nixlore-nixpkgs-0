From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.buildstream-plugins-community: 2.3.3 -> 2.4.0
Date: Sat, 10 Oct 2026 18:08:52 +0000
Message-ID: <572565.patch.06b5d9ad969e@nixpkgs.nixlore.dev>
In-Reply-To: <572565@nixpkgs.nixlore.dev>
References: <572565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572565/commits/06b5d9ad969e663e3ab5fc98b2f00f2dc6572829
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ade66d275655d428f08e81d7b91562c75d6a417a)
---
 .../python-modules/buildstream-plugins-community/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
index 9264e37259e4..f35dbe507b76 100644
--- a/pkgs/development/python-modules/buildstream-plugins-community/default.nix
+++ b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
@@ -15,14 +15,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "buildstream-plugins-community";
-  version = "2.3.3";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "buildstream";
     repo = "buildstream-plugins-community";
     tag = finalAttrs.version;
-    hash = "sha256-Fvm7TKwKmOAiVATJrvvd9I5mpPN+zkCxaMXnoksVrJE=";
+    hash = "sha256-bwcVwYgC2cRHjZwHEwFfz8VMxi9qJ0uPq7QWQcbMpv8=";
   };
 
   build-system = [
