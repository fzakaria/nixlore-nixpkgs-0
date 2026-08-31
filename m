From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] benthos: 4.77.0 -> 4.84.0
Date: Mon, 31 Aug 2026 21:54:49 +0000
Message-ID: <558588.patch.595b353a9613@nixpkgs.nixlore.dev>
In-Reply-To: <558588@nixpkgs.nixlore.dev>
References: <558588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558588/commits/595b353a9613272b2a22bf24db03edda3063ec98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/benthos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/benthos/package.nix b/pkgs/by-name/be/benthos/package.nix
index d3b3b02248f6..5e64e42a4a99 100644
--- a/pkgs/by-name/be/benthos/package.nix
+++ b/pkgs/by-name/be/benthos/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "benthos";
-  version = "4.77.0";
+  version = "4.84.0";
 
   src = fetchFromGitHub {
     owner = "redpanda-data";
     repo = "benthos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-13F5VlsCKW33VgS5AFuNDfujFB2CwQarOMcMf4n282c=";
+    hash = "sha256-Tt4xXaILGCKfSrRi0oY90OfJhroaBrgR68EIO6UKHM0=";
   };
 
   proxyVendor = true;
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     "cmd/benthos"
   ];
 
-  vendorHash = "sha256-j3i1dEF8BSCrDJ5IRHKMT6f5BN5OcwIPhODQi2VDqRs=";
+  vendorHash = "sha256-qE6D6PwTr+AD90N2yBArrMaV+VX0s92VAloxeolraPE=";
 
   #  doCheck = false;
 
