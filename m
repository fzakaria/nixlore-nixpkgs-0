From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jactionlint: 2.6.0 -> 2.7.0
Date: Sat, 28 Nov 2026 23:21:21 +0000
Message-ID: <594781.patch.569e9745116f@nixpkgs.nixlore.dev>
In-Reply-To: <594781@nixpkgs.nixlore.dev>
References: <594781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594781/commits/569e9745116ff9453c4ae6c8dd027ef7bcf7167c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jactionlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jactionlint/package.nix b/pkgs/by-name/ja/jactionlint/package.nix
index 2a18191d39f8..9da4829d00fa 100644
--- a/pkgs/by-name/ja/jactionlint/package.nix
+++ b/pkgs/by-name/ja/jactionlint/package.nix
@@ -11,14 +11,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "jactionlint";
-  version = "2.6.0";
+  version = "2.7.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "jactionlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ikUVmurWrKP18XMth0lhnsvF0JT4gVoiNGTN+5AAL3U=";
+    hash = "sha256-Ku42Rxirskrh/LYlBa8IubmfXwt/zuRqQJjtyfJ4v1c=";
   };
 
   vendorHash = "sha256-jf7hKPnaSl4iTYT0mtRRAEmgLKAA/lj0vSVoO9+iOvw=";
