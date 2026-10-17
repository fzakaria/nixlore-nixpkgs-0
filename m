From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtach: 0.9-unstable-2025-06-20 -> 0.9-unstable-2025-06-21
Date: Sat, 17 Oct 2026 13:06:25 +0000
Message-ID: <575252.patch.ee5ad2f984a7@nixpkgs.nixlore.dev>
In-Reply-To: <575252@nixpkgs.nixlore.dev>
References: <575252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575252/commits/ee5ad2f984a70a3f47a20fc692ecf3209e2bd8ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtach/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dt/dtach/package.nix b/pkgs/by-name/dt/dtach/package.nix
index 3dfa1db538c9..242130116e45 100644
--- a/pkgs/by-name/dt/dtach/package.nix
+++ b/pkgs/by-name/dt/dtach/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dtach";
-  version = "0.9-unstable-2025-06-20";
+  version = "0.9-unstable-2025-06-21";
 
   src = fetchFromGitHub {
     owner = "crigler";
