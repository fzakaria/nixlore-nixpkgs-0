From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.redhat: 677 -> 678
Date: Fri, 11 Sep 2026 06:11:09 +0000
Message-ID: <562158.patch.161a9ae7b3a1@nixpkgs.nixlore.dev>
In-Reply-To: <562158@nixpkgs.nixlore.dev>
References: <562158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562158/commits/161a9ae7b3a12c1350ff27f7073726763df5b4a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 539aa040b22a..62c14a920cb2 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -142,12 +142,12 @@ in
 
   redhat = buildStyle rec {
     name = "RedHat";
-    version = "677";
+    version = "678";
     src = fetchFromGitHub {
       owner = "redhat-documentation";
       repo = "vale-at-red-hat";
       rev = "v${version}";
-      hash = "sha256-0+PJtTNU1pt/CVWcSelDJMgIrWoxauiFfgoXTxIhwMU=";
+      hash = "sha256-dz99EAuzlECsJEt62Ej7BEjDrRbgwztG7HONvPu6LEE=";
     };
     stylePath = ".vale/styles/RedHat";
     meta = {
