From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jactionlint: 2.7.0 -> 2.7.1
Date: Tue, 08 Dec 2026 18:08:45 +0000
Message-ID: <599514.patch.e18b9d41576c@nixpkgs.nixlore.dev>
In-Reply-To: <599514@nixpkgs.nixlore.dev>
References: <599514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599514/commits/e18b9d41576c23812299d75fc2fed8aa366f271d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jactionlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jactionlint/package.nix b/pkgs/by-name/ja/jactionlint/package.nix
index 9da4829d00fa..740254c8a6ac 100644
--- a/pkgs/by-name/ja/jactionlint/package.nix
+++ b/pkgs/by-name/ja/jactionlint/package.nix
@@ -11,14 +11,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "jactionlint";
-  version = "2.7.0";
+  version = "2.7.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "jactionlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ku42Rxirskrh/LYlBa8IubmfXwt/zuRqQJjtyfJ4v1c=";
+    hash = "sha256-8WiRyVDq8LoYrEos6hpOpL+8ym3QMnIYzW5BnwaNveg=";
   };
 
   vendorHash = "sha256-jf7hKPnaSl4iTYT0mtRRAEmgLKAA/lj0vSVoO9+iOvw=";
