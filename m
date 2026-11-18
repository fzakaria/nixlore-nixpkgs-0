From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.quick-notes: 1.0.0 -> 1.3.3
Date: Wed, 18 Nov 2026 07:33:31 +0000
Message-ID: <589792.patch.894bdfdd3c8d@nixpkgs.nixlore.dev>
In-Reply-To: <589792@nixpkgs.nixlore.dev>
References: <589792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589792/commits/894bdfdd3c8d5d42db96f597afa71571421f281e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..9221034921ae 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -210,10 +210,10 @@ in
   });
   quick-notes = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-quick-notes";
-    version = "1.0.0";
+    version = "1.3.3";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/quick-notes/${finalAttrs.version}";
-      hash = "sha256-Hh9tTuL0OGSxZWUj2seYD6038ny1DubInpSdtAntOgU=";
+      hash = "sha256-a0tiHnkj+Qi/wOlYZwYwRuIc5BOFto+xTDvUKSnDTd0=";
       extension = "zip";
       stripRoot = false;
     };
