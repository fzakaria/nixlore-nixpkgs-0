From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pleroma: set VIX_COMPILATION_MODE via env
Date: Fri, 28 Aug 2026 18:58:23 +0000
Message-ID: <557472.patch.75d21464320c@nixpkgs.nixlore.dev>
In-Reply-To: <557472@nixpkgs.nixlore.dev>
References: <557472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557472/commits/75d21464320cd0d63e0ee548202f763ef68efec9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/pl/pleroma/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/pleroma/package.nix b/pkgs/by-name/pl/pleroma/package.nix
index ec5bee8c14ed..5c7bc838f78b 100644
--- a/pkgs/by-name/pl/pleroma/package.nix
+++ b/pkgs/by-name/pl/pleroma/package.nix
@@ -158,7 +158,7 @@ beamPackages.mixRelease rec {
           vips
           glib.dev
         ];
-        VIX_COMPILATION_MODE = "PLATFORM_PROVIDED_LIBVIPS";
+        env.VIX_COMPILATION_MODE = "PLATFORM_PROVIDED_LIBVIPS";
       };
 
       # This needs a different version (1.0.14 -> 1.0.18) to build properly with
