From: "Jonathan Roemer" <jroemer@cytracom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Stray semicolon
Date: Wed, 22 Oct 2025 19:25:20 +0000
Message-ID: <454651.patch.6ec6dfd3ddb8@nixpkgs.nixlore.dev>
In-Reply-To: <454651@nixpkgs.nixlore.dev>
References: <454651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454651/commits/6ec6dfd3ddb8b0464874888132cf96d50a283d16
X-GitHub-Login: pid1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/descope/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/descope/default.nix b/pkgs/development/python-modules/descope/default.nix
index b8decd256ef0..b4cf8c1ce419 100644
--- a/pkgs/development/python-modules/descope/default.nix
+++ b/pkgs/development/python-modules/descope/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   # Remove liccheck dev dependency from runtime dependencies
   pythonRemoveDeps = [ "liccheck" ];
 
-  meta = ; {
+  meta = {
     description = "Descope Python SDK";
     homepage = "https://descope.com/";
     changelog = "https://github.com/descope/python-sdk/releases/tag/${version}";
