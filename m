From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] orage: 4.20.2 -> 4.20.3
Date: Fri, 27 Mar 2026 15:59:39 +0000
Message-ID: <504143.patch.74ba9a8857fd@nixpkgs.nixlore.dev>
In-Reply-To: <504143@nixpkgs.nixlore.dev>
References: <504143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504143/commits/74ba9a8857fd51f5c4ac0091fc1d4d6c4579c0be
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/orage/-/compare/orage-4.20.2...orage-4.20.3
---
 pkgs/by-name/or/orage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orage/package.nix b/pkgs/by-name/or/orage/package.nix
index 1088da9c4116..52381abf9f74 100644
--- a/pkgs/by-name/or/orage/package.nix
+++ b/pkgs/by-name/or/orage/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "orage";
-  version = "4.20.2";
+  version = "4.20.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "orage";
     tag = "orage-${finalAttrs.version}";
-    hash = "sha256-iV4eVYmOXfEpq5cnHeCXRvx0Ms0Dis3EIwbcSakGLXs=";
+    hash = "sha256-0C0vuWvYSBMfyHTQBvfx/Olvg1SjEs9vuT8EOE8Ng70=";
   };
 
   nativeBuildInputs = [
