From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seq-cli: 2026.2.02674 -> 2026.2.02708
Date: Fri, 04 Dec 2026 12:47:24 +0000
Message-ID: <597487.patch.27b0955f4d05@nixpkgs.nixlore.dev>
In-Reply-To: <597487@nixpkgs.nixlore.dev>
References: <597487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597487/commits/27b0955f4d0594030b8f855a7a977d0b77663eb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seq-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seq-cli/package.nix b/pkgs/by-name/se/seq-cli/package.nix
index 416e5e4b2bba..cb6d01196d2e 100644
--- a/pkgs/by-name/se/seq-cli/package.nix
+++ b/pkgs/by-name/se/seq-cli/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "seq-cli";
-  version = "2026.2.02674";
+  version = "2026.2.02708";
 
   src = fetchFromGitHub {
     owner = "datalust";
     repo = "seqcli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WTXC4+Fuv8gxgkq1zHWPwSeEzr762IeVbg0HgmsZqrA=";
+    hash = "sha256-37UZbt+jakvnO/H9UnSLzbe3sJ5qTDALwAlyEO1ktTI=";
   };
 
   projectFile = "src/SeqCli/SeqCli.csproj";
