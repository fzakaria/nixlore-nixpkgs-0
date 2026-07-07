From: "Kirk Sweeney" <kisw@lunar.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 1password-cli: 2.32.0 -> 2.36.0-beta.03
Date: Tue, 07 Jul 2026 07:51:25 +0000
Message-ID: <539185.patch.3206df38fcf8@nixpkgs.nixlore.dev>
In-Reply-To: <539185@nixpkgs.nixlore.dev>
References: <539185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539185/commits/3206df38fcf8088b83f13037831c53f55c76b318
X-GitHub-Login: kirksw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-cli/package.nix b/pkgs/by-name/_1/_1password-cli/package.nix
index 59bccd4b84f4..a66e471ec0d9 100644
--- a/pkgs/by-name/_1/_1password-cli/package.nix
+++ b/pkgs/by-name/_1/_1password-cli/package.nix
@@ -24,13 +24,13 @@ let
     if extension == "zip" then fetchzip args else fetchurl args;
 
   pname = "1password-cli";
-  version = "2.32.0";
+  version = "2.36.0-beta.03";
   sources = rec {
-    aarch64-linux = fetch "linux_arm64" "sha256-7t8Ar6vF8lU3fPy5Gw9jtUkcx9gYKg6AFDB8/3QBvbk=" "zip";
-    i686-linux = fetch "linux_386" "sha256-+KSi87muDH/A8LNH7iDPQC/CnZhTpvFNSw1cuewqaXI=" "zip";
-    x86_64-linux = fetch "linux_amd64" "sha256-4I7lSey6I4mQ7dDtuOASnZzAItFYkIDZ8UMsqb0q5tE=" "zip";
+    aarch64-linux = fetch "linux_arm64" "sha256-3Oa1bbzwDI9JJySy9cjGcGbpdVybK0Ws7OOt8Q2RDnw=" "zip";
+    i686-linux = fetch "linux_386" "sha256-VLsczxeThEHGc0dX/aK/QTh4uj5mxOpvBoGHUlHwUxE=" "zip";
+    x86_64-linux = fetch "linux_amd64" "sha256-HqPLLkU75gFUu1kVSmijXTiEpDQ8s5kmpLwhZLsIetI=" "zip";
     aarch64-darwin =
-      fetch "apple_universal" "sha256-PVSI/iYsjphNqs0DGQlzRhmvnwj4RHcNODE2nbQ8CO0="
+      fetch "apple_universal" "sha256-XyUgZ2MMrG2FvqBTKVg1DGgWbHJoNnjIR57brqhhBDE="
         "pkg";
     x86_64-darwin = aarch64-darwin;
   };
