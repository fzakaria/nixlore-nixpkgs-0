From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastcrw: 0.37.2 -> 0.42.1
Date: Sun, 08 Nov 2026 06:04:40 +0000
Message-ID: <584839.patch.926f0cc1c830@nixpkgs.nixlore.dev>
In-Reply-To: <584839@nixpkgs.nixlore.dev>
References: <584839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584839/commits/926f0cc1c83014941f1493e0484896f8705136b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastcrw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fastcrw/package.nix b/pkgs/by-name/fa/fastcrw/package.nix
index 9efba5751680..b8ed2cd188b5 100644
--- a/pkgs/by-name/fa/fastcrw/package.nix
+++ b/pkgs/by-name/fa/fastcrw/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fastcrw";
-  version = "0.37.2";
+  version = "0.42.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fastcrw";
     repo = "crw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zgzyCHSHqpN7lxkRxH78AZLcAqWacniPmDJDqTNmrcw=";
+    hash = "sha256-kmzUhdHp/h0/iWyO2ACYbPpYtp/i8n4rH7qsxughzQ8=";
   };
 
-  cargoHash = "sha256-VEbM7WvJHhfbbW+9c7fwl5NoFYmDvfQwVKR1R/S+JfU=";
+  cargoHash = "sha256-Z2/C76zSbml0HXxbNN0ufSD4RwTgtpuE/qsC0Wg84o0=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
