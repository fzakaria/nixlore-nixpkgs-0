From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iets: 0.3.0 -> 0.4.1
Date: Mon, 07 Dec 2026 22:53:19 +0000
Message-ID: <598989.patch.f24f6865f722@nixpkgs.nixlore.dev>
In-Reply-To: <598989@nixpkgs.nixlore.dev>
References: <598989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598989/commits/f24f6865f72203e43305cb0f3d5c7f29b90875cd
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/numtide/iets/releases/tag/v0.4.0
Changelog: https://github.com/numtide/iets/releases/tag/v0.4.1
---
 pkgs/by-name/ie/iets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ie/iets/package.nix b/pkgs/by-name/ie/iets/package.nix
index 8134c40fd01d..bee0b96aa320 100644
--- a/pkgs/by-name/ie/iets/package.nix
+++ b/pkgs/by-name/ie/iets/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iets";
-  version = "0.3.0";
+  version = "0.4.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "numtide";
     repo = "iets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ha54qPd8zLns/VhqLHMZS7rPCakrY2WVQKuJm/VfvpA=";
+    hash = "sha256-FI3c+i5BoDun5RAau5B2UBN7LSO9jfOPNPmHcq51Tio=";
   };
 
-  cargoHash = "sha256-mlTAAo/BuV1VcItkUCpkQc5ED/rwUGK4wH7Lvps/aZo=";
+  cargoHash = "sha256-UpmGExUrAiQPfAgrzXrGkf3ZXT3gIpnOVCpkdQAa8qs=";
 
   nativeBuildInputs = [
     pkg-config
