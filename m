From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cataclysm-dda: 0.I-2026-06-11-1250 -> 0.I-1
Date: Tue, 20 Oct 2026 20:44:38 +0000
Message-ID: <576540.patch.038c7babe9f9@nixpkgs.nixlore.dev>
In-Reply-To: <576540@nixpkgs.nixlore.dev>
References: <576540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576540/commits/038c7babe9f9d29a0b681ae9de956851e155bdf7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch from the dated cdda-0.I-* branch tags to upstream's 0.I-1 release
tag (same commit as cdda-0.I-2026-09-19-2324). This also makes
meta.changelog resolve again, as the dated tags are prefixed with cdda-.

Changelog: https://github.com/CleverRaven/Cataclysm-DDA/blob/0.I-1/data/changelog.txt

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/games/cataclysm-dda/stable.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix
index 4e7aba8b518b..959ad7c37194 100644
--- a/pkgs/games/cataclysm-dda/stable.nix
+++ b/pkgs/games/cataclysm-dda/stable.nix
@@ -14,14 +14,14 @@ let
   };
 
   self = common.overrideAttrs (common: rec {
-    # 0.I is the latest stable release tag (https://github.com/CleverRaven/Cataclysm-DDA/releases/tag/0.I)
-    version = "0.I-2026-06-11-1250";
+    # 0.I-1 is the latest stable release (https://github.com/CleverRaven/Cataclysm-DDA/releases/tag/0.I-1)
+    version = "0.I-1";
 
     src = fetchFromGitHub {
       owner = "CleverRaven";
       repo = "Cataclysm-DDA";
-      tag = "cdda-${version}";
-      hash = "sha256-DpB9OlSpg0t4L1JdMMPeQC+cLd0zs/ZkCdXSFGWgRhA=";
+      tag = version;
+      hash = "sha256-FO9Gn6fbmz1jGAKIbpATnnu6C1zRFJbTlkJ5IytVpIA=";
     };
 
     patches = [
