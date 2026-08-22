From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-llvm: 7.0.0 -> 7.0.1
Date: Sat, 22 Aug 2026 10:49:04 +0000
Message-ID: <555358.patch.602266f7a1f7@nixpkgs.nixlore.dev>
In-Reply-To: <555358@nixpkgs.nixlore.dev>
References: <555358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555358/commits/602266f7a1f714016dd32fd39e993957b28045fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-llvm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
index 055a29438543..f3359a4ab770 100644
--- a/pkgs/by-name/in/intel-llvm/package.nix
+++ b/pkgs/by-name/in/intel-llvm/package.nix
@@ -49,19 +49,19 @@ let
 
     llvmMajorVersion = "22";
 
-    version = "7.0.0";
+    version = "7.0.1";
 
     src = fetchFromGitHub {
       owner = "intel";
       repo = "llvm";
       tag = "v${self.version}";
-      hash = "sha256-l4InHzR/W6Gihoxt9CjEREyB9LDIDQggskzFIPIS2bA=";
+      hash = "sha256-O925Qe+XpwtNqlAIGVkUjcjo7zS4iRp7qatBczDpdn0=";
     };
 
     # The commit date of the release tag above, kept in sync by `updateScript`.
     # If you override src, you'll probably also want to override this,
     # as some packages check for this date to decide what features the compiler supports.
-    commitDate = "20260713";
+    commitDate = "20260821";
 
     vc-intrinsics-src = fetchFromGitHub {
       owner = "intel";
