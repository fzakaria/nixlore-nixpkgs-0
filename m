From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mir: 2.22.0 -> 2.22.1
Date: Tue, 16 Sep 2025 14:47:36 +0000
Message-ID: <443461.patch.50a8e2a474b4@nixpkgs.nixlore.dev>
In-Reply-To: <443461@nixpkgs.nixlore.dev>
References: <443461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443461/commits/50a8e2a474b4291fda4ae786b4da825822d28d10
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/canonical/mir/releases/tag/v2.22.1
---
 pkgs/servers/mir/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index ef46416f1d7f..6c521e671de7 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -5,8 +5,8 @@ let
 in
 {
   mir = common {
-    version = "2.22.0";
-    hash = "sha256-46FxyS4Anm1id63GUUCzn9ubTQIvs1+HrXKgZki6fQw=";
+    version = "2.22.1";
+    hash = "sha256-NESLpKedoI+WjnwmtmdTvqo+mbCopb2wCA5J4t49YSk=";
   };
 
   mir_2_15 = common {
