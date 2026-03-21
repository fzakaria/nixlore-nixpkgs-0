From: "Marijn van der Horst" <github@marijnvanderhorst.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-toolbox: 3.1.0.62320 -> 3.4.0.77112
Date: Sat, 21 Mar 2026 01:44:42 +0000
Message-ID: <501817.patch.164de6e024ee@nixpkgs.nixlore.dev>
In-Reply-To: <501817@nixpkgs.nixlore.dev>
References: <501817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501817/commits/164de6e024ee5ca94b987df1873d4c216d5c6150
X-GitHub-Login: marijnvanderhorst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index e883a994d56c..14e863554961 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -10,7 +10,7 @@
 
 let
   pname = "jetbrains-toolbox";
-  version = "3.1.0.62320";
+  version = "3.4.0.77112";
 
   updateScript = ./update.sh;
 
@@ -55,10 +55,10 @@ let
         aarch64 = "-arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-Fmnj1mYMpsiBpnERiWPAwQaH7qLqkrTICn0mxX0h+2U=";
-        aarch64-linux = "sha256-ogLaPN9nxZFQ09qmIF2mEi5o9LVgjoGtmYclc6KmrNU=";
-        x86_64-darwin = "sha256-hO5J9I8ZrzsgGtb9dMg2SeI/PrxpkFRjDRUdrjqMnPw=";
-        aarch64-darwin = "sha256-xA0LbwDKR6/64K9uUJHvrPC+0mRLGM/axz8+Knc+X8A=";
+        x86_64-linux = "sha256-7kPUdDapRWPfDpJqPtC0x6B6slZMhgvXQ8oi/eq3z3Y=";
+        aarch64-linux = "sha256-qtJ+y1q8jo+2c4XC6WG6YDG7Rdn14OdoAJ1pTqQWWqA=";
+        x86_64-darwin = "sha256-RfSWKPtaJTDCxTKUbNbXUtSoRpiQVIt/jadJGh2ZCL8=";
+        aarch64-darwin = "sha256-JnK477IX6pElZ7WDDfrLWG5WILcDtjSTlKdyPGbpTSs=";
       };
     in
     selectKernel {
