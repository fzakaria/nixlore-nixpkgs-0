From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs31: 31.0.91 -> 31.1-rc1
Date: Mon, 17 Aug 2026 18:58:07 +0000
Message-ID: <553685.patch.9ce724a78588@nixpkgs.nixlore.dev>
In-Reply-To: <553685@nixpkgs.nixlore.dev>
References: <553685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553685/commits/9ce724a78588dbd11bded38da2a2da31f36fae44
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.gnu.org/archive/html/emacs-devel/2026-08/msg00599.html

Also, dropped patch already included¹ with the new release.

¹: https://eshelyaron.com/posts/2026-08-06-emacs-arbitrary-code-execution-returns.html
---
 pkgs/applications/editors/emacs/sources.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 91e33d256820..53433ce31e37 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -107,17 +107,10 @@ in
 {
   emacs31 = import ./make-emacs.nix (mkArgs {
     pname = "emacs";
-    version = "31.0.91";
+    version = "31.1-rc1";
     variant = "mainline";
-    rev = "emacs-31.0.91";
-    hash = "sha256-3nvCiLiEtII1C57CLfDIbVqhiwadYViF9Nv32yDtLIQ=";
-    patches = fetchpatch: [
-      (fetchpatch {
-        name = "nullify-read-symbol-shorthands-around-risky-intern-calls-80574.patch";
-        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=8466eb44991707d128110bdc549fad14c8e1d61e";
-        hash = "sha256-SyRCay2MahCJovtzBHA9M1H9hXhtD5IG3ZFSEUwaWlg=";
-      })
-    ];
+    rev = "emacs-31.1-rc1";
+    hash = "sha256-ZNCYFfMA2f14p57g/LdG6YK7nwUio8fdXmllkChMOSc=";
   });
 
   emacs30 = import ./make-emacs.nix (mkArgs {
