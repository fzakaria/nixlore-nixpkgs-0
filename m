From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfcpu: 0.16.3 -> 0.16.4
Date: Mon, 02 Nov 2026 22:35:33 +0000
Message-ID: <582440.patch.c911154adbfe@nixpkgs.nixlore.dev>
In-Reply-To: <582440@nixpkgs.nixlore.dev>
References: <582440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582440/commits/c911154adbfe77ebfc5939aa621020764397dd02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfcpu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfcpu/package.nix b/pkgs/by-name/pd/pdfcpu/package.nix
index 8ae8eb161bd3..66815af2a33b 100644
--- a/pkgs/by-name/pd/pdfcpu/package.nix
+++ b/pkgs/by-name/pd/pdfcpu/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "pdfcpu";
-  version = "0.16.3";
+  version = "0.16.4";
 
   src = fetchFromGitHub {
     owner = "pdfcpu";
     repo = "pdfcpu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-koeaBhvM7X9/cuLnWg9fiyJH6ZTBNu3g24D6ZK/SuM8=";
+    hash = "sha256-mV4oFT/iKCcZyqo+k+NCPdsTzfzSueMWCgBcl1xsxQY=";
     # Apparently upstream requires that the compiled executable will know the
     # commit hash and the date of the commit. This information is also presented
     # in the output of `pdfcpu version` which we use as a sanity check in the
