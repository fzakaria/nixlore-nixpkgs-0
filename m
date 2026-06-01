From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasticity: 25.3.9 -> 26.1.3
Date: Mon, 01 Jun 2026 22:23:22 +0000
Message-ID: <526906.patch.3ae002d94705@nixpkgs.nixlore.dev>
In-Reply-To: <526906@nixpkgs.nixlore.dev>
References: <526906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526906/commits/3ae002d94705ff4b63d053df681e82ca6c11c442
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index a76360c6bf8e..7a29cb1f65ab 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -40,11 +40,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "plasticity";
-  version = "25.3.9";
+  version = "26.1.3";
 
   src = fetchurl {
     url = "https://github.com/nkallen/plasticity/releases/download/v${version}/Plasticity-${version}-1.x86_64.rpm";
-    hash = "sha256-92DokpVmywh7EZZMKAoXf0RzkEuG/4Ngd5l0l/o6Klk=";
+    hash = "sha256-gHoih3CldhrHPLBpu3slRUxJSBIbYYhQ9WhEbhjHzyM=";
   };
 
   passthru.updateScript = ./update.sh;
