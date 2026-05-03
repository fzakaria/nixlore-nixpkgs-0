From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fscan: 2.0.2 -> 2.1.2
Date: Sun, 03 May 2026 00:23:37 +0000
Message-ID: <516001.patch.5b54c1e6a858@nixpkgs.nixlore.dev>
In-Reply-To: <516001@nixpkgs.nixlore.dev>
References: <516001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516001/commits/5b54c1e6a858d675afce415003a8ff6e81b4168d
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/shadow1ng/fscan/compare/v2.0.2...v2.1.2
---
 pkgs/by-name/fs/fscan/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fs/fscan/package.nix b/pkgs/by-name/fs/fscan/package.nix
index 84b108f41624..fc058bbfeaeb 100644
--- a/pkgs/by-name/fs/fscan/package.nix
+++ b/pkgs/by-name/fs/fscan/package.nix
@@ -6,16 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "fscan";
-  version = "2.0.2";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "shadow1ng";
     repo = "fscan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wvtabfLoPKCmoWL083z1c3g0iOQRtTtgwZxozIaeiw0=";
+    hash = "sha256-Xc6SNmVPxBxcY7PH27562soejIrMXQtb09Djd0gONCo=";
   };
 
-  vendorHash = "sha256-hDe5IMvOUeAvst8mCWNMCRWcPyJ9Ufomv1Zpjxgcj/0=";
+  vendorHash = "sha256-ihaGbm4iLjwvTzM278wuwom8LrmHB3WgmbfcJxtkbYc=";
+
+  subPackages = [ "." ];
 
   meta = {
     description = "Intranet comprehensive scanning tool";
