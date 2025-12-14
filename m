From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains.jcef: add aoli-al to maintainers
Date: Sun, 14 Dec 2025 20:53:44 +0000
Message-ID: <470840.patch.6475dd20d874@nixpkgs.nixlore.dev>
In-Reply-To: <470840@nixpkgs.nixlore.dev>
References: <470840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470840/commits/6475dd20d874dda1c676cda8624e9e9947116c14
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jetbrains-jdk/jcef.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
index 489a300a5662..22904e925dc9 100644
--- a/pkgs/development/compilers/jetbrains-jdk/jcef.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
@@ -206,5 +206,8 @@ stdenv.mkDerivation rec {
       "aarch64-linux"
       "x86_64-linux"
     ];
+    maintainers = with lib.maintainers; [
+      aoli-al
+    ];
   };
 }
