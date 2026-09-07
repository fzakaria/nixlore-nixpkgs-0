From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ada: split in two outputs
Date: Mon, 07 Sep 2026 22:12:28 +0000
Message-ID: <561058.patch.6fb5cdb9a3ea@nixpkgs.nixlore.dev>
In-Reply-To: <561058@nixpkgs.nixlore.dev>
References: <561058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561058/commits/6fb5cdb9a3eaccf11de971f250b41d5e02e5276c
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/ada/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
index 1c1b459b94ed..1b94fac3cef7 100644
--- a/pkgs/by-name/ad/ada/package.nix
+++ b/pkgs/by-name/ad/ada/package.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TvjoLUKO2+YgS1mlyglLb+rBLTO/SWSBVA2S34Z6kMI=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   strictDeps = true;
   nativeBuildInputs = [
     cmake
