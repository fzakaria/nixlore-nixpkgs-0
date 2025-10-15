From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] cosmic-icons: 1.0.0-beta.1.1 -> 1.0.0-beta.2
Date: Wed, 15 Oct 2025 17:18:23 +0000
Message-ID: <452317.patch.f467c8a8920d@nixpkgs.nixlore.dev>
In-Reply-To: <452317@nixpkgs.nixlore.dev>
References: <452317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452317/commits/f467c8a8920d4770afd198c8a52ee696ff56e6fa
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-icons/compare/epoch-1.0.0-beta.1.1...epoch-1.0.0-beta.2
---
 pkgs/by-name/co/cosmic-icons/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
index 5a40a5269324..579b417c2a56 100644
--- a/pkgs/by-name/co/cosmic-icons/package.nix
+++ b/pkgs/by-name/co/cosmic-icons/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cosmic-icons";
-  version = "1.0.0-beta.1.1";
+  version = "1.0.0-beta.2";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
