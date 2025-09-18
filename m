From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varnish60: 6.0.15 -> 6.0.16
Date: Thu, 18 Sep 2025 11:34:54 +0000
Message-ID: <444004.patch.6c20082dcbca@nixpkgs.nixlore.dev>
In-Reply-To: <444004@nixpkgs.nixlore.dev>
References: <444004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444004/commits/6c20082dcbca930817bae138bd4851982f669caa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://varnish-cache.org/releases/rel6.0.16.html
(cherry picked from commit c5509c1053d6d7beb444378f593fedbb35331c59)
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 5dbe1178f348..c5eee6058f05 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -90,8 +90,8 @@ in
 {
   # EOL (LTS) TBA
   varnish60 = common {
-    version = "6.0.15";
-    hash = "sha256-VV0G10Glo+svBju+3G8gmRMF3w4nz8oj6X1v/28q5qw=";
+    version = "6.0.16";
+    hash = "sha256-ZVJxDHp9LburwlJ1LCR5CKPRaSbNixiEch/l3ZP0QyQ=";
   };
   # EOL 2026-03-15
   varnish77 = common {
