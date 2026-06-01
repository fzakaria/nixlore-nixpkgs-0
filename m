From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] livebook: add ngi team
Date: Mon, 01 Jun 2026 13:59:58 +0000
Message-ID: <526728.patch.5dd42aa55e30@nixpkgs.nixlore.dev>
In-Reply-To: <526728@nixpkgs.nixlore.dev>
References: <526728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526728/commits/5dd42aa55e30aa30d13dc557c86d49166e9bc8ad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit cf27100ad816ccd9d433a28691d53bef20dd48fd)
---
 pkgs/development/beam-modules/livebook/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/livebook/default.nix b/pkgs/development/beam-modules/livebook/default.nix
index 57beb218cef4..ec77a1344c3f 100644
--- a/pkgs/development/beam-modules/livebook/default.nix
+++ b/pkgs/development/beam-modules/livebook/default.nix
@@ -133,6 +133,9 @@ beamPackages.mixRelease rec {
       scvalex
     ];
     platforms = lib.platforms.unix;
-    teams = [ lib.teams.beam ];
+    teams = [
+      lib.teams.beam
+      lib.teams.ngi
+    ];
   };
 }
