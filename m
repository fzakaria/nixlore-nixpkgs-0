From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boogie: 3.5.7 -> 3.5.8
Date: Mon, 05 Oct 2026 00:41:34 +0000
Message-ID: <570331.patch.bf837587fd46@nixpkgs.nixlore.dev>
In-Reply-To: <570331@nixpkgs.nixlore.dev>
References: <570331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570331/commits/bf837587fd46208f38ee26137202e32951ea18bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boogie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/boogie/package.nix b/pkgs/by-name/bo/boogie/package.nix
index ce0da5b7131f..2bd209a738b2 100644
--- a/pkgs/by-name/bo/boogie/package.nix
+++ b/pkgs/by-name/bo/boogie/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "Boogie";
-  version = "3.5.7";
+  version = "3.5.8";
 
   src = fetchFromGitHub {
     owner = "boogie-org";
     repo = "boogie";
     tag = "v${version}";
-    hash = "sha256-0jlL5bxaqpuy/er0rmf9Bxik5jZZL4IX13n+sLjTEiA=";
+    hash = "sha256-bwAFiP31ymUalQHKgCarcL6rjfqexHhfb+dfqsWnRFI=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
