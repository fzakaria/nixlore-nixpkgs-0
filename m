From: "Ivy Pierlot" <ivyp@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] karabiner-elements: 5.7.0 -> 16.0.0
Date: Wed, 06 May 2026 02:51:06 +0000
Message-ID: <517113.patch.46a226489051@nixpkgs.nixlore.dev>
In-Reply-To: <517113@nixpkgs.nixlore.dev>
References: <517113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517113/commits/46a2264890513533ecaac4cfc4974bc3c337aa0c
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karabiner-elements/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karabiner-elements/package.nix b/pkgs/by-name/ka/karabiner-elements/package.nix
index 5e2a15aa18c7..5d09eca2dec3 100644
--- a/pkgs/by-name/ka/karabiner-elements/package.nix
+++ b/pkgs/by-name/ka/karabiner-elements/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "karabiner-elements";
-  version = "15.7.0";
+  version = "16.0.0";
 
   src = fetchurl {
     url = "https://github.com/pqrs-org/Karabiner-Elements/releases/download/v${finalAttrs.version}/Karabiner-Elements-${finalAttrs.version}.dmg";
-    hash = "sha256-Uy0k4xxkr33j92jxEhD/6DF0hhkdf8acU7lr3hTaFa4=";
+    hash = "sha256-uWD3MYkKdCMcIp5UU8TucQnvsyjE+2Ou2JdONH/R+cA=";
   };
 
   outputs = [
