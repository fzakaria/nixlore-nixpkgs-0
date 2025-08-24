From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npingler: unstable-2025-08-21 -> unstable-2025-08-24
Date: Sun, 24 Aug 2025 23:52:32 +0000
Message-ID: <436609.patch.c578e45f5da3@nixpkgs.nixlore.dev>
In-Reply-To: <436609@nixpkgs.nixlore.dev>
References: <436609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436609/commits/c578e45f5da3e2f861ca72c06bc5973d5ad231b2
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes a number of features and bugfixes, including:
- Improved profile path detection
- Improved logging
- `sudo` commands are not run when the're not needed
- Derivations can now be diffed with commands like `nix-diff` or `nvd`
- Args like `--verbose` or `--dry-run` can now be given in any position,
  including after subcommands
- You can now run `npingler build` to build a new profile without
  switching to it
---
 pkgs/by-name/np/npingler/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/np/npingler/package.nix b/pkgs/by-name/np/npingler/package.nix
index 6223a0eaac79..443cf4f50b7c 100644
--- a/pkgs/by-name/np/npingler/package.nix
+++ b/pkgs/by-name/np/npingler/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "npingler";
-  version = "unstable-2025-08-21";
+  version = "unstable-2025-08-24";
 
   src = fetchFromGitHub {
     owner = "9999years";
     repo = "npingler";
-    rev = "de47bb5c5c188ba3b36958c2284dbc6d24f2687f";
-    hash = "sha256-4Q8oG2iem9dgsTTEFfhyw2rPAxtXdGx+Uhb/9uAdUy4=";
+    rev = "b897098be1df890b669dc734edcb10bf8fc798cb";
+    hash = "sha256-mMwfonIP8fnJDNdl9ANhLmYlM8tPLtBCWNIPSRBT/D4=";
   };
 
-  cargoHash = "sha256-wTW0cwi6C2WRlH2ifPMTdLAEZg4VbE5Jr5Mh+e+SjaM=";
+  cargoHash = "sha256-VhMpgrNy0NauwBSCR+5vjod9H216HPC+rdQUIFVjnRg=";
 
   meta = {
     description = "Nix profile manager for use with npins";
