From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] varnish60: 6.0.16 -> 6.0.17
Date: Fri, 20 Mar 2026 11:23:02 +0000
Message-ID: <501597.patch.84f04dbd3299@nixpkgs.nixlore.dev>
In-Reply-To: <501597@nixpkgs.nixlore.dev>
References: <501597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501597/commits/84f04dbd32996711bb98dd3c2929275522012705
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes VSV00018

(cherry picked from commit 0ab20072e11449a0ecfcbfda342cc13bf40d2b28)
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 8c0c71cd16fe..1faf059c808a 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -109,8 +109,8 @@ in
 {
   # EOL (LTS) TBA
   varnish60 = common {
-    version = "6.0.16";
-    hash = "sha256-ZVJxDHp9LburwlJ1LCR5CKPRaSbNixiEch/l3ZP0QyQ=";
+    version = "6.0.17";
+    hash = "sha256-CVmHd1hCDFE/WIZqjc1TfX1O2RqFetdNSO4ihmXoL5k=";
   };
   # EOL 2026-03-15
   varnish77 = common {
