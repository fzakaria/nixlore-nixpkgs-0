From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.beets-filetote: remove unused pytest argument
Date: Fri, 17 Jul 2026 11:30:54 +0000
Message-ID: <542921.patch.e1d267aa7565@nixpkgs.nixlore.dev>
In-Reply-To: <542921@nixpkgs.nixlore.dev>
References: <542921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542921/commits/e1d267aa7565c3f0f1bfcf808685df5344690171
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc081a146c5e78a621812fd60fbb8562b797abf4)
---
 pkgs/development/python-modules/beets-filetote/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
index 3c27dfc65263..2b8da77ec948 100644
--- a/pkgs/development/python-modules/beets-filetote/default.nix
+++ b/pkgs/development/python-modules/beets-filetote/default.nix
@@ -13,7 +13,6 @@
   pytestCheckHook,
   beets-audible,
   mediafile,
-  pytest,
   reflink,
   toml,
   typeguard,
