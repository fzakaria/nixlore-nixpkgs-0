From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt: 2.0.12 -> 2.1.0
Date: Sat, 21 Nov 2026 15:50:15 +0000
Message-ID: <591367.patch.0bdb931a5d90@nixpkgs.nixlore.dev>
In-Reply-To: <591367@nixpkgs.nixlore.dev>
References: <591367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591367/commits/0bdb931a5d90ba037698d67465ad97af2187ed0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index e8e11f074ac5..8327e3765f0c 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sbt";
-  version = "2.0.12";
+  version = "2.1.0";
 
   src = fetchurl {
     url = "https://github.com/sbt/sbt/releases/download/v${finalAttrs.version}/sbt-${finalAttrs.version}.tgz";
-    hash = "sha256-p5fh2UAmDJ1uigpDT/j8MkfBtxHSzzArrmKuJDKT/lU=";
+    hash = "sha256-wm2jRDP/qKUDaCzJt9N4nthDBQcLnxh5SPCkG4LXbxA=";
   };
 
   # This is baked into conf/sbtopts below, so it is the JDK every sbt
