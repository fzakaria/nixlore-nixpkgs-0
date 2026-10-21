From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libslirp: __structuredAttrs & strictDeps
Date: Wed, 21 Oct 2026 10:13:45 +0000
Message-ID: <576765.patch.17250e4d73eb@nixpkgs.nixlore.dev>
In-Reply-To: <576765@nixpkgs.nixlore.dev>
References: <576765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576765/commits/17250e4d73ebefdd18df3fa646d092a76394dcd4
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output is identical modulo build id
---
 pkgs/by-name/li/libslirp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libslirp/package.nix b/pkgs/by-name/li/libslirp/package.nix
index d531927e1799..895b6f7afec7 100644
--- a/pkgs/by-name/li/libslirp/package.nix
+++ b/pkgs/by-name/li/libslirp/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-iWu3/Klsm8e9MH147BJhn9Vqyneq5ROqPvll1cnieL0=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
   separateDebugInfo = true;
 
   nativeBuildInputs = [
