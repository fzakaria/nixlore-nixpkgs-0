From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mkdocs-callouts: 1.16.1 -> 1.17.1
Date: Mon, 31 Aug 2026 12:04:22 +0000
Message-ID: <558365.patch.6aff6f32091d@nixpkgs.nixlore.dev>
In-Reply-To: <558365@nixpkgs.nixlore.dev>
References: <558365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558365/commits/6aff6f32091dbf64344483f5f65d16729570f545
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-callouts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-callouts/default.nix b/pkgs/development/python-modules/mkdocs-callouts/default.nix
index 62353286c221..826e44132f7c 100644
--- a/pkgs/development/python-modules/mkdocs-callouts/default.nix
+++ b/pkgs/development/python-modules/mkdocs-callouts/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mkdocs-callouts";
-  version = "1.16.1";
+  version = "1.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sondregronas";
     repo = "mkdocs-callouts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I7KHZgUV67Ff9Nt1z1LVjia9eQ5V+7y24ZepkpooT2w=";
+    hash = "sha256-h6AJLofguEBZktYWB80dbina1cW0DCwnMXoVpPncRIw=";
   };
 
   build-system = [
