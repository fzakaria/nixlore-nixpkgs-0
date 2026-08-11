From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudioWrapper: set pname and version
Date: Tue, 11 Aug 2026 09:05:42 +0000
Message-ID: <551418.patch.7167d919509e@nixpkgs.nixlore.dev>
In-Reply-To: <551418@nixpkgs.nixlore.dev>
References: <551418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551418/commits/7167d919509eb541cc2785c171d4a9b56b1413c1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/wrapper-rstudio.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
index 2c920ad425b6..9804d64db086 100644
--- a/pkgs/development/r-modules/wrapper-rstudio.nix
+++ b/pkgs/development/r-modules/wrapper-rstudio.nix
@@ -12,6 +12,7 @@
 
 runCommand (rstudio.name + "-wrapper")
   {
+    inherit (rstudio) pname version;
     preferLocalBuild = true;
     allowSubstitutes = false;
 
