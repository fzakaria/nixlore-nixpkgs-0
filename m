From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: add isPE
Date: Fri, 05 Dec 2025 17:43:51 +0000
Message-ID: <468181.patch.3dcf921c7b1c@nixpkgs.nixlore.dev>
In-Reply-To: <468181@nixpkgs.nixlore.dev>
References: <468181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468181/commits/3dcf921c7b1c45ee9b2d13c42893e7107ea7b982
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/inspect.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index ad6ff2b380a8..c1876093600d 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -437,6 +437,9 @@ rec {
     isMacho = {
       kernel.execFormat = execFormats.macho;
     };
+    isPE = {
+      kernel.execFormat = execFormats.pe;
+    };
   };
 
   # given two patterns, return a pattern which is their logical AND.
