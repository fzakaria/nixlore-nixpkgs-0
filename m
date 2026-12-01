From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bilibili-tui: 1.0.14 -> 1.1.0
Date: Tue, 01 Dec 2026 11:48:02 +0000
Message-ID: <596071.patch.23c9ae3fce0f@nixpkgs.nixlore.dev>
In-Reply-To: <596071@nixpkgs.nixlore.dev>
References: <596071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596071/commits/23c9ae3fce0f785939bf78200c0237ed37ddbe3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bilibili-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bilibili-tui/package.nix b/pkgs/by-name/bi/bilibili-tui/package.nix
index 0be4d171fa8e..63e76a055d45 100644
--- a/pkgs/by-name/bi/bilibili-tui/package.nix
+++ b/pkgs/by-name/bi/bilibili-tui/package.nix
@@ -16,17 +16,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bilibili-tui";
-  version = "1.0.14";
+  version = "1.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "MareDevi";
     repo = "bilibili-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DKcjIPBNAA2iUO7Evfn6muZpOB8pUEmLCr3oEd/A6io=";
+    hash = "sha256-K9l+ScWACmlaWaQS1dDs9ia5lHVLZ/GssqttTyla91Q=";
   };
 
-  cargoHash = "sha256-YxCvFCRtnIUxXgZWBvhKnjeth8TX+3iHcOxPQX8d6Ck=";
+  cargoHash = "sha256-F5zxa4euSZUnLBNvtyct3aHKNyWTig9k7diNG52zEw0=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
