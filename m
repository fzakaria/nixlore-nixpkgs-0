From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] porxie: 0.3.5 -> 0.3.6
Date: Thu, 29 Oct 2026 00:04:51 +0000
Message-ID: <580307.patch.8d21ccda90f0@nixpkgs.nixlore.dev>
In-Reply-To: <580307@nixpkgs.nixlore.dev>
References: <580307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580307/commits/8d21ccda90f09a257841231c4e60fe131a3bfff2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/porxie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/porxie/package.nix b/pkgs/by-name/po/porxie/package.nix
index faf99855690c..d65058ba18bf 100644
--- a/pkgs/by-name/po/porxie/package.nix
+++ b/pkgs/by-name/po/porxie/package.nix
@@ -11,15 +11,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "porxie";
-  version = "0.3.5";
+  version = "0.3.6";
 
   src = fetchFromCodeberg {
     owner = "Blooym";
     repo = "porxie";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-q1nb4JVmqGQ2HcjoQBZTymKmWInS80EFxrSo2IzwqVc=";
+    hash = "sha256-VZHkNcVsIeJfkD4ZFLehAkRm3HCRPPF56EAMU+58YgY=";
   };
-  cargoHash = "sha256-WrxG3GaAwVb/2Za+ExSt12POSGZUyPfXZAgPYyZb6rA=";
+  cargoHash = "sha256-cixgj/kInHafBsy5Idk96tAxmiRkZRajc4DGy6QAjB4=";
 
   buildInputs = [ rust-jemalloc-sys ];
 
