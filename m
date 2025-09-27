From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mir: 2.22.1 -> 2.22.2
Date: Sat, 27 Sep 2025 10:25:16 +0000
Message-ID: <446608.patch.1b51260d359d@nixpkgs.nixlore.dev>
In-Reply-To: <446608@nixpkgs.nixlore.dev>
References: <446608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446608/commits/1b51260d359dcc8a520e5ef97c8aacacbc29ee6d
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/canonical/mir/releases/tag/v2.22.2
---
 pkgs/servers/mir/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index 6c521e671de7..afbe51c40186 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -5,8 +5,8 @@ let
 in
 {
   mir = common {
-    version = "2.22.1";
-    hash = "sha256-NESLpKedoI+WjnwmtmdTvqo+mbCopb2wCA5J4t49YSk=";
+    version = "2.22.2";
+    hash = "sha256-AZUdj/ctBeBa3BUnmaC6NdyCO0XXBx5xMG7zPoh6ARc=";
   };
 
   mir_2_15 = common {
