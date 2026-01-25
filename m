From: "Paul Alcock" <25768075+Guilvareux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] groovy-language-server: add guilvareux as a maintainer
Date: Sun, 25 Jan 2026 01:24:51 +0000
Message-ID: <483523.patch.56a367b41cae@nixpkgs.nixlore.dev>
In-Reply-To: <483523@nixpkgs.nixlore.dev>
References: <483523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483523/commits/56a367b41caef286199775859819aa578b787465
X-GitHub-Login: Guilvareux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    | 6 ++++++
 pkgs/by-name/gr/groovy-language-server/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 006ca49d55c8..a19bd6c7d18c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9980,6 +9980,12 @@
     githubId = 1949438;
     name = "Guillaume Matheron";
   };
+  guilvareux = {
+    email = "paul@alcock.dev";
+    github = "guilvareux";
+    githubId = 25768075;
+    name = "Paul Alcock";
+  };
   guitargeek = {
     email = "jonas.rembser@cern.ch";
     github = "guitargeek";
diff --git a/pkgs/by-name/gr/groovy-language-server/package.nix b/pkgs/by-name/gr/groovy-language-server/package.nix
index fe0ef47618f1..e8052422f7d1 100644
--- a/pkgs/by-name/gr/groovy-language-server/package.nix
+++ b/pkgs/by-name/gr/groovy-language-server/package.nix
@@ -61,6 +61,6 @@ stdenv.mkDerivation (finalAttrs: rec {
     longDescription = "Groovy Language Server";
     license = licenses.asl20;
     platforms = platforms.all;
-    maintainers = [ ];
+    maintainers = [ maintainers.guilvareux ];
   };
 })
