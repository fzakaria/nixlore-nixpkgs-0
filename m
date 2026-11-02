From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-diffutils: 0.5.0 -> 0.6.0
Date: Mon, 02 Nov 2026 10:51:08 +0000
Message-ID: <582189.patch.d0bf9dd2f2e9@nixpkgs.nixlore.dev>
In-Reply-To: <582189@nixpkgs.nixlore.dev>
References: <582189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582189/commits/d0bf9dd2f2e92f54a4cf43a09d8beff2eefe3376
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-diffutils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-diffutils/package.nix b/pkgs/by-name/uu/uutils-diffutils/package.nix
index 0650e85b415a..860aa967de3f 100644
--- a/pkgs/by-name/uu/uutils-diffutils/package.nix
+++ b/pkgs/by-name/uu/uutils-diffutils/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-diffutils";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "diffutils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YZAa4A5fvW8BcaZn4xSVbSnzyoAaKKqBzpFOjnSRnc4=";
+    hash = "sha256-51XYg+RYPPzrmwKT3mnKDyWxYpqTyLXVvTuQ5JpWcok=";
   };
 
-  cargoHash = "sha256-jX3uuUopNaVi+XNskBUPzITlJrsVkXWR8LP7PTuwMm8=";
+  cargoHash = "sha256-aeJKosJNmpbhcjXcbudgw20+q/oBmPgqJItNCTGjH2A=";
 
   checkFlags = [
     # called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
