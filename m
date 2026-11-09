From: "ar175-lol" <ghailmbv@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotatui: 0.47.0 -> 0.48.0
Date: Mon, 09 Nov 2026 12:25:20 +0000
Message-ID: <585421.patch.28a4f5134714@nixpkgs.nixlore.dev>
In-Reply-To: <585421@nixpkgs.nixlore.dev>
References: <585421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585421/commits/28a4f5134714ff01ded3d918772dc51f1148b1ca
X-GitHub-Login: ar175-lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotatui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotatui/package.nix b/pkgs/by-name/sp/spotatui/package.nix
index 7d9818f5f7ec..55dbef14d74c 100644
--- a/pkgs/by-name/sp/spotatui/package.nix
+++ b/pkgs/by-name/sp/spotatui/package.nix
@@ -14,16 +14,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spotatui";
-  version = "0.47.0";
+  version = "0.48.0";
 
   src = fetchFromGitHub {
     owner = "LargeModGames";
     repo = "spotatui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PmAN/8auHMTuC5IczbPJvs0aHW2RDhScjNi8nsR3Enc=";
+    hash = "sha256-sKR5fqExcLJ/QkYwMmYjuLVJZS9yJRDtpNIyBxubSDE=";
   };
 
-  cargoHash = "sha256-24a8M6OyaK7vYwlTD+BQfnoATeMWqG8Ui1O7X/zg6LQ=";
+  cargoHash = "sha256-rLvDD6Sa9lXWd4jLh26veCHsn5ooGG/McZ0jN3Aa2aw=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optional withPipewireVisualizer rustPlatform.bindgenHook;
 
