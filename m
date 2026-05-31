From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] livebook: add ngi team
Date: Sun, 31 May 2026 18:07:15 +0000
Message-ID: <526444.patch.cf27100ad816@nixpkgs.nixlore.dev>
In-Reply-To: <526444@nixpkgs.nixlore.dev>
References: <526444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526444/commits/cf27100ad816ccd9d433a28691d53bef20dd48fd
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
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
