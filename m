From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mle: 1.7.2 -> 1.8.1
Date: Sat, 11 Apr 2026 19:31:25 +0000
Message-ID: <509063.patch.b3f14a7e6843@nixpkgs.nixlore.dev>
In-Reply-To: <509063@nixpkgs.nixlore.dev>
References: <509063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509063/commits/b3f14a7e684387f963a4adfaf81ef5a94c7cb114
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ml/mle/package.nix b/pkgs/by-name/ml/mle/package.nix
index d55cfce4560a..fb843782406d 100644
--- a/pkgs/by-name/ml/mle/package.nix
+++ b/pkgs/by-name/ml/mle/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mle";
-  version = "1.7.2";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "adsr";
     repo = "mle";
     rev = "v${finalAttrs.version}";
-    sha256 = "0rkk7mh6w5y1lrbdv7wmxdgl5cqzpzw0p26adazkqlfdyb6wbj9k";
+    sha256 = "sha256-xyelmIWqT4FmkFmI02XfdoIgkumQEso5Lf6oEaZP9yM=";
   };
 
   # Fix location of Lua 5.4 header and library
