From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcxtools: 7.1.2 -> 8.1.0
Date: Mon, 26 Oct 2026 02:13:24 +0000
Message-ID: <579049.patch.289f5b53a250@nixpkgs.nixlore.dev>
In-Reply-To: <579049@nixpkgs.nixlore.dev>
References: <579049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579049/commits/289f5b53a250329fcaf0650c031056e921ff1981
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcxtools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hc/hcxtools/package.nix b/pkgs/by-name/hc/hcxtools/package.nix
index 3770152566b3..79a044394616 100644
--- a/pkgs/by-name/hc/hcxtools/package.nix
+++ b/pkgs/by-name/hc/hcxtools/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hcxtools";
-  version = "7.1.2";
+  version = "8.1.0";
 
   src = fetchFromGitHub {
     owner = "ZerBea";
     repo = "hcxtools";
     tag = finalAttrs.version;
-    hash = "sha256-v33RpDKA4OeUU4YXXWhHpdlqQvxk4HIWQKCPskdTSTU=";
+    hash = "sha256-oFbUaf07/6re4aoJy+feuBRq6WBkZdhfPzv2WD/SWdw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
