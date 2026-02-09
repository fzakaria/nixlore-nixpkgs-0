From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pest-ide-tools: 0.3.11 -> 0.13.2
Date: Mon, 09 Feb 2026 12:37:07 +0000
Message-ID: <488712.patch.dd67bf8486a1@nixpkgs.nixlore.dev>
In-Reply-To: <488712@nixpkgs.nixlore.dev>
References: <488712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488712/commits/dd67bf8486a1edb23a9356a5463772e12b28ce0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pest-ide-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pest-ide-tools/package.nix b/pkgs/by-name/pe/pest-ide-tools/package.nix
index 2352fb12ddeb..04e26ef81843 100644
--- a/pkgs/by-name/pe/pest-ide-tools/package.nix
+++ b/pkgs/by-name/pe/pest-ide-tools/package.nix
@@ -7,15 +7,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pest-ide-tools";
-  version = "0.3.11";
+  version = "0.13.2";
 
-  cargoHash = "sha256-wLdVIAwrnAk8IRp4RhO3XgfYtNw2S07uAHB1mokZ2lk=";
+  cargoHash = "sha256-KNYQYvklDqn0J82LAbK/zwhvyMhZJ9PMWo0rErDsIMs=";
 
   src = fetchFromGitHub {
     owner = "pest-parser";
     repo = "pest-ide-tools";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-12/FndzUbUlgcYcwMT1OfamSKgy2q+CvtGyx5YY4IFQ=";
+    sha256 = "sha256-xksPMErUWAoNvteFV387zgh/yzpmw0SUpn3mPIcIV4s=";
   };
 
   passthru = {
