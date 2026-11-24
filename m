From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hatch-gettext: 1.1.2 -> 1.1.3
Date: Tue, 24 Nov 2026 03:48:00 +0000
Message-ID: <592412.patch.623b768fa4a3@nixpkgs.nixlore.dev>
In-Reply-To: <592412@nixpkgs.nixlore.dev>
References: <592412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592412/commits/623b768fa4a31a61d189b280ba3f5d1bd27ada41
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9fd3e9e3811407f3941a796b55b8fea58afe82c8)
---
 pkgs/development/python-modules/hatch-gettext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-gettext/default.nix b/pkgs/development/python-modules/hatch-gettext/default.nix
index 87db6fb6f1cb..c6bcc637ed09 100644
--- a/pkgs/development/python-modules/hatch-gettext/default.nix
+++ b/pkgs/development/python-modules/hatch-gettext/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hatch-gettext";
-  version = "1.1.2";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "damonlynch";
     repo = "hatch-gettext";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EPyG9RYVdxEvgfHLb18zNCe5Wk6he+QAzxVCsNWu56k=";
+    hash = "sha256-IhUvKhIKZQu0n44SIs5RSoZznvFrJJXL7dpxMNINZsA=";
   };
 
   build-system = [
