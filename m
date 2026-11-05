From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl8Packages.tclcurl: 7.22.1 -> 7.23.0
Date: Thu, 05 Nov 2026 19:24:42 +0000
Message-ID: <583753.patch.6b1f27fc8aba@nixpkgs.nixlore.dev>
In-Reply-To: <583753@nixpkgs.nixlore.dev>
References: <583753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583753/commits/6b1f27fc8aba30e1f1c79777b626baf66e88e3ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix
index fb5fd29e6d0b..4268fd138e23 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix
@@ -8,13 +8,13 @@
 
 mkTclDerivation (finalAttrs: {
   pname = "tclcurl";
-  version = "7.22.1";
+  version = "7.23.0";
 
   src = fetchFromGitHub {
     owner = "flightaware";
     repo = "tclcurl-fa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XQuP+SiqvGX3ckBShUxsGBADjV3QdvYpU4hW6LMbMMQ=";
+    hash = "sha256-vODXYDLFf/rNq6yWmEa/JFRVrYOGZxTw+IjzILzQpTY=";
   };
 
   nativeBuildInputs = [
