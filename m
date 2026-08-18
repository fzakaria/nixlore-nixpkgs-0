From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmms: 1.2.2-unstable-2026-04-21 -> 1.2.2
Date: Tue, 18 Aug 2026 12:56:21 +0000
Message-ID: <553913.patch.9023c862d137@nixpkgs.nixlore.dev>
In-Reply-To: <553913@nixpkgs.nixlore.dev>
References: <553913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553913/commits/9023c862d137d86d47dfcf68de92569d42bb0469
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmms/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
index e06dd8124469..a556feaf184a 100644
--- a/pkgs/by-name/lm/lmms/package.nix
+++ b/pkgs/by-name/lm/lmms/package.nix
@@ -57,7 +57,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lmms";
-  version = "1.2.2-unstable-2026-04-21";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "LMMS";
