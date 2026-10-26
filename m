From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime: 49.0.2 -> 50.0.0
Date: Mon, 26 Oct 2026 12:43:21 +0000
Message-ID: <579207.patch.8e569b04ae36@nixpkgs.nixlore.dev>
In-Reply-To: <579207@nixpkgs.nixlore.dev>
References: <579207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579207/commits/8e569b04ae36eafa11addd37d9a521e427c5e8de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 6 +++---
 pkgs/by-name/wa/wasmtime/python.nix  | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 2a7d23eff7bb..24c9d921014b 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -22,9 +22,9 @@ let
       cargoHash = "sha256-r//pGU4r/GUPQSaRk001JPhuplNZEtRfeq7wqB6mn78=";
     };
     main = {
-      version = "49.0.2";
-      hash = "sha256-XwJOxAswT93KPPe1/Vv2DHHeNRUhfq68x2giRDQmK9o=";
-      cargoHash = "sha256-TjVJ0M5LFAsxHUFF88fHvSAzKqq7ZqPT2zOSnQ8X16o=";
+      version = "50.0.0";
+      hash = "sha256-s0DWWCZLEdKf2joTn+QghgfWkJ6Vy4oCxgdB/0/QQlM=";
+      cargoHash = "sha256-lRH/UVGykOT0rwMQ2S/MpEUMVmIa172NWNKzTPdejLo=";
     };
   };
   source = sources.${variant};
diff --git a/pkgs/by-name/wa/wasmtime/python.nix b/pkgs/by-name/wa/wasmtime/python.nix
index 6d3e2c68b94a..4777164d4abd 100644
--- a/pkgs/by-name/wa/wasmtime/python.nix
+++ b/pkgs/by-name/wa/wasmtime/python.nix
@@ -18,14 +18,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "wasmtime";
-  version = "49.0.0";
+  version = "50.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wasmtime-py";
     tag = finalAttrs.version;
-    hash = "sha256-OV5lT4k64P7ldbMH1SbfgU0ANnZDvXdw7FBe1NX5I2I=";
+    hash = "sha256-23o2AcWZdchz88LUQaBudZifh1GH1eO6eMW0MHPEtbg=";
   };
 
   postPatch = ''
