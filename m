From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/47] rPackages.{automerge,libipldr}: fix build
Date: Tue, 07 Jul 2026 15:56:42 +0000
Message-ID: <539315.patch.9bc8a2ef6443@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/9bc8a2ef64432e0b4ac53cc61d12d4fec1725058
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 26b704e7fd2b..c58629fba1f6 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -555,6 +555,11 @@ let
       cargo
       rustc
     ];
+    automerge = with pkgs; [
+      cargo
+      cmake
+      rustc
+    ];
     awdb = with pkgs; [
       cargo
       rustc
@@ -710,6 +715,10 @@ let
       cmake
       pkg-config
     ];
+    libipldr = with pkgs; [
+      cargo
+      rustc
+    ];
     lnmixsurv = [ pkgs.gsl ]; # for gsl-config
     lpsymphony = with pkgs; [
       pkg-config
