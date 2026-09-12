From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-llvm: 7.0.1 -> 7.1.0
Date: Sat, 12 Sep 2026 09:03:08 +0000
Message-ID: <562533.patch.bb9604e65ad1@nixpkgs.nixlore.dev>
In-Reply-To: <562533@nixpkgs.nixlore.dev>
References: <562533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562533/commits/bb9604e65ad1d04c2978325610ba615cf43e8eee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-llvm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
index f3359a4ab770..cfbf5d932b9e 100644
--- a/pkgs/by-name/in/intel-llvm/package.nix
+++ b/pkgs/by-name/in/intel-llvm/package.nix
@@ -49,19 +49,19 @@ let
 
     llvmMajorVersion = "22";
 
-    version = "7.0.1";
+    version = "7.1.0";
 
     src = fetchFromGitHub {
       owner = "intel";
       repo = "llvm";
       tag = "v${self.version}";
-      hash = "sha256-O925Qe+XpwtNqlAIGVkUjcjo7zS4iRp7qatBczDpdn0=";
+      hash = "sha256-dz/3oOzumEBq3FQgsPoxMLv4rxnw09orpbuc7kyvn6s=";
     };
 
     # The commit date of the release tag above, kept in sync by `updateScript`.
     # If you override src, you'll probably also want to override this,
     # as some packages check for this date to decide what features the compiler supports.
-    commitDate = "20260821";
+    commitDate = "20260831";
 
     vc-intrinsics-src = fetchFromGitHub {
       owner = "intel";
