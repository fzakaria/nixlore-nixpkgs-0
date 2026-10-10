From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.pure: 4.19.0 -> 4.19.4
Date: Sat, 10 Oct 2026 00:52:28 +0000
Message-ID: <572298.patch.bcc3bbcd4baa@nixpkgs.nixlore.dev>
In-Reply-To: <572298@nixpkgs.nixlore.dev>
References: <572298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572298/commits/bcc3bbcd4baa95c6516b4cd47e24d2886a905d34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/pure.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
index 3411061391af..11c48da29dd3 100644
--- a/pkgs/shells/fish/plugins/pure.nix
+++ b/pkgs/shells/fish/plugins/pure.nix
@@ -8,13 +8,13 @@
 }:
 buildFishPlugin (finalAttrs: {
   pname = "pure";
-  version = "4.19.0";
+  version = "4.19.4";
 
   src = fetchFromGitHub {
     owner = "pure-fish";
     repo = "pure";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8rxCmKu1pvBMm+/Ski7q3ikNnnX3gAqQ0jo0f2mIXrI=";
+    hash = "sha256-gGRmQSSP8PkCtiov2x4qHDlPEVw3ksvO/za41DZY3+A=";
   };
 
   nativeCheckInputs = [ git ];
