From: "Thomas Bemme" <thomas.bemme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-unwrapped: 158.0.1-1 -> 159.0-1
Date: Thu, 29 Oct 2026 07:22:42 +0000
Message-ID: <580413.patch.57511af506ba@nixpkgs.nixlore.dev>
In-Reply-To: <580413@nixpkgs.nixlore.dev>
References: <580413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580413/commits/57511af506ba499546b921b6615eb43130ec8fff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb06ee15550bd2ddccf0ac45e051b99406c1dcc0)
---
 pkgs/by-name/li/librewolf-unwrapped/librewolf.nix |  4 ++--
 pkgs/by-name/li/librewolf-unwrapped/src.json      | 10 +++++-----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
index 964d30a227a9..fb0157c4bc35 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
@@ -35,10 +35,10 @@ rec {
       patch -p1 < ${source}/$patch_name
     done <${source}/assets/patches.txt
 
+    sed -i 's/8b28662ab15031496b495fa701f211aa336c119b99c25b522be6f396a1231891/c07441d4938b3331ea81162efc079a489c7c75c48f63b6d6741f699ab420de73/g' third_party/rust/glean-core/.cargo-checksum.json
     sed -i 's/ada8f059f0fa8a3a82315606318429d3a70200bbb2886d1a1bcaad2856a6303b/70a4a176b6494fce419e590180bc9c631945282ded0ab05bc1591bdd37b65093/g' third_party/rust/glean-core/.cargo-checksum.json
-    sed -i 's/1753c69b71ae24a9b339d98e9b71166740a15506cfc46245251eb63c0222568f/af3ae3d026bd2e26fd9cc7c710847ac4f853b0c899412ddc9ee7e0ef1027de87/g' third_party/rust/glean-core/.cargo-checksum.json
 
-    find . -type f -exec sed -i 's/follows_collection_enabled: false/follows_collection_enabled: true/g' {} +
+    find . -type f -name '*.yaml' -exec sed -i 's/follows_collection_enabled: false/follows_collection_enabled: true/g' {} +
 
     rm toolkit/components/ml/content/backends/OpenAIPipeline.mjs
     rm -rf toolkit/components/ml/vendor/openai
diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.json b/pkgs/by-name/li/librewolf-unwrapped/src.json
index 5d4d4734a7a5..0d6df59db1b5 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.json
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.json
@@ -1,11 +1,11 @@
 {
-  "packageVersion": "158.0.1-1",
+  "packageVersion": "159.0-1",
   "source": {
-    "rev": "158.0.1-1",
-    "hash": "sha256-QSLFfwPZNDdiufjTLiVMJr9rLCfQUMUIAYRD/hBHk9o="
+    "rev": "159.0-1",
+    "hash": "sha256-tU6Ibw7NjHMJK3i0taPj0BJHYnL1I+uze8dnzeHy9Ag="
   },
   "firefox": {
-    "version": "158.0.1",
-    "hash": "sha512-pcwWpj9LQ/Abwm4v6xLlTlKBrr3IF3XLwOjXfdXO76UFXnjSpq1UiVw5fUFNH6wT1J3fKAmfU0JppqFm3tr6Xg=="
+    "version": "159.0",
+    "hash": "sha512-ZpJB8/xnLYJA3cQVi2El5cJWa9ABOgqWo4dO4Xvw2bPZHIQuZTyzXqsJIYKc42YOnXlZALPDpUiM1gIPhaCqww=="
   }
 }
