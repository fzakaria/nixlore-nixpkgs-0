From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burn-central-cli: set strictDeps and __structuredAttrs
Date: Sun, 19 Apr 2026 21:11:16 +0000
Message-ID: <511556.patch.1d9c5afe7947@nixpkgs.nixlore.dev>
In-Reply-To: <511556@nixpkgs.nixlore.dev>
References: <511556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511556/commits/1d9c5afe7947254be45a068a177a791dc5fb7724
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burn-central-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bu/burn-central-cli/package.nix b/pkgs/by-name/bu/burn-central-cli/package.nix
index 6dd2826b874a..793b429274dc 100644
--- a/pkgs/by-name/bu/burn-central-cli/package.nix
+++ b/pkgs/by-name/bu/burn-central-cli/package.nix
@@ -19,6 +19,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-wXLfmCV6aElnYnhOCScr/3+4I6oOfNPrZ8+0t4TPDOA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildAndTestSubdir = "crates/burn-central-cli";
 
   cargoHash = "sha256-MeDIYFXkyJdxierq9iVIAvEIc8JU13szrbSTfKyUkJk=";
