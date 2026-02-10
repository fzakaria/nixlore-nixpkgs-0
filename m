From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.hydro: `0-unstable-2024-11-02` -> `0-unstable-2025-12-31`
Date: Tue, 10 Feb 2026 08:15:58 +0000
Message-ID: <488999.patch.5f7f61bc5f6b@nixpkgs.nixlore.dev>
In-Reply-To: <488999@nixpkgs.nixlore.dev>
References: <488999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488999/commits/5f7f61bc5f6b02ae720fb53e18f5406b6c25da3f
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/hydro.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/fish/plugins/hydro.nix b/pkgs/shells/fish/plugins/hydro.nix
index dc33038c5545..d9fbc2fec351 100644
--- a/pkgs/shells/fish/plugins/hydro.nix
+++ b/pkgs/shells/fish/plugins/hydro.nix
@@ -6,13 +6,13 @@
 
 buildFishPlugin {
   pname = "hydro";
-  version = "0-unstable-2024-11-02";
+  version = "0-unstable-2025-12-31";
 
   src = fetchFromGitHub {
     owner = "jorgebucaran";
     repo = "hydro";
-    rev = "9c93b89573bd722f766f2190a862ae55e728f6ba";
-    hash = "sha256-QYq4sU41/iKvDUczWLYRGqDQpVASF/+6brJJ8IxypjE=";
+    rev = "24bb2375e3cb29c71ab790c8cfe98b9069de80c3";
+    hash = "sha256-8ixve1ws80q5jNdKoooL25Lk7qopVitCMVTucW490fU=";
   };
 
   meta = {
