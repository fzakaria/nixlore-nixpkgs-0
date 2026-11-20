From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srgn: 0.14.3 -> 0.14.4
Date: Fri, 20 Nov 2026 23:54:04 +0000
Message-ID: <591076.patch.f7d92f3fcc88@nixpkgs.nixlore.dev>
In-Reply-To: <591076@nixpkgs.nixlore.dev>
References: <591076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591076/commits/f7d92f3fcc88459c822622bc76b6057cf66278c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srgn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sr/srgn/package.nix b/pkgs/by-name/sr/srgn/package.nix
index 29353b9c606d..fc9f045da0fb 100644
--- a/pkgs/by-name/sr/srgn/package.nix
+++ b/pkgs/by-name/sr/srgn/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "srgn";
-  version = "0.14.3";
+  version = "0.14.4";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "alexpovel";
     repo = "srgn";
     rev = "srgn-v${finalAttrs.version}";
-    hash = "sha256-xkdqmjeZEK72W8u8Mjm1heh+UI7GNPIMlPqOT3G9SIw=";
+    hash = "sha256-FoQG0Yz9yNuvmMvjivdnVzXDw/CAjV3rDnrJpWm51KM=";
   };
 
-  cargoHash = "sha256-CPiPGcfjVDW38F/AAm0onxiAn7cV4y2jUiToT4RQyig=";
+  cargoHash = "sha256-Osnnmt/8TqSHuNScHGGw0mr4q2+hVoZK/itFQi6wnnE=";
 
   nativeBuildInputs = [ installShellFiles ];
 
