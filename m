From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] cosmic-screenshot: 1.0.0-beta.3 -> 1.0.0-beta.4
Date: Tue, 28 Oct 2025 21:31:53 +0000
Message-ID: <456591.patch.ecf0b21aafb2@nixpkgs.nixlore.dev>
In-Reply-To: <456591@nixpkgs.nixlore.dev>
References: <456591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456591/commits/ecf0b21aafb2c625ed45a1da19795ba35c557b0c
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-screenshot/compare/epoch-1.0.0-beta.3...epoch-1.0.0-beta.4
---
 pkgs/by-name/co/cosmic-screenshot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-screenshot/package.nix b/pkgs/by-name/co/cosmic-screenshot/package.nix
index 236afa6d1016..baa1579bfaf3 100644
--- a/pkgs/by-name/co/cosmic-screenshot/package.nix
+++ b/pkgs/by-name/co/cosmic-screenshot/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-screenshot";
-  version = "1.0.0-beta.3";
+  version = "1.0.0-beta.4";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
