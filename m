From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.hydro: 0-unstable-2025-12-31 -> 0-unstable-2026-02-24
Date: Fri, 26 Jun 2026 13:31:33 +0000
Message-ID: <535667.patch.7856aa990a75@nixpkgs.nixlore.dev>
In-Reply-To: <535667@nixpkgs.nixlore.dev>
References: <535667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535667/commits/7856aa990a7597abf9f39218e5b87d224519b9bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/hydro.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/fish/plugins/hydro.nix b/pkgs/shells/fish/plugins/hydro.nix
index 955fd3ce6c3c..11a956e4e001 100644
--- a/pkgs/shells/fish/plugins/hydro.nix
+++ b/pkgs/shells/fish/plugins/hydro.nix
@@ -7,13 +7,13 @@
 
 buildFishPlugin {
   pname = "hydro";
-  version = "0-unstable-2025-12-31";
+  version = "0-unstable-2026-02-24";
 
   src = fetchFromGitHub {
     owner = "jorgebucaran";
     repo = "hydro";
-    rev = "24bb2375e3cb29c71ab790c8cfe98b9069de80c3";
-    hash = "sha256-8ixve1ws80q5jNdKoooL25Lk7qopVitCMVTucW490fU=";
+    rev = "f130b55ee3eaf099eccf588e2a62e5447068d120";
+    hash = "sha256-Dfq974KpD1mtQKznIlkXfZfDnSF/4MfLTA18Ak0LADE=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
