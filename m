From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gefyra: 2.5.5 -> 2.5.6
Date: Mon, 12 Oct 2026 18:15:54 +0000
Message-ID: <573301.patch.890e0c05c74b@nixpkgs.nixlore.dev>
In-Reply-To: <573301@nixpkgs.nixlore.dev>
References: <573301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573301/commits/890e0c05c74b4bbd8bd08c5b5b9edbe8a737c1f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gefyra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gefyra/package.nix b/pkgs/by-name/ge/gefyra/package.nix
index c3c854bf5db5..6b5f0f3f5ffa 100644
--- a/pkgs/by-name/ge/gefyra/package.nix
+++ b/pkgs/by-name/ge/gefyra/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gefyra";
-  version = "2.5.5";
+  version = "2.5.6";
 
   src = fetchzip {
     url = "https://github.com/gefyrahq/gefyra/releases/download/${finalAttrs.version}/gefyra-${finalAttrs.version}-linux-amd64.zip";
-    hash = "sha256-NiW9itATfVZ+3/M9HNWrszPE0yoctMvfZZDKwYMfft4=";
+    hash = "sha256-F49MHUpn8944MI2qv9NclfNQjJMcD1GWWPOdr+TfxMs=";
     stripRoot = false;
   };
 
