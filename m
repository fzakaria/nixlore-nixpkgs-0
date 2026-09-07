From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] element-desktop: expose electron
Date: Mon, 07 Sep 2026 16:41:44 +0000
Message-ID: <560945.patch.9d4892e96d8a@nixpkgs.nixlore.dev>
In-Reply-To: <560945@nixpkgs.nixlore.dev>
References: <560945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560945/commits/9d4892e96d8a6c4f32d3b5b3447212a8580059d4
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/element-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index cfc2a26fc1c3..23d57059d6bc 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -188,6 +188,8 @@ stdenv.mkDerivation (finalAttrs: {
     "Applications/Element.app/Contents/MacOS"
   ];
 
+  passthru = { inherit electron; };
+
   meta = {
     description = "Matrix client for desktop";
     homepage = "https://element.io/";
