From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cz-cli: 4.3.0 -> 4.3.2
Date: Sun, 14 Jun 2026 22:33:45 +0000
Message-ID: <531804.patch.31fce501878a@nixpkgs.nixlore.dev>
In-Reply-To: <531804@nixpkgs.nixlore.dev>
References: <531804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531804/commits/31fce501878a57db0ea901f3ad5a097aa8d5c352
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cz/cz-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cz/cz-cli/package.nix b/pkgs/by-name/cz/cz-cli/package.nix
index e770612ae945..093cd92ae09e 100644
--- a/pkgs/by-name/cz/cz-cli/package.nix
+++ b/pkgs/by-name/cz/cz-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "cz-cli";
-  version = "4.3.0";
+  version = "4.3.2";
 
   src = fetchFromGitHub {
     owner = "commitizen";
     repo = "cz-cli";
     tag = "v${version}";
-    hash = "sha256-4kyGxidE8dzkHL0oPv/XxDxQ3qlEE6TKSgj+1g9uvJM=";
+    hash = "sha256-+MBFO3sisxV/4iddZTsfJW8QARZ+JlWK5ao3KNJ3zSA=";
   };
 
-  npmDepsHash = "sha256-zQ0T/1khnn+CXm/3yc9nANL0ROEEE03U5fV57btEmPg=";
+  npmDepsHash = "sha256-6UpTaMqd7T17gx4yJowcWJMgKmFeq2r2yckrx1OpTCc=";
 
   meta = {
     description = "Commitizen command line utility";
