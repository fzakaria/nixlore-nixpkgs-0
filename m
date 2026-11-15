From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snakemake: 9.27.1 -> 9.27.2
Date: Sun, 15 Nov 2026 13:41:48 +0000
Message-ID: <588601.patch.622c73e4aee5@nixpkgs.nixlore.dev>
In-Reply-To: <588601@nixpkgs.nixlore.dev>
References: <588601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588601/commits/622c73e4aee505e624ce562b91047cb83e8b942d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snakemake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snakemake/package.nix b/pkgs/by-name/sn/snakemake/package.nix
index d6348cf1b4fa..43d97dbcaaf3 100644
--- a/pkgs/by-name/sn/snakemake/package.nix
+++ b/pkgs/by-name/sn/snakemake/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "snakemake";
-  version = "9.27.1";
+  version = "9.27.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snakemake";
     repo = "snakemake";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hj7j9JutCTfubGPH9jG2rGZAFSu0iFRLdvFdmYqphR4=";
+    hash = "sha256-YsObQu7CT6JNIK58S0I6sCwHfwQr5gHoSClVfnQDDpk=";
   };
 
   postPatch = ''
