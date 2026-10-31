From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusthound-ce: 2.5.26 -> 2.5.30
Date: Sat, 31 Oct 2026 03:45:33 +0000
Message-ID: <581252.patch.5c758abfd914@nixpkgs.nixlore.dev>
In-Reply-To: <581252@nixpkgs.nixlore.dev>
References: <581252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581252/commits/5c758abfd91460e6ce9086e08ff374a0e5a0746b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusthound-ce/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rusthound-ce/package.nix b/pkgs/by-name/ru/rusthound-ce/package.nix
index c1a0a0b9fa6c..1ca9452aebd0 100644
--- a/pkgs/by-name/ru/rusthound-ce/package.nix
+++ b/pkgs/by-name/ru/rusthound-ce/package.nix
@@ -10,14 +10,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rusthound-ce";
-  version = "2.5.26";
+  version = "2.5.30";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-oOD9nWvrQClzGPSJl8GA0b8qVw3QwO1fLHx8Yyzcluo=";
+    hash = "sha256-fcxqv2Xojsr9E5JgJ1Qsfvq5WeQuOXhzlA/qZk/g+74=";
   };
 
-  cargoHash = "sha256-US4X++rF2mDTzlV091HyC2N7P8KtfNOfQeyFYV7pESM=";
+  cargoHash = "sha256-x3LC/cN+SIwmf220ZAPJmGkcU3V9QfPFakOLShNpHV0=";
 
   nativeBuildInputs = [
     pkg-config
