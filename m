From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.wikidiff2: 1.14.1 -> 1.14.2
Date: Fri, 12 Jun 2026 19:10:02 +0000
Message-ID: <531117.patch.640ecbba9c98@nixpkgs.nixlore.dev>
In-Reply-To: <531117@nixpkgs.nixlore.dev>
References: <531117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531117/commits/640ecbba9c98ab1a4076380eb612e8f454fa77a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/wikidiff2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/wikidiff2/default.nix b/pkgs/development/php-packages/wikidiff2/default.nix
index 295e68783a7f..dd18af029da6 100644
--- a/pkgs/development/php-packages/wikidiff2/default.nix
+++ b/pkgs/development/php-packages/wikidiff2/default.nix
@@ -8,13 +8,13 @@
 
 buildPecl rec {
   pname = "wikidiff2";
-  version = "1.14.1";
+  version = "1.14.2";
 
   src = fetchFromGitHub {
     owner = "wikimedia";
     repo = "mediawiki-php-wikidiff2";
     tag = version;
-    hash = "sha256-UTOfLXv2QWdjThxfrPQDLB8Mqo4js6LzOKXePivdp9k=";
+    hash = "sha256-rBVwqeNioLXOd6Tr2I/Jw8phL7nYsWseYwk+lZDH2tw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
