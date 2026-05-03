From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] python3Packages.panflute: comment out changelog
Date: Sun, 03 May 2026 19:00:20 +0000
Message-ID: <516195.patch.534a8f3eb96b@nixpkgs.nixlore.dev>
In-Reply-To: <516195@nixpkgs.nixlore.dev>
References: <516195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516195/commits/534a8f3eb96b436e7534371a624bb6d8e13e7137
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a mismatch between releases and tags:
- release 2.3.0 is under tag 2.3.0 (no v prefix, unlike prior ones)
- release 2.3.1 is under tag v2.3.0 (v is back, but now numbers don't match)
---
 pkgs/development/python-modules/panflute/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/panflute/default.nix b/pkgs/development/python-modules/panflute/default.nix
index 8c98ea2073c7..9585cc6c89c0 100644
--- a/pkgs/development/python-modules/panflute/default.nix
+++ b/pkgs/development/python-modules/panflute/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   meta = {
     description = "Pythonic alternative to John MacFarlane's pandocfilters, with extra helper functions";
     homepage = "https://scorreia.com/software/panflute";
-    changelog = "https://github.com/sergiocorreia/panflute/releases/tag/${version}";
+    # changelog = "https://github.com/sergiocorreia/panflute/releases/tag/${version}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
