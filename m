From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-callouts: 1.16.0 -> 1.16.1
Date: Sat, 16 May 2026 07:21:17 +0000
Message-ID: <520736.patch.d7db91a921b6@nixpkgs.nixlore.dev>
In-Reply-To: <520736@nixpkgs.nixlore.dev>
References: <520736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520736/commits/d7db91a921b661ad6a2fa133d2c69b8fa74bf766
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-callouts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-callouts/default.nix b/pkgs/development/python-modules/mkdocs-callouts/default.nix
index 6222a80f13d6..62353286c221 100644
--- a/pkgs/development/python-modules/mkdocs-callouts/default.nix
+++ b/pkgs/development/python-modules/mkdocs-callouts/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mkdocs-callouts";
-  version = "1.16.0";
+  version = "1.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sondregronas";
     repo = "mkdocs-callouts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CffhtU5ur/QleVOk2twh+7kbHUB6HWEXt+E1YbI5I94=";
+    hash = "sha256-I7KHZgUV67Ff9Nt1z1LVjia9eQ5V+7y24ZepkpooT2w=";
   };
 
   build-system = [
