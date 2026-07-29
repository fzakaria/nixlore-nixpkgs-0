From: "solarfire" <xatra169@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] kate-discord-rpc: enable strictDeps
Date: Wed, 29 Jul 2026 12:57:06 +0000
Message-ID: <547082.patch.5da5e62bc9c2@nixpkgs.nixlore.dev>
In-Reply-To: <547082@nixpkgs.nixlore.dev>
References: <547082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547082/commits/5da5e62bc9c2549dc56cf64bdbc6e0086b5ef9fa
X-GitHub-Login: Xatra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kate-discord-rpc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ka/kate-discord-rpc/package.nix b/pkgs/by-name/ka/kate-discord-rpc/package.nix
index 4ea411d1ce2f..b26a2427c171 100644
--- a/pkgs/by-name/ka/kate-discord-rpc/package.nix
+++ b/pkgs/by-name/ka/kate-discord-rpc/package.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   enableParallelBuilding = true;
+  strictDeps = true;
 
   nativeBuildInputs = [
     cmake
