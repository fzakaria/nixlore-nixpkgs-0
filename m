From: "kraftnix" <kraftnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] grimmory: remove src passthru
Date: Wed, 05 Aug 2026 21:44:56 +0000
Message-ID: <549682.patch.085ed8b6f813@nixpkgs.nixlore.dev>
In-Reply-To: <549682@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682/commits/085ed8b6f8133871aae1e4f07cd2896df5572f10
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimmory/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
index 8ba1fb4158be..4b179b6b282c 100644
--- a/pkgs/by-name/gr/grimmory/package.nix
+++ b/pkgs/by-name/gr/grimmory/package.nix
@@ -157,8 +157,6 @@ stdenv.mkDerivation (finalAttrs: {
     $(nix-build -A grimmory.mitmCache.updateScript --no-out-link)
   '';
 
-  passthru.src = src;
-
   passthru.tests = {
     inherit (nixosTests) grimmory;
   };
