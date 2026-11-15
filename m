From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chainsaw: 2.17.1 -> 2.18.0
Date: Sun, 15 Nov 2026 15:49:57 +0000
Message-ID: <588644.patch.8098523bd518@nixpkgs.nixlore.dev>
In-Reply-To: <588644@nixpkgs.nixlore.dev>
References: <588644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588644/commits/8098523bd51808e73862988dd889f2cb3d2a1d03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chainsaw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chainsaw/package.nix b/pkgs/by-name/ch/chainsaw/package.nix
index 8a3e7b2ce08d..20a20d2746a6 100644
--- a/pkgs/by-name/ch/chainsaw/package.nix
+++ b/pkgs/by-name/ch/chainsaw/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chainsaw";
-  version = "2.17.1";
+  version = "2.18.0";
 
   src = fetchFromGitHub {
     owner = "WithSecureOpenSource";
     repo = "chainsaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bS6xYFfbnD8ZgSzVt+CQWGhfQCFYfzj1pRjLVlk8QMg=";
+    hash = "sha256-JHKpA4KssnU2MDGDmQ+r4vIFzMAxKRyYbSr81MWI1YE=";
   };
 
-  cargoHash = "sha256-iWEerjilcwSms95v6Dinf2UCLeraOdO/TDi7gFBNdws=";
+  cargoHash = "sha256-qZPdTEySJJvQ5/VOHeS3PjxLdqYWClerUXXq4lNI/Gc=";
 
   ldflags = [ "-s" ];
 
