From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oci-cli: 3.94.1 -> 3.95.0
Date: Sat, 17 Oct 2026 02:44:00 +0000
Message-ID: <575095.patch.3395003abc77@nixpkgs.nixlore.dev>
In-Reply-To: <575095@nixpkgs.nixlore.dev>
References: <575095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575095/commits/3395003abc77a199f31a7d2b21188e9bf3c06a57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index 9546f709e124..85e807b53dcc 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -31,14 +31,14 @@ in
 
 py.pkgs.buildPythonApplication (finalAttrs: {
   pname = "oci-cli";
-  version = "3.94.1";
+  version = "3.95.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kNKOgBdx4mHR1npJrAHjTlVaLL4hloPxfetCzz3BOsE=";
+    hash = "sha256-4R5aJqxuPGfdvwzHW6pRV5ZHRQZn81I7lFll49+lvv0=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
