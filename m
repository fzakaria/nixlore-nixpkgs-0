From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pencil: Mark insecure due to EOL Electron
Date: Wed, 02 Sep 2026 20:26:46 +0000
Message-ID: <559276.patch.021c0629cc93@nixpkgs.nixlore.dev>
In-Reply-To: <559276@nixpkgs.nixlore.dev>
References: <559276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559276/commits/021c0629cc9390392f281a47853fa5864fc31008
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a2bb406835bde2d078dc3277f560c239099b8dc)
---
 pkgs/by-name/pe/pencil/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pe/pencil/package.nix b/pkgs/by-name/pe/pencil/package.nix
index 917bbaa7a9ed..b68c4797c766 100644
--- a/pkgs/by-name/pe/pencil/package.nix
+++ b/pkgs/by-name/pe/pencil/package.nix
@@ -146,5 +146,8 @@ stdenv.mkDerivation (finalAttrs: {
       mrVanDalo
     ];
     platforms = lib.platforms.linux;
+    knownVulnerabilities = [
+      "Uses Electron 6, EOL in May 2020 with many CVEs"
+    ];
   };
 })
