From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcxr: 0.22.0 -> 0.23.0
Date: Fri, 20 Nov 2026 12:19:35 +0000
Message-ID: <590837.patch.269f824a93dd@nixpkgs.nixlore.dev>
In-Reply-To: <590837@nixpkgs.nixlore.dev>
References: <590837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590837/commits/269f824a93dd32a45c775b509cb975c708d121d4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/evcxr/evcxr/releases/tag/v0.23.0
---
 pkgs/by-name/ev/evcxr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
index e4b098db3731..a76afe1f7ac7 100644
--- a/pkgs/by-name/ev/evcxr/package.nix
+++ b/pkgs/by-name/ev/evcxr/package.nix
@@ -19,16 +19,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "evcxr";
-  version = "0.22.0";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "evcxr";
     repo = "evcxr";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-lRkDrwq2cfSesQMKiYZiterLvO/4st2AfCzRUNR8Hac=";
+    sha256 = "sha256-46ViRBLN+dkrMwxvKKfyW03e/DcFz3chyY/Qng2go+A=";
   };
 
-  cargoHash = "sha256-aZDoYB0qbXyASGT6uj48DAxJRHkZg66hD/Qy3UjcjJo=";
+  cargoHash = "sha256-48ro+KhIvjoQFggPZZ6lTzWY1Nh2x7hELjcDuD5PHAY=";
 
   env.RUST_SRC_PATH = "${rustPlatform.rustLibSrc}";
 
