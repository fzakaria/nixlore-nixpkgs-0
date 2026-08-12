From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.redhat: 673 -> 675
Date: Wed, 12 Aug 2026 11:34:01 +0000
Message-ID: <551839.patch.d1f2e8b55676@nixpkgs.nixlore.dev>
In-Reply-To: <551839@nixpkgs.nixlore.dev>
References: <551839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551839/commits/d1f2e8b5567692db4c548890a17a249cea3a7f45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 16c24db8d194..44fe42b66386 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -142,12 +142,12 @@ in
 
   redhat = buildStyle rec {
     name = "RedHat";
-    version = "673";
+    version = "675";
     src = fetchFromGitHub {
       owner = "redhat-documentation";
       repo = "vale-at-red-hat";
       rev = "v${version}";
-      hash = "sha256-/Yv4bzyZiSVDaEe7pYqdSJI6DPh4A4p/0Vh2bTXc0U4=";
+      hash = "sha256-9al8xLbj/0fxidM1BOoSuFPOwayk47CStjjPh4611Yg=";
     };
     stylePath = ".vale/styles/RedHat";
     meta = {
