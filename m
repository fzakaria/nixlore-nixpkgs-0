From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.linkify-it-py: adopt
Date: Fri, 04 Dec 2026 11:45:20 +0000
Message-ID: <597473.patch.b645c1689402@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/b645c1689402935159560b3a6351d05cab0303e4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114520.26gkwKI980m4ytd8oXyE9409Pc36FnKrKVFpRhpPTmg@z>

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
(cherry picked from commit 8d87693c7477f543e2f4882013b3c26233b4c1f5)
---
 pkgs/development/python-modules/linkify-it-py/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/linkify-it-py/default.nix b/pkgs/development/python-modules/linkify-it-py/default.nix
index 5ea6a6faa2c9..c2b2beb72b57 100644
--- a/pkgs/development/python-modules/linkify-it-py/default.nix
+++ b/pkgs/development/python-modules/linkify-it-py/default.nix
@@ -33,6 +33,6 @@ buildPythonPackage (finalAttrs: {
     description = "Links recognition library with full unicode support";
     homepage = "https://github.com/tsutsu3/linkify-it-py";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ colinxu2020 ];
   };
 })
