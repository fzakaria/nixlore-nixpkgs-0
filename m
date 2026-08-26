From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nebula: 1.11.0 -> 1.11.1
Date: Wed, 26 Aug 2026 02:40:12 +0000
Message-ID: <556602.patch.6425f9a75153@nixpkgs.nixlore.dev>
In-Reply-To: <556602@nixpkgs.nixlore.dev>
References: <556602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556602/commits/6425f9a751531092caffc377e8f320638fb7d1dd
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nebula/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nebula/package.nix b/pkgs/by-name/ne/nebula/package.nix
index 254ec0be816a..8ca5a3a64b62 100644
--- a/pkgs/by-name/ne/nebula/package.nix
+++ b/pkgs/by-name/ne/nebula/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nebula";
-  version = "1.11.0";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     owner = "slackhq";
     repo = "nebula";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b42IvUsnEOdG6fYWbMNgNEf1WW1vbz6qYFgnl0H9mSs=";
+    hash = "sha256-3YxOq9kxNShkIbFZ6P9kCkNl8nraICMlp2jSCBnlSP4=";
   };
 
-  vendorHash = "sha256-S4OZt6siHjPzWqGgH4UsA95zG3dQhn0PBmMrifK0vCw=";
+  vendorHash = "sha256-I0pV4nosm1j7FqGmgkQWe24umRzBnMb2gvEiZr0uTFo=";
 
   subPackages = [
     "cmd/nebula"
