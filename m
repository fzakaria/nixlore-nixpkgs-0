From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/28] racket: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:21 +0000
Message-ID: <568700.patch.f6a3a96b67e2@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/f6a3a96b67e2361d9d25dbdcc32cc911981535fe
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/racket/minimal.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ra/racket/minimal.nix b/pkgs/by-name/ra/racket/minimal.nix
index 6b047e3e8f06..63876029832f 100644
--- a/pkgs/by-name/ra/racket/minimal.nix
+++ b/pkgs/by-name/ra/racket/minimal.nix
@@ -165,5 +165,11 @@ stdenv.mkDerivation (finalAttrs: {
       > Something has gone wrong getting the pointer size; see config.log
     */
     badPlatforms = lib.platforms.darwin;
+    identifiers.cpeParts = {
+      vendor = "racket-lang";
+      product = "racket";
+      inherit (finalAttrs) version;
+      update = "*";
+    };
   };
 })
