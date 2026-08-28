From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airwindows: 0-unstable-2026-08-16 -> 0-unstable-2026-11-21
Date: Fri, 28 Aug 2026 10:01:51 +0000
Message-ID: <557344.patch.3ade740ca036@nixpkgs.nixlore.dev>
In-Reply-To: <557344@nixpkgs.nixlore.dev>
References: <557344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557344/commits/3ade740ca036c4f6dd5e872359ba948ad74f2b3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwindows/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
index d2f6e3fc6cb1..9ea639634953 100644
--- a/pkgs/by-name/ai/airwindows/package.nix
+++ b/pkgs/by-name/ai/airwindows/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation {
   pname = "airwindows";
-  version = "0-unstable-2026-08-16";
+  version = "0-unstable-2026-11-21";
 
   src = fetchFromGitHub {
     owner = "airwindows";
     repo = "airwindows";
-    rev = "1a6b436df99cbfced21a8850305bb1135a4efb4f";
-    hash = "sha256-x+Yj+kqYFlk4f7jilZJWVqRw5DtmoHpqE8HXWUqmziA=";
+    rev = "9ee15bc3f2d6461bdf2d7830c4544c71f300c341";
+    hash = "sha256-QSjXpVpJ1yiuVUuo92rgjYjQ4UMZicbkUdtNl9eohQk=";
   };
 
   # we patch helpers because honestly im spooked out by where those variables
