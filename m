From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tree: split man output
Date: Mon, 09 Feb 2026 13:24:47 +0000
Message-ID: <488728.patch.fa0d18916dff@nixpkgs.nixlore.dev>
In-Reply-To: <488728@nixpkgs.nixlore.dev>
References: <488728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488728/commits/fa0d18916dff9bfad397896d32f596bacde719dd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tr/tree/package.nix b/pkgs/by-name/tr/tree/package.nix
index cd2aae2b06a8..8e90869e1fdf 100644
--- a/pkgs/by-name/tr/tree/package.nix
+++ b/pkgs/by-name/tr/tree/package.nix
@@ -43,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=${placeholder "out"}"
   ];
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta = {
     homepage = "https://oldmanprogrammer.net/source.php?dir=projects/tree";
     description = "Command to produce a depth indented directory listing";
