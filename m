From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karate: 2.1.1 -> 2.1.4
Date: Fri, 14 Aug 2026 07:38:59 +0000
Message-ID: <552573.patch.8b066d0d3e43@nixpkgs.nixlore.dev>
In-Reply-To: <552573@nixpkgs.nixlore.dev>
References: <552573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552573/commits/8b066d0d3e43e66e10457589e8a8e79ab402a371
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karate/package.nix b/pkgs/by-name/ka/karate/package.nix
index f1e87419b209..0b1d862e8e19 100644
--- a/pkgs/by-name/ka/karate/package.nix
+++ b/pkgs/by-name/ka/karate/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "karate";
-  version = "2.1.1";
+  version = "2.1.4";
 
   src = fetchurl {
     url = "https://github.com/karatelabs/karate/releases/download/v${version}/karate-${version}.jar";
-    sha256 = "sha256-XrDmWpl1aforNvsnJU4V4TUUoCTU+7D8NTgTrJHjmOE=";
+    sha256 = "sha256-H3Q/SsxWUms5vYjIS/5EkcRtXpT0q1o4xDfJQA28JIg=";
   };
   dontUnpack = true;
 
