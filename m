From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varnish77: 7.7.2 -> 7.7.3
Date: Sun, 24 Aug 2025 18:24:39 +0000
Message-ID: <436540.patch.18de86f824be@nixpkgs.nixlore.dev>
In-Reply-To: <436540@nixpkgs.nixlore.dev>
References: <436540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436540/commits/18de86f824bed301ff645142ff5d4c63126f3d50
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://varnish-cache.org/releases/rel7.7.3.html
(cherry picked from commit 349c2206cae116051892c2e56fbd5ff49939f25d)
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 72a3bc7d1919..5dbe1178f348 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -95,7 +95,7 @@ in
   };
   # EOL 2026-03-15
   varnish77 = common {
-    version = "7.7.2";
-    hash = "sha256-/ad1DhKBog6czMbGZkgdJDf6fA2BZZLIbk+3un/EZK0=";
+    version = "7.7.3";
+    hash = "sha256-6W7q/Ez+KlWO0vtU8eIr46PZlfRvjADaVF1YOq74AjY=";
   };
 }
