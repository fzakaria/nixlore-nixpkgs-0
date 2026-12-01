From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastcrw: 0.42.1 -> 0.49.5
Date: Tue, 01 Dec 2026 01:32:24 +0000
Message-ID: <595899.patch.dada0cf47848@nixpkgs.nixlore.dev>
In-Reply-To: <595899@nixpkgs.nixlore.dev>
References: <595899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595899/commits/dada0cf47848245eb972e6dfa28786c76985dc78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastcrw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fastcrw/package.nix b/pkgs/by-name/fa/fastcrw/package.nix
index b8ed2cd188b5..5da103a46dc3 100644
--- a/pkgs/by-name/fa/fastcrw/package.nix
+++ b/pkgs/by-name/fa/fastcrw/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fastcrw";
-  version = "0.42.1";
+  version = "0.49.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fastcrw";
     repo = "crw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kmzUhdHp/h0/iWyO2ACYbPpYtp/i8n4rH7qsxughzQ8=";
+    hash = "sha256-aCu0FEBiQ2IhCpWNn5NjW+5iliKhSy+1RfvPMHeEmDk=";
   };
 
-  cargoHash = "sha256-Z2/C76zSbml0HXxbNN0ufSD4RwTgtpuE/qsC0Wg84o0=";
+  cargoHash = "sha256-kdRBnCYKja4XIAkRCIzp09dGrgF/l/ZccSsmvHbXojo=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
