From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] splayer: add x-scheme-handler/orpheus to desktop file
Date: Sun, 28 Dec 2025 12:46:28 +0000
Message-ID: <474792.patch.79c2294f1420@nixpkgs.nixlore.dev>
In-Reply-To: <474792@nixpkgs.nixlore.dev>
References: <474792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474792/commits/79c2294f14203a86307c1f25dd90cc5683b873a9
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/splayer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/splayer/package.nix b/pkgs/by-name/sp/splayer/package.nix
index 298ac71f86d6..6add11f7cd82 100644
--- a/pkgs/by-name/sp/splayer/package.nix
+++ b/pkgs/by-name/sp/splayer/package.nix
@@ -99,6 +99,8 @@ stdenv.mkDerivation (finalAttrs: {
         "Audio"
         "Music"
       ];
+      mimeTypes = [ "x-scheme-handler/orpheus" ];
+      extraConfig.X-KDE-Protocols = "orpheus";
     })
   ];
 
