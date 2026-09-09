From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-toys: 0.7.0 -> 0.8.0
Date: Wed, 09 Sep 2026 05:05:32 +0000
Message-ID: <561499.patch.8b57795e58e1@nixpkgs.nixlore.dev>
In-Reply-To: <561499@nixpkgs.nixlore.dev>
References: <561499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561499/commits/8b57795e58e14ed6f990e7f6554fe74d00cfd7f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-toys/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terminal-toys/package.nix b/pkgs/by-name/te/terminal-toys/package.nix
index c3c244ebc193..df3919849ceb 100644
--- a/pkgs/by-name/te/terminal-toys/package.nix
+++ b/pkgs/by-name/te/terminal-toys/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "terminal-toys";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "Seebass22";
     repo = "terminal-toys";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WIgi1rW2FH+WfHqloSXD2qbz9x8AWLm/wuucTY/jPHQ=";
+    hash = "sha256-OIzVs09tUYQu5NQyNMx+3bkHJe733yYmHQ/pW0oZzSQ=";
   };
 
-  cargoHash = "sha256-QgwDRVzIS/pc5wb/M6asl6yjERCdDqh4VuyYI0eL+3g=";
+  cargoHash = "sha256-RGxVyqBxM6LBycdzKdp6Vm/KlZaPZgLsQovamBLzex8=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
