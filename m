From: "evolve" <evolve@imp-network.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_yaziPlugins.relative-motions:_0-unstable-2025-07-09?= =?utf-8?q?_=E2=86=92_0-unstable-2026-04-05?=
Date: Fri, 27 Nov 2026 22:05:43 +0000
Message-ID: <594356.patch.a662d33bede9@nixpkgs.nixlore.dev>
In-Reply-To: <594356@nixpkgs.nixlore.dev>
References: <594356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594356/commits/a662d33bede969825955f61bbb72c90a120aabdf
X-GitHub-Login: e-v-o-l-v-e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved from dedukun/relative-motions.yazi to jormala/relative-motions.yazi because the owner didn't merge the PR.
---
 .../ya/yazi/plugins/relative-motions/default.nix       | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix b/pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix
index b426adadeb74..58312d322a9c 100644
--- a/pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix
@@ -5,18 +5,18 @@
 }:
 mkYaziPlugin {
   pname = "relative-motions.yazi";
-  version = "0-unstable-2025-07-09";
+  version = "0-unstable-2026-04-05";
 
   src = fetchFromGitHub {
-    owner = "dedukun";
+    owner = "jormala";
     repo = "relative-motions.yazi";
-    rev = "a603d9ea924dfc0610bcf9d3129e7cba605d4501";
-    hash = "sha256-9i6x/VxGOA3bB3FPieB7mQ1zGaMK5wnMhYqsq4CvaM4=";
+    rev = "d4f2003b90a6129847e17107df76ba43091c7755";
+    hash = "sha256-lyzwbs1u4qXuIamE31QAD6e22RPJxROs7Q/tuTkz12Q=";
   };
 
   meta = {
     description = "Yazi plugin based about vim motions";
-    homepage = "https://github.com/dedukun/relative-motions.yazi";
+    homepage = "https://github.com/jormala/relative-motions.yazi";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ khaneliman ];
   };
