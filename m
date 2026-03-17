From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: deprecate 'lib.types.types'
Date: Tue, 17 Mar 2026 11:21:43 +0000
Message-ID: <500702.patch.c0906074a15b@nixpkgs.nixlore.dev>
In-Reply-To: <500702@nixpkgs.nixlore.dev>
References: <500702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500702/commits/c0906074a15b177ec2807601d2bd194204ca61b8
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 4a859694a6e8..919636e47620 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1737,5 +1737,5 @@ rec {
 
   # TODO: Migrate usage of lib.types.types in nixpkgs
   # Then add a deprecation warning
-  types = lib.types;
+  types = lib.warn "`lib.types.types` will be deprecated after 26.05. Use `lib.types` instead" lib.types;
 }
