From: "Bohdan Tkachenko" <bohdan@tkachenko.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-hub: fix startupWMClass
Date: Sun, 11 Oct 2026 12:02:42 +0000
Message-ID: <572784.patch.4c9a1eef82fa@nixpkgs.nixlore.dev>
In-Reply-To: <572784@nixpkgs.nixlore.dev>
References: <572784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572784/commits/4c9a1eef82fa324ef3f506555f1647fba99d3137
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match lowercase window class ("antigravity") on Linux.

Assisted-by: Antigravity
---
 pkgs/by-name/an/antigravity-hub/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
index 83f6f7d263de..0c625135d021 100644
--- a/pkgs/by-name/an/antigravity-hub/package.nix
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
       icon = "antigravity";
       categories = [ "Development" ];
       mimeTypes = [ "x-scheme-handler/antigravity" ];
-      startupWMClass = "Antigravity";
+      startupWMClass = "antigravity";
     })
   ];
 
