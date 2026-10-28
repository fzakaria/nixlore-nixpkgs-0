From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sylkserver: 6.6.0 -> 7.1.0
Date: Wed, 28 Oct 2026 02:38:41 +0000
Message-ID: <579901.patch.03e1d9cfd6f6@nixpkgs.nixlore.dev>
In-Reply-To: <579901@nixpkgs.nixlore.dev>
References: <579901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579901/commits/03e1d9cfd6f64758fc10fd00f88478073ed5ee12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sylkserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/sylkserver/package.nix b/pkgs/by-name/sy/sylkserver/package.nix
index 4f84cbbbf17a..8e71a3f242d4 100644
--- a/pkgs/by-name/sy/sylkserver/package.nix
+++ b/pkgs/by-name/sy/sylkserver/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sylkserver";
-  version = "6.6.0";
+  version = "7.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "sylkserver";
     tag = finalAttrs.version;
-    hash = "sha256-FeoyQWM4dvO1FJ6q5uXczPCtX2Aocm+jIkAy88uvPFI=";
+    hash = "sha256-hVtmZ4+IjCediaWsxRoS8VmppV58YOjBuXE0ptBwhTo=";
   };
 
   build-system = with python3Packages; [
