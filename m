From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-jdk: add missing runtime dependency.
Date: Thu, 24 Jul 2025 19:27:55 +0000
Message-ID: <428139.patch.07215ec60f52@nixpkgs.nixlore.dev>
In-Reply-To: <428139@nixpkgs.nixlore.dev>
References: <428139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428139/commits/07215ec60f521b471b2db70dd293e4bc581a761e
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jetbrains-jdk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 0aea0f094780..d0c43cfc6b35 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -19,6 +19,7 @@
   libXrender,
   libX11,
   libXext,
+  libxkbcommon,
   libxcb,
   nss,
   nspr,
@@ -140,6 +141,7 @@ jdk.overrideAttrs (oldAttrs: rec {
         libXrender
         libX11
         libXext
+        libxkbcommon
         libxcb
         nss
         nspr
