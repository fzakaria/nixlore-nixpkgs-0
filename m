From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-login: 0-unstable-2026-02-04 -> 0-unstable-2026-02-10
Date: Wed, 11 Feb 2026 21:44:27 +0000
Message-ID: <489550.patch.1073e427ef31@nixpkgs.nixlore.dev>
In-Reply-To: <489550@nixpkgs.nixlore.dev>
References: <489550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489550/commits/1073e427ef31eb527481644831aff3ff37969e07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-login/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-login/package.nix b/pkgs/by-name/uu/uutils-login/package.nix
index a02b7e65e650..7c6067b828b4 100644
--- a/pkgs/by-name/uu/uutils-login/package.nix
+++ b/pkgs/by-name/uu/uutils-login/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-login";
-  version = "0-unstable-2026-02-04";
+  version = "0-unstable-2026-02-10";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "login";
-    rev = "18ca37671e817c80de264586840c75f30237f791";
-    hash = "sha256-NvpMLaK5PTjw9/fdxu6Qj92jr0xS3Bbq935CPorYCTY=";
+    rev = "ac20bee6ad90261a6b506707c008e665b784647e";
+    hash = "sha256-2is2UJSuHJsflcfrmJsSA5UFU6gLQ83cJSgvLiqjJBc=";
   };
 
-  cargoHash = "sha256-onpSytr65iUN6sTSaJF+1AUr/GUNnhvnpcj1ksAylks=";
+  cargoHash = "sha256-SlVyUw7k4PFpyUHP8jlZaEaAgdqNgE2X/y7I/kP+GBs=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
