From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wttrbar: use tag instead of rev for fetchFromGitHub
Date: Sat, 02 Aug 2025 13:29:15 +0000
Message-ID: <430376.patch.9c1fa0c2c888@nixpkgs.nixlore.dev>
In-Reply-To: <430376@nixpkgs.nixlore.dev>
References: <430376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430376/commits/9c1fa0c2c888fd67cf81b37d5cc2a9d79fcb2e42
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wttrbar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wt/wttrbar/package.nix b/pkgs/by-name/wt/wttrbar/package.nix
index cf1a2f8c8e7b..36f65e308ded 100644
--- a/pkgs/by-name/wt/wttrbar/package.nix
+++ b/pkgs/by-name/wt/wttrbar/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "bjesus";
     repo = "wttrbar";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-gJJnmJ1dpKVCRZtzL1R86s607hOCHTpsFDPsQKOnvvA=";
   };
 
