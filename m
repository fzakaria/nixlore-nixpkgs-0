From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.redhat: 683 -> 688
Date: Sat, 28 Nov 2026 22:00:23 +0000
Message-ID: <594738.patch.9745d3fc5a52@nixpkgs.nixlore.dev>
In-Reply-To: <594738@nixpkgs.nixlore.dev>
References: <594738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594738/commits/9745d3fc5a52aed93bb7cb145b63209ee4290331
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 999afda83b8f..2a1858c48a35 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -142,12 +142,12 @@ in
 
   redhat = buildStyle rec {
     name = "RedHat";
-    version = "683";
+    version = "688";
     src = fetchFromGitHub {
       owner = "redhat-documentation";
       repo = "vale-at-red-hat";
       rev = "v${version}";
-      hash = "sha256-eIcqytLoU9iCsn7PAtf/Y44Ut2gdQVgDcMePThYPLDE=";
+      hash = "sha256-JxndhxuUZdx93AxxqIIJRki/QiTiPooaGntDTVWwc/Q=";
     };
     stylePath = ".vale/styles/RedHat";
     meta = {
