From: "Lennart Kolmodin" <kolmodin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcc: 0.316.1 -> 0.316.2
Date: Mon, 05 Oct 2026 07:49:49 +0000
Message-ID: <570419.patch.294acb7f849a@nixpkgs.nixlore.dev>
In-Reply-To: <570419@nixpkgs.nixlore.dev>
References: <570419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570419/commits/294acb7f849a44ec3901163a8726c1b9e13a0848
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/evcc-io/evcc/releases/tag/0.316.2

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ev/evcc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/evcc/package.nix b/pkgs/by-name/ev/evcc/package.nix
index dc623113f5ba..c737bc7e9e5f 100644
--- a/pkgs/by-name/ev/evcc/package.nix
+++ b/pkgs/by-name/ev/evcc/package.nix
@@ -17,13 +17,13 @@
 }:
 
 let
-  version = "0.316.1";
+  version = "0.316.2";
 
   src = fetchFromGitHub {
     owner = "evcc-io";
     repo = "evcc";
     tag = version;
-    hash = "sha256-WGg2XaaPS0zuRp/6hhLytKDZEfcMVmPF2Z0xDiGq8Ks=";
+    hash = "sha256-JsWIa2PtaNhc7ataa/sFRDeYBtl76APazOpigJ/291M=";
   };
 
   vendorHash = "sha256-X5MnC0lsJkgxa60IzGA2xZ+x81XqFRDmQvKqG+DnWYk=";
