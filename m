From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tootik: 0.25.5 -> 0.25.6
Date: Wed, 11 Nov 2026 22:00:43 +0000
Message-ID: <586929.patch.6a50dd69f48e@nixpkgs.nixlore.dev>
In-Reply-To: <586929@nixpkgs.nixlore.dev>
References: <586929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586929/commits/6a50dd69f48e06333cd5e669a90d5325aa532439
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tootik/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tootik/package.nix b/pkgs/by-name/to/tootik/package.nix
index 180e531a37e6..214f1e70b2f9 100644
--- a/pkgs/by-name/to/tootik/package.nix
+++ b/pkgs/by-name/to/tootik/package.nix
@@ -10,17 +10,17 @@
 
 buildGo127Module (finalAttrs: {
   pname = "tootik";
-  version = "0.25.5";
+  version = "0.25.6";
 
   src = fetchFromGitHub {
     owner = "dimkr";
     repo = "tootik";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E7ipyOQ1ouEH7N4JTCJgj6vrHm6Ufb4lYdWCBYPHPOE=";
+    hash = "sha256-oqpAW+FGuNTS+tazslvawSDG+GrVIapw+3A+TH0yRI8=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-imFOJ5IBf0WGLEl+g+F9DmAz6Mmdws9sEETSsvjissw=";
+  vendorHash = "sha256-twehiGKoLt0h2+TUzPDWbwpk5lZpgXG5SKq+xvLa3/o=";
 
   subPackages = [ "cmd/tootik" ];
 
