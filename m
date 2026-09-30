From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/28] scala: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:38 +0000
Message-ID: <568700.patch.f7c9a80bd4e2@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/f7c9a80bd4e20dc5a1774dc9239e69d3dcc42bbe
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/bare.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/scala/bare.nix b/pkgs/development/compilers/scala/bare.nix
index 13e5d0bdb064..861f647757bd 100644
--- a/pkgs/development/compilers/scala/bare.nix
+++ b/pkgs/development/compilers/scala/bare.nix
@@ -50,5 +50,11 @@ stdenv.mkDerivation (finalAttrs: {
       dottybot
       turebentzin
     ];
+    identifiers.cpeParts = {
+      vendor = "scala-lang";
+      product = "scala";
+      version = finalAttrs.version;
+      update = "*";
+    };
   };
 })
