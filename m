From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-cli: 2.0.0 -> 2.0.1
Date: Sun, 29 Nov 2026 19:53:00 +0000
Message-ID: <595192.patch.9526afcfc973@nixpkgs.nixlore.dev>
In-Reply-To: <595192@nixpkgs.nixlore.dev>
References: <595192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595192/commits/9526afcfc9734d76c642aefecc1a2a1a43076ce8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
index 7864348f50db..4d81995d50e3 100644
--- a/pkgs/by-name/st/stalwart-cli/package.nix
+++ b/pkgs/by-name/st/stalwart-cli/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart-cli";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b6HnJ791zZHD8Udave71lig/YFIy4r57p/WXwW0ZeXU=";
+    hash = "sha256-3fUyS4uTi7xrfW26DO+v9UsEDA7+dWdOmRC2QeS6kIM=";
   };
 
-  cargoHash = "sha256-tTsPfUXNyc06v3Pw1b0/AgqsPdM02Wlb7lODKzu49V4=";
+  cargoHash = "sha256-5EpmoKzQxxgTp6D9WZ0ObAIEozYZCX4LQZSgHOwspAU=";
 
   __structuredAttrs = true;
 
