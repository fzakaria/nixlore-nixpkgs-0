From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.redhat: 675 -> 677
Date: Mon, 31 Aug 2026 08:56:16 +0000
Message-ID: <558303.patch.2589cf12caf1@nixpkgs.nixlore.dev>
In-Reply-To: <558303@nixpkgs.nixlore.dev>
References: <558303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558303/commits/2589cf12caf1f2b94ca031cb3fce09e111990b4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 44fe42b66386..539aa040b22a 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -142,12 +142,12 @@ in
 
   redhat = buildStyle rec {
     name = "RedHat";
-    version = "675";
+    version = "677";
     src = fetchFromGitHub {
       owner = "redhat-documentation";
       repo = "vale-at-red-hat";
       rev = "v${version}";
-      hash = "sha256-9al8xLbj/0fxidM1BOoSuFPOwayk47CStjjPh4611Yg=";
+      hash = "sha256-0+PJtTNU1pt/CVWcSelDJMgIrWoxauiFfgoXTxIhwMU=";
     };
     stylePath = ".vale/styles/RedHat";
     meta = {
