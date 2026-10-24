From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odfdo: 3.27.1 -> 3.27.3
Date: Sat, 24 Oct 2026 07:15:15 +0000
Message-ID: <578190.patch.fcccb05b6307@nixpkgs.nixlore.dev>
In-Reply-To: <578190@nixpkgs.nixlore.dev>
References: <578190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578190/commits/fcccb05b63079cd931e409632b06cfb2639cb7ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odfdo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odfdo/default.nix b/pkgs/development/python-modules/odfdo/default.nix
index cca8a4b078e8..feb2d1c69d90 100644
--- a/pkgs/development/python-modules/odfdo/default.nix
+++ b/pkgs/development/python-modules/odfdo/default.nix
@@ -10,14 +10,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "odfdo";
-  version = "3.27.1";
+  version = "3.27.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdum";
     repo = "odfdo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vlIYTLMmRMusdgo10qM/fEJL/3lm5fqwjArIhSQOzQ4=";
+    hash = "sha256-iqxDbsmuIhM1cwhM36irCPWAPCc4rf0CDFg0A6JlCwQ=";
   };
 
   build-system = [ uv-build ];
