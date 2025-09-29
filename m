From: "bodison" <bodison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keet: 2.4.1 -> 2.5.2
Date: Mon, 29 Sep 2025 23:12:56 +0000
Message-ID: <447337.patch.79f88b972b8a@nixpkgs.nixlore.dev>
In-Reply-To: <447337@nixpkgs.nixlore.dev>
References: <447337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447337/commits/79f88b972b8a812bf79e35bfdf60c7299d15ddc9
X-GitHub-Login: bodison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

url broke for 2.4.1
updated to 2.5.2 with new url
---
 pkgs/by-name/ke/keet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keet/package.nix b/pkgs/by-name/ke/keet/package.nix
index 179a8207e52d..a426cd041217 100644
--- a/pkgs/by-name/ke/keet/package.nix
+++ b/pkgs/by-name/ke/keet/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "keet";
-  version = "2.4.1";
+  version = "2.5.2";
 
   src = fetchzip {
-    url = "https://keet.io/downloads/${version}/Keet-x64.tar.gz";
-    hash = "sha256-Csr9M9t2brwfK0B8ldXgUQXX6lPH8z2QSkcBgCYSvaE=";
+    url = "https://static.keet.io/downloads/${version}/Keet-x64.tar.gz";
+    hash = "sha256-wM5Z8zjha5uHmjBtjWRLQf8R/Xcz0O6myLrOMkeXBDM=";
   };
 
   appimageContents = appimageTools.extract {
