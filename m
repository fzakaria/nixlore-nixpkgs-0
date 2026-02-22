From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] splayer: add x-scheme-handler/orpheus to desktop file
Date: Sun, 22 Feb 2026 03:18:38 +0000
Message-ID: <492927.patch.1b6c11b26566@nixpkgs.nixlore.dev>
In-Reply-To: <492927@nixpkgs.nixlore.dev>
References: <492927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492927/commits/1b6c11b26566e03b8faf56394b7f64a61ad891eb
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79c2294f14203a86307c1f25dd90cc5683b873a9)
---
 pkgs/by-name/sp/splayer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/splayer/package.nix b/pkgs/by-name/sp/splayer/package.nix
index 7f3544433b42..5f473ce8ea42 100644
--- a/pkgs/by-name/sp/splayer/package.nix
+++ b/pkgs/by-name/sp/splayer/package.nix
@@ -101,6 +101,8 @@ stdenv.mkDerivation (finalAttrs: {
         "Audio"
         "Music"
       ];
+      mimeTypes = [ "x-scheme-handler/orpheus" ];
+      extraConfig.X-KDE-Protocols = "orpheus";
     })
   ];
 
