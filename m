From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.lix_2_95.lix: 2.95.3 -> 2.95.4
Date: Tue, 13 Oct 2026 14:34:36 +0000
Message-ID: <573613.patch.f0130042149d@nixpkgs.nixlore.dev>
In-Reply-To: <573613@nixpkgs.nixlore.dev>
References: <573613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573613/commits/f0130042149de44cc6f587df1f95a1821a096481
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lix.systems/blog/2026-10-13-lix-cves/
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/tools/package-management/lix/2.95.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/lix/2.95.nix b/pkgs/tools/package-management/lix/2.95.nix
index ee81bcbb5081..be9cc84794b7 100644
--- a/pkgs/tools/package-management/lix/2.95.nix
+++ b/pkgs/tools/package-management/lix/2.95.nix
@@ -4,14 +4,14 @@
   rustPlatform,
 }:
 rec {
-  version = "2.95.3";
+  version = "2.95.4";
 
   src = fetchFromGitea {
     domain = "git.lix.systems";
     owner = "lix-project";
     repo = "lix";
     rev = version;
-    hash = "sha256-rEhhsqccghnnJHjsqCCBzdD7PyF/ibDe8zadnajBmjI=";
+    hash = "sha256-B9WyW2eor6/daKKi81S5Zryr/p8x/5XRhTVf5c6xNwA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
