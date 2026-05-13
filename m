From: "Salva" <salva.hg01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/25] cosmic-settings-daemon: 1.0.12 -> 1.0.13
Date: Wed, 13 May 2026 00:03:15 +0000
Message-ID: <519587.patch.1b15060fe745@nixpkgs.nixlore.dev>
In-Reply-To: <519587@nixpkgs.nixlore.dev>
References: <519587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519587/commits/1b15060fe74591639b79976c90d81291c7e6763c
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-settings-daemon/compare/epoch-1.0.12...epoch-1.0.13
---
 pkgs/by-name/co/cosmic-settings-daemon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index a79841654259..ce5c26914cce 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-settings-daemon";
-  version = "1.0.12";
+  version = "1.0.13";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
