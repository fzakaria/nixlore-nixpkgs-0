From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] gotests: 1.6.0 -> 1.9.0
Date: Sun, 09 Nov 2025 07:53:46 +0000
Message-ID: <459995.patch.eae6d485746a@nixpkgs.nixlore.dev>
In-Reply-To: <459995@nixpkgs.nixlore.dev>
References: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995/commits/eae6d485746acef58e8e19cf96af9e292e2df77e
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotests/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotests/package.nix b/pkgs/by-name/go/gotests/package.nix
index d0ad80fbb9da..3e46ef0c4cd9 100644
--- a/pkgs/by-name/go/gotests/package.nix
+++ b/pkgs/by-name/go/gotests/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "gotests";
-  version = "1.6.0";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "cweill";
     repo = "gotests";
     rev = "v${version}";
-    sha256 = "sha256-6IzUpAsFUgF2FwiC17OfDn1M+8WYFQPpRyXbkpHIztw=";
+    sha256 = "sha256-lx8gbVm4s4kmm252khoSukrlj5USQS+StGuJ+419QZw=";
   };
 
-  vendorHash = "sha256-WMeHZN3s+8pIYEVaSLjI3Bz+rPTWHr1AkZ8lydjBwCw=";
+  vendorHash = "sha256-/dP8uA1yWBrtmFNHUvcicPhA2qr5R2v1uSwYi+ciypg=";
 
   # tests are broken in nix environment
   doCheck = false;
