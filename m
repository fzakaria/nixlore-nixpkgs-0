From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {,python3Packages.}wasmtime: 50.0.1 -> 51.0.0
Date: Fri, 20 Nov 2026 17:21:07 +0000
Message-ID: <590928.patch.97ba7df13065@nixpkgs.nixlore.dev>
In-Reply-To: <590928@nixpkgs.nixlore.dev>
References: <590928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590928/commits/97ba7df13065f02f6f310074015432db0507f32e
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 6 +++---
 pkgs/by-name/wa/wasmtime/python.nix  | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 41d70d6a2ffa..06461fe74b89 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -29,9 +29,9 @@ let
       cargoHash = "sha256-wLU/Y2rrOGW3pucBlhgShc1/pkN1Pm9L1u7x2alFUNE=";
     };
     main = {
-      version = "50.0.1";
-      hash = "sha256-M9WcDyxyBYxDyzDKe2KgdPraCIQHDp1DIPH1m5emRHE=";
-      cargoHash = "sha256-MIXFZtLQHDHX9e/mJMpSbzj8GlqLpTn4jYdNyw9B/uo=";
+      version = "51.0.0";
+      hash = "sha256-hROwfTF1d8GqrTBiyzC6CZjGf4T2GlEAV8r7LJgXzlg=";
+      cargoHash = "sha256-58vWC7dGupYs+RUBD6dYxIIuki1CHkNm4t65lu2EC18=";
     };
   };
   source = sources.${variant};
diff --git a/pkgs/by-name/wa/wasmtime/python.nix b/pkgs/by-name/wa/wasmtime/python.nix
index 4777164d4abd..3347f7ba927f 100644
--- a/pkgs/by-name/wa/wasmtime/python.nix
+++ b/pkgs/by-name/wa/wasmtime/python.nix
@@ -18,14 +18,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "wasmtime";
-  version = "50.0.1";
+  version = "51.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wasmtime-py";
     tag = finalAttrs.version;
-    hash = "sha256-23o2AcWZdchz88LUQaBudZifh1GH1eO6eMW0MHPEtbg=";
+    hash = "sha256-jNGG7pab6JFZ/elyhDD19Vw5hX90JQzRrEkfmwsbTyI=";
   };
 
   postPatch = ''
