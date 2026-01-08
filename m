From: "Scott Olson" <scott@solson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxigraph: add rdf-12 feature
Date: Thu, 08 Jan 2026 16:35:07 +0000
Message-ID: <478130.patch.52e49ca59d20@nixpkgs.nixlore.dev>
In-Reply-To: <478130@nixpkgs.nixlore.dev>
References: <478130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478130/commits/52e49ca59d20e571b1d97762a7b2f3c6f423d06b
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxigraph/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ox/oxigraph/package.nix b/pkgs/by-name/ox/oxigraph/package.nix
index f8c01ca4932d..36c01ed3be24 100644
--- a/pkgs/by-name/ox/oxigraph/package.nix
+++ b/pkgs/by-name/ox/oxigraph/package.nix
@@ -9,6 +9,7 @@ let
   features = [
     "rustls-webpki"
     "geosparql"
+    "rdf-12"
   ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
