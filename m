From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bs-manager: remove unused nodejs_22 input
Date: Sun, 01 Nov 2026 21:44:47 +0000
Message-ID: <581959.patch.f697424f3eba@nixpkgs.nixlore.dev>
In-Reply-To: <581959@nixpkgs.nixlore.dev>
References: <581959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581959/commits/f697424f3ebac57430d46a3b6f412d5d979096be
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/bs/bs-manager/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
index 1302997b98e4..2613b4b75fab 100644
--- a/pkgs/by-name/bs/bs-manager/package.nix
+++ b/pkgs/by-name/bs/bs-manager/package.nix
@@ -8,7 +8,6 @@
   fetchNpmDeps,
   fetchFromGitHub,
   makeDesktopItem,
-  nodejs_22,
 
   autoPatchelfHook,
   copyDesktopItems,
