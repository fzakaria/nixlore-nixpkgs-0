From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2026-05-23 -> 0-unstable-2026-06-11
Date: Thu, 11 Jun 2026 19:23:32 +0000
Message-ID: <530828.patch.ff20b514bd9e@nixpkgs.nixlore.dev>
In-Reply-To: <530828@nixpkgs.nixlore.dev>
References: <530828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530828/commits/ff20b514bd9e29b2805ef2e991354ae8440e03a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index d8b9b9d7da57..b18b09f1d591 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -8,12 +8,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2026-05-23";
+  version = "0-unstable-2026-06-11";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "d497a446eb9335623904006cbe5f4ac7308a7a80";
-    hash = "sha256-gS90dc6NGNJnuvQ7CAcM5DhGWqjrp0Ox59tHzQPj9R0=";
+    rev = "765dae9f61827033d62eb8cbd5ac1f8883e09d07";
+    hash = "sha256-L8j0qKKhTTe9YuDB63ZGYwXEG8aXUw0oNDtkBuAALIA=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
