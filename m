From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] ghc: 9.12.5-rc4 -> 9.12.5-rc5
Date: Sat, 21 Nov 2026 12:32:37 +0000
Message-ID: <591265.patch.fe1a5cd7016a@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/fe1a5cd7016a13a078a75f7824c18c5263bf1725
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/9.12.5.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.12.5.nix b/pkgs/development/compilers/ghc/9.12.5.nix
index a1cc0283ab8f..cd20b2e4b539 100644
--- a/pkgs/development/compilers/ghc/9.12.5.nix
+++ b/pkgs/development/compilers/ghc/9.12.5.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  version = "9.12.4.20261102";
-  url = "https://downloads.haskell.org/~ghc/9.12.5-rc4/ghc-9.12.4.20261102-src.tar.gz";
-  sha256 = "sha256-niaQvDc3SV+rjC0vZQ7zCzhS8XtjWcausVimopPjEeA";
+  version = "9.12.4.20261118";
+  url = "https://downloads.haskell.org/ghc/9.12.5-rc5/ghc-9.12.4.20261118-src.tar.xz";
+  sha256 = "571e87e2b367aeb9becc89a9b71054efae1698c12fc04119597c8431f10510b3";
 }
