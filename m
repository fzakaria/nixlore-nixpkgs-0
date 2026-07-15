From: "Sergei Mishin" <sergei.a.mishin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dasel: 3.8.1 -> 3.11.2
Date: Wed, 15 Jul 2026 21:03:53 +0000
Message-ID: <542363.patch.92e7477c5a2b@nixpkgs.nixlore.dev>
In-Reply-To: <542363@nixpkgs.nixlore.dev>
References: <542363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542363/commits/92e7477c5a2b4faa1f76d1301a9c21de93cf1e09
X-GitHub-Login: qezz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dasel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dasel/package.nix b/pkgs/by-name/da/dasel/package.nix
index 06638a5e4090..5867793d16b4 100644
--- a/pkgs/by-name/da/dasel/package.nix
+++ b/pkgs/by-name/da/dasel/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dasel";
-  version = "3.8.1";
+  version = "3.11.2";
 
   src = fetchFromGitHub {
     owner = "TomWright";
     repo = "dasel";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/rQItj+nCr/IriT4Lgbxe+d9XfAyyZM+Q0nM0F3s//M=";
+    hash = "sha256-F7oNs65AsokIgYjaPqgSbtsZ5JwSFJ/A6Edm+LzQqgU=";
   };
 
   vendorHash = "sha256-oqGUHPnfCxgUTueB1zEJ8/h0L+2oxoVQHI+oJm3HcPo=";
