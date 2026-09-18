From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mrbayes: 3.2.7a -> 3.2.10
Date: Fri, 18 Sep 2026 13:55:18 +0000
Message-ID: <564597.patch.c78a0398fd0e@nixpkgs.nixlore.dev>
In-Reply-To: <564597@nixpkgs.nixlore.dev>
References: <564597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564597/commits/c78a0398fd0e342612df1d7268ce0bff461e4ab0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mrbayes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mr/mrbayes/package.nix b/pkgs/by-name/mr/mrbayes/package.nix
index 9a8b77e34096..910aeae20107 100644
--- a/pkgs/by-name/mr/mrbayes/package.nix
+++ b/pkgs/by-name/mr/mrbayes/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mrbayes";
-  version = "3.2.7a";
+  version = "3.2.10";
 
   src = fetchFromGitHub {
     owner = "NBISweden";
     repo = "MrBayes";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-pkkxZ6YHRn/I1SJpT9A+EK4S5hWGmFdcDBJS0zh5mLA=";
+    sha256 = "sha256-6KksQpZVYqKNYkU0Vh91lB2gb27EaQQXppYE/4tXaZE=";
   };
 
   meta = {
