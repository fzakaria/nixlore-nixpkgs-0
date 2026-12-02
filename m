From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.home-connect-async: 0.8.8 -> 0.9.0
Date: Wed, 02 Dec 2026 13:07:34 +0000
Message-ID: <596597.patch.321579f869f4@nixpkgs.nixlore.dev>
In-Reply-To: <596597@nixpkgs.nixlore.dev>
References: <596597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596597/commits/321579f869f4bfcafea3f530eaeee2f4a935b83b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/home-connect-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/home-connect-async/default.nix b/pkgs/development/python-modules/home-connect-async/default.nix
index aef818290378..a552332a96b2 100644
--- a/pkgs/development/python-modules/home-connect-async/default.nix
+++ b/pkgs/development/python-modules/home-connect-async/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "home-connect-async";
-  version = "0.8.8";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ekutner";
     repo = "home-connect-async";
     tag = finalAttrs.version;
-    hash = "sha256-/Ote8EJ3/reixdpUnMj4cVIJ0wEwGxfkX27X7s+hOoA=";
+    hash = "sha256-aEDP+aG8yTl6KaY+/FsUyArgPmgu9Pt77hD1BeD1nRI=";
   };
 
   build-system = [
