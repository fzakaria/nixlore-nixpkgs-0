From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: 1.123.40 -> 1.123.61
Date: Wed, 24 Jun 2026 12:46:00 +0000
Message-ID: <534929.patch.d3c31baac1ac@nixpkgs.nixlore.dev>
In-Reply-To: <534929@nixpkgs.nixlore.dev>
References: <534929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534929/commits/d3c31baac1ac47a6304a4937b75b1af7e6b14291
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: unstable has another major version (2.x.x)
---
 pkgs/by-name/n8/n8n/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index e5a80b5bfe35..270cb0ad0521 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -18,20 +18,20 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "n8n";
-  version = "1.123.40";
+  version = "1.123.61";
 
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "n8n";
     tag = "n8n@${finalAttrs.version}";
-    hash = "sha256-Xja7u4aS7NkJxzmRRgTRR8beDcAdlqjrh8cdNBXlIXg=";
+    hash = "sha256-/yu+/dJfz+DtHMbvPxYvgveyL7vLObzt/Jg7pv0RSDU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-qQFrC5TStIJ3mBVv9FWQdPfrRM9pMf0nnasDJbXEcX8=";
+    hash = "sha256-ugeF+FbpMCj1KjOuyeM3y7p0hqkvY/qnwQWozbjEYzI=";
   };
 
   nativeBuildInputs = [
