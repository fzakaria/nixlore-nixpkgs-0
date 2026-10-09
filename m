From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sacad: 3.0.2 -> 3.0.6
Date: Fri, 09 Oct 2026 21:47:05 +0000
Message-ID: <572262.patch.7dff5942934d@nixpkgs.nixlore.dev>
In-Reply-To: <572262@nixpkgs.nixlore.dev>
References: <572262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572262/commits/7dff5942934d99f1bff81815102a746eece1ba38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sacad/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sacad/package.nix b/pkgs/by-name/sa/sacad/package.nix
index 93a4e972a5b1..bf7e0c46ca74 100644
--- a/pkgs/by-name/sa/sacad/package.nix
+++ b/pkgs/by-name/sa/sacad/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sacad";
-  version = "3.0.2";
+  version = "3.0.6";
 
   src = fetchFromGitHub {
     owner = "desbma";
     repo = "sacad";
     tag = finalAttrs.version;
-    hash = "sha256-ViiIDkew1C2leADGbGldtKfAenafABP2UUlMzaj4ixA=";
+    hash = "sha256-/2jBDW8rnU22noseX0o7c5S2RMviTbL17ZWqg3oZrDo=";
   };
 
-  cargoHash = "sha256-39xtrZbTZPsNQ7rvgftaH6kSPF/qjQMzwuAmbj47j08=";
+  cargoHash = "sha256-tuwMvNLLAg0tdhEf17AM5d6WADjfFMKNYzuS3QsXuhQ=";
 
   nativeBuildInputs = [
     pkg-config
