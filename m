From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varnish77: 7.7.2 -> 7.7.3
Date: Sat, 23 Aug 2025 09:56:00 +0000
Message-ID: <436144.patch.349c2206cae1@nixpkgs.nixlore.dev>
In-Reply-To: <436144@nixpkgs.nixlore.dev>
References: <436144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436144/commits/349c2206cae116051892c2e56fbd5ff49939f25d
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://varnish-cache.org/releases/rel7.7.3.html
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 719bbf9a20e8..ad5e6b3db6ed 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -114,7 +114,7 @@ in
   };
   # EOL 2026-03-15
   varnish77 = common {
-    version = "7.7.2";
-    hash = "sha256-/ad1DhKBog6czMbGZkgdJDf6fA2BZZLIbk+3un/EZK0=";
+    version = "7.7.3";
+    hash = "sha256-6W7q/Ez+KlWO0vtU8eIr46PZlfRvjADaVF1YOq74AjY=";
   };
 }
