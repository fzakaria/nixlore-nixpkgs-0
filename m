From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] npingler: unstable-2025-08-24 -> unstable-2025-08-26
Date: Tue, 26 Aug 2025 22:58:44 +0000
Message-ID: <437320.patch.a445cc0f3f3c@nixpkgs.nixlore.dev>
In-Reply-To: <437320@nixpkgs.nixlore.dev>
References: <437320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437320/commits/a445cc0f3f3c63104feb75f3ac2209a608a5dd52
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Generate `man` pages: https://github.com/9999years/npingler/pull/29
- Generate shell completions: https://github.com/9999years/npingler/pull/28
---
 pkgs/by-name/np/npingler/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/np/npingler/package.nix b/pkgs/by-name/np/npingler/package.nix
index 443cf4f50b7c..5965492a9989 100644
--- a/pkgs/by-name/np/npingler/package.nix
+++ b/pkgs/by-name/np/npingler/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "npingler";
-  version = "unstable-2025-08-24";
+  version = "unstable-2025-08-26";
 
   src = fetchFromGitHub {
     owner = "9999years";
     repo = "npingler";
-    rev = "b897098be1df890b669dc734edcb10bf8fc798cb";
-    hash = "sha256-mMwfonIP8fnJDNdl9ANhLmYlM8tPLtBCWNIPSRBT/D4=";
+    rev = "13781b1ee6a141dfebdaa4d885e153e1147a2312";
+    hash = "sha256-cWWzXsxvsETm3+91PuRnR27hSZZWVKnWU3YiTvB+t6A=";
   };
 
-  cargoHash = "sha256-VhMpgrNy0NauwBSCR+5vjod9H216HPC+rdQUIFVjnRg=";
+  cargoHash = "sha256-71uqdWsXBd6qsplwI3cA2TxXoj6JOThEHxnv9u6iraQ=";
 
   meta = {
     description = "Nix profile manager for use with npins";
