From: "Dmitry Skibitsky" <dmitryskibitsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-toolbox: 3.1.0.62320 -> 3.4.0.77112
Date: Sun, 22 Mar 2026 13:43:33 +0000
Message-ID: <502207.patch.38237091cef5@nixpkgs.nixlore.dev>
In-Reply-To: <502207@nixpkgs.nixlore.dev>
References: <502207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502207/commits/38237091cef513a6840dd78bd12de77df77150b6
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index e883a994d56c..3fbe4e044ac4 100644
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
+        x86_64-linux = "sha256-erKYgZKu8tQS9VJH+46eYIxSma782oWPp5E+PrCiqKk=";
+        aarch64-linux = "sha256-AlLyissnPn6ghNeSg45UnJ60phsXsEpvUJJllo0URX8=";
+        x86_64-darwin = "sha256-RfSWKPtaJTDCxTKUbNbXUtSoRpiQVIt/jadJGh2ZCL8=";
+        aarch64-darwin = "sha256-JnK477IX6pElZ7WDDfrLWG5WILcDtjSTlKdyPGbpTSs=";
       };
     in
     selectKernel {
