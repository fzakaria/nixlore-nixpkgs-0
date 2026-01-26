From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mudlet: remove cpu from maintainers
Date: Mon, 26 Jan 2026 14:33:25 +0000
Message-ID: <484041.patch.24b677cbef66@nixpkgs.nixlore.dev>
In-Reply-To: <484041@nixpkgs.nixlore.dev>
References: <484041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484041/commits/24b677cbef6640311d84e0f2c954b636becdb830
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mudlet/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mu/mudlet/package.nix b/pkgs/by-name/mu/mudlet/package.nix
index 90cc8791a155..e7b7e0e26883 100644
--- a/pkgs/by-name/mu/mudlet/package.nix
+++ b/pkgs/by-name/mu/mudlet/package.nix
@@ -168,7 +168,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       wyvie
       pstn
-      cpu
       felixalbrigtsen
     ];
     platforms = with lib.platforms; linux ++ darwin;
