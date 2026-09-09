From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptoverif: 2.12 -> 2.13
Date: Wed, 09 Sep 2026 18:45:59 +0000
Message-ID: <561697.patch.3ca33576a77f@nixpkgs.nixlore.dev>
In-Reply-To: <561697@nixpkgs.nixlore.dev>
References: <561697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561697/commits/3ca33576a77f4ba8dc871f3a7b6d9adbeb1905bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptoverif/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/cryptoverif/package.nix b/pkgs/by-name/cr/cryptoverif/package.nix
index 538e8e2c3e0a..1018d48a4565 100644
--- a/pkgs/by-name/cr/cryptoverif/package.nix
+++ b/pkgs/by-name/cr/cryptoverif/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cryptoverif";
-  version = "2.12";
+  version = "2.13";
 
   src = fetchurl {
     url = "https://prosecco.gforge.inria.fr/personal/bblanche/cryptoverif/cryptoverif${finalAttrs.version}.tar.gz";
-    hash = "sha256-d3MIYb57+95bB493hdtHiGnTOronYaQo1Qqq1TcJh1c=";
+    hash = "sha256-5u20IqBlvX1ZpFIRDBsgAQS3TYdBjrPlETo/8Y7FOPU=";
   };
 
   /*
