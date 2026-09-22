From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-llvm: 7.1.0 -> 7.1.1
Date: Tue, 22 Sep 2026 08:46:19 +0000
Message-ID: <565783.patch.c01fafd5bd38@nixpkgs.nixlore.dev>
In-Reply-To: <565783@nixpkgs.nixlore.dev>
References: <565783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565783/commits/c01fafd5bd387e6998c78a9616b6dd5f3d735f3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-llvm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
index cfbf5d932b9e..babdca5d404e 100644
--- a/pkgs/by-name/in/intel-llvm/package.nix
+++ b/pkgs/by-name/in/intel-llvm/package.nix
@@ -49,19 +49,19 @@ let
 
     llvmMajorVersion = "22";
 
-    version = "7.1.0";
+    version = "7.1.1";
 
     src = fetchFromGitHub {
       owner = "intel";
       repo = "llvm";
       tag = "v${self.version}";
-      hash = "sha256-dz/3oOzumEBq3FQgsPoxMLv4rxnw09orpbuc7kyvn6s=";
+      hash = "sha256-XVfLWx7lsjS1m+w/T2x0kGg2k51r7jCmKX2ZcR2aAHg=";
     };
 
     # The commit date of the release tag above, kept in sync by `updateScript`.
     # If you override src, you'll probably also want to override this,
     # as some packages check for this date to decide what features the compiler supports.
-    commitDate = "20260831";
+    commitDate = "20260915";
 
     vc-intrinsics-src = fetchFromGitHub {
       owner = "intel";
