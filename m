From: "Elias Hanelt" <eliash@beecorp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] cadence-allegro-free: add maintainer (beeelias)
Date: Fri, 22 May 2026 00:46:00 +0000
Message-ID: <522856.patch.f0b8641d87b3@nixpkgs.nixlore.dev>
In-Reply-To: <522856@nixpkgs.nixlore.dev>
References: <522856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522856/commits/f0b8641d87b3864791d179754da0f4a39ed105fb
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                  | 6 ++++++
 pkgs/by-name/ca/cadence-allegro-free/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9dbde11fb72a..7852a84bde1f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3206,6 +3206,12 @@
     github = "beeb";
     githubId = 703631;
   };
+  beeelias = {
+    name = "Elias Hanelt";
+    email = "elias.hanelt@gmail.com";
+    github = "beeelias";
+    githubId = 236911673;
+  };
   bellackn = {
     name = "Nico Bellack";
     email = "blcknc@pm.me";
diff --git a/pkgs/by-name/ca/cadence-allegro-free/package.nix b/pkgs/by-name/ca/cadence-allegro-free/package.nix
index 908c28b49ce4..a780a4cf9745 100644
--- a/pkgs/by-name/ca/cadence-allegro-free/package.nix
+++ b/pkgs/by-name/ca/cadence-allegro-free/package.nix
@@ -171,6 +171,7 @@ symlinkJoin {
     homepage = "https://www.cadence.com/en_US/home/tools/pcb-design-and-analysis/allegro-downloads-start.html";
     license = lib.licenses.unfree;
     mainProgram = "allegro-run";
+    maintainers = with lib.maintainers; [ beeelias ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
