From: "Marijn van der Horst" <marvanderhorst@deloitte.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains-toolbox: 3.1.0.62320 -> 3.3.1.75249
Date: Wed, 11 Mar 2026 21:51:46 +0000
Message-ID: <499046.patch.e970fa56d6de@nixpkgs.nixlore.dev>
In-Reply-To: <499046@nixpkgs.nixlore.dev>
References: <499046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499046/commits/e970fa56d6deae4db6542989ae0ce8212a04e279
X-GitHub-Login: marijnvanderhorst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index e883a994d56c..424662ca0e02 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -10,7 +10,7 @@
 
 let
   pname = "jetbrains-toolbox";
-  version = "3.1.0.62320";
+  version = "3.3.1.75249";
 
   updateScript = ./update.sh;
 
@@ -55,10 +55,10 @@ let
         aarch64 = "-arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-Fmnj1mYMpsiBpnERiWPAwQaH7qLqkrTICn0mxX0h+2U=";
-        aarch64-linux = "sha256-ogLaPN9nxZFQ09qmIF2mEi5o9LVgjoGtmYclc6KmrNU=";
-        x86_64-darwin = "sha256-hO5J9I8ZrzsgGtb9dMg2SeI/PrxpkFRjDRUdrjqMnPw=";
-        aarch64-darwin = "sha256-xA0LbwDKR6/64K9uUJHvrPC+0mRLGM/axz8+Knc+X8A=";
+        x86_64-linux = "sha256-X8haw3w4yMdcRgh1kL+muobFfxhgW7pHXnLe7HV0WWo=";
+        aarch64-linux = "sha256-JW/UEToqgLJm1ahbfpvwD7foPUunol4alH6A0d/BSFo=";
+        x86_64-darwin = "sha256-aNTPYaayR3aA/Q44rYRSJyBddYona/oZ8u2YYjf3uxc=";
+        aarch64-darwin = "sha256-B6Kv5rAJqlQfSn83KUUi933kiN8AGRU+mom8e4sRZEM=";
       };
     in
     selectKernel {
