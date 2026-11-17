From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.redhat: 680 -> 683
Date: Tue, 17 Nov 2026 06:55:03 +0000
Message-ID: <589361.patch.df22658f4037@nixpkgs.nixlore.dev>
In-Reply-To: <589361@nixpkgs.nixlore.dev>
References: <589361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589361/commits/df22658f4037629caa546729082cfca399c74507
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 0f77e788f1c5..803caebfb11d 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -142,12 +142,12 @@ in
 
   redhat = buildStyle rec {
     name = "RedHat";
-    version = "680";
+    version = "683";
     src = fetchFromGitHub {
       owner = "redhat-documentation";
       repo = "vale-at-red-hat";
       rev = "v${version}";
-      hash = "sha256-1n/hKmNRxSpKFNBSnXdtcgxzu4A+ZF4cIP+6qCVewYo=";
+      hash = "sha256-eIcqytLoU9iCsn7PAtf/Y44Ut2gdQVgDcMePThYPLDE=";
     };
     stylePath = ".vale/styles/RedHat";
     meta = {
