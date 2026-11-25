From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.acrcssc: relax croniter and oras dependencies
Date: Wed, 25 Nov 2026 17:48:08 +0000
Message-ID: <593183.patch.217996b8dfe0@nixpkgs.nixlore.dev>
In-Reply-To: <593183@nixpkgs.nixlore.dev>
References: <593183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593183/commits/217996b8dfe01cd60c8f98bc151d02ca535cbddd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 9a40b27e3bb349acae7b476bd75b0a5179f92142)
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index b0bc787999af..ecca6cc32ebc 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -24,6 +24,10 @@
       croniter
       oras
     ];
+    pythonRelaxDeps = [
+      "croniter"
+      "oras"
+    ];
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
