From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsluice: 0-unstable-2023-06-23 -> 0-unstable-2024-01-10
Date: Fri, 28 Aug 2026 19:54:51 +0000
Message-ID: <557490.patch.03a801d25cc1@nixpkgs.nixlore.dev>
In-Reply-To: <557490@nixpkgs.nixlore.dev>
References: <557490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557490/commits/03a801d25cc120e78079558b78f1ea0a498d0bc0
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsluice/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/js/jsluice/package.nix b/pkgs/by-name/js/jsluice/package.nix
index d1ac2b015ad6..ee9c8afd77d6 100644
--- a/pkgs/by-name/js/jsluice/package.nix
+++ b/pkgs/by-name/js/jsluice/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule {
   pname = "jsluice";
-  version = "0-unstable-2023-06-23";
+  version = "0-unstable-2024-01-10";
 
   src = fetchFromGitHub {
     owner = "BishopFox";
     repo = "jsluice";
-    rev = "f10429e1016a9573da0157eacde8f7feb9deb8c7";
-    hash = "sha256-l9rwC1ljtt7Q+FYKdQFhtnLJDS8OwMJXIIpZgya0zwU=";
+    rev = "0ddfab153e060a9eeaded4d8669233f7c071e7e4";
+    hash = "sha256-8BgpUvdHcooB2Kll91OCWKV6mMZVyyxkfYQx/vWEo0o=";
   };
 
-  vendorHash = "sha256-u4E+b/vChXArovtaZ4LODaINWit86i5K4GyHLR0JSyU=";
+  vendorHash = "sha256-uecg0Oi1VCCi/pZqtdiKmJNKhpqDrhxe/HpWGymKlow=";
 
   ldflags = [
     "-s"
