From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] mautrix-irc: 0-unstable-2026-09-16 -> 0-unstable-2026-11-16
Date: Sun, 25 Oct 2026 23:27:09 +0000
Message-ID: <579016.patch.87ea8e12eae8@nixpkgs.nixlore.dev>
In-Reply-To: <579016@nixpkgs.nixlore.dev>
References: <579016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579016/commits/87ea8e12eae847c10fe27c15895c4a91d3413a84
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-irc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-irc/package.nix b/pkgs/by-name/ma/mautrix-irc/package.nix
index d68743265998..af68bdf8203a 100644
--- a/pkgs/by-name/ma/mautrix-irc/package.nix
+++ b/pkgs/by-name/ma/mautrix-irc/package.nix
@@ -18,18 +18,18 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "mautrix-irc";
-  version = "0-unstable-2026-09-16";
+  version = "0-unstable-2026-11-16";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "irc";
-    rev = "b27a77861ab7b6bb3c01677d27a4818f22f8fe6a";
-    hash = "sha256-t1m60RGN14/YJ3oc2ZCI2YGYj+mo70Fn+JDkj+Nf7h4=";
+    rev = "74b255b83442e15b5f8fc76e22f5b019a6b92109";
+    hash = "sha256-jGRNIVfjMj5Q33rbPLJbr56aTTdMtcQxGp/H8EHNvA4=";
   };
 
-  vendorHash = "sha256-5yZi/BuAPe2q07b0rVH2ls9Cc5VPCVGjZePsnDC3sl4=";
+  vendorHash = "sha256-bwVevusCt1uJYyX65j8bWFji+IG13xa8awfi7eaPO9A=";
 
   buildInputs = (lib.optional (!withGoolm) olm) ++ (lib.optional withGoolm stdenv.cc.cc.lib);
 
