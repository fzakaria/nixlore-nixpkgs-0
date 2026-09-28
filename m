From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib: fix typos in license operators' doc-comments
Date: Mon, 28 Sep 2026 23:14:05 +0000
Message-ID: <568049.patch.65197661cdfd@nixpkgs.nixlore.dev>
In-Reply-To: <568049@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049/commits/65197661cdfd56457e039a94f5f03e611c4e4bed
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/operators.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/lib/licenses/operators.nix b/lib/licenses/operators.nix
index b5326473b6da..c4ced48c748f 100644
--- a/lib/licenses/operators.nix
+++ b/lib/licenses/operators.nix
@@ -30,8 +30,8 @@
   };
 
   /**
-     Create a compound licenses where the user needs to follow both licenses,
-     eqivialent of spdx `and` modifier.
+     Create a compound license where the user needs to follow both licenses,
+     equivalent to the SPDX `AND` modifier.
 
     # Inputs
 
@@ -60,8 +60,8 @@
   };
 
   /**
-     Create a licenses exception where a license has a license exception,
-     eqivialent of spdx `with` modifier.
+     Create a license in which an exception has been applied,
+     equivalent to the SPDX `WITH` modifier.
 
     # Inputs
 
@@ -94,7 +94,9 @@
 
   /**
      Create a licenses which can be upgraded to any later version of itself,
-     eqivialent of spdx `+` modifier
+     equivalent to the SPDX `+` modifier.
+     For GPL licenses, do not use the PLUS modifier: use the "-or-later"
+     license (ex. `lib.licenses.gpl3Plus`).
 
     # Inputs
 
