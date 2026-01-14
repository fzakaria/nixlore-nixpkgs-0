From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerline-go: 1.25 -> 1.26
Date: Wed, 14 Jan 2026 19:20:40 +0000
Message-ID: <480128.patch.36311b1d083e@nixpkgs.nixlore.dev>
In-Reply-To: <480128@nixpkgs.nixlore.dev>
References: <480128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480128/commits/36311b1d083e44207c5207b4ba33e0cdb8adeacf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerline-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/powerline-go/package.nix b/pkgs/by-name/po/powerline-go/package.nix
index 66c135a8689c..89c3a18a7171 100644
--- a/pkgs/by-name/po/powerline-go/package.nix
+++ b/pkgs/by-name/po/powerline-go/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "powerline-go";
-  version = "1.25";
+  version = "1.26";
 
   src = fetchFromGitHub {
     owner = "justjanne";
     repo = "powerline-go";
     rev = "v${version}";
-    hash = "sha256-DLw/6jnJo0IAh0/Y21mfCLP4GgTFlUGvuwyWJwhzYFU=";
+    hash = "sha256-Hrg55Ot+0SpTjWM1Ulc3EZhV14EbjEF3jRSmMfC9jLw=";
   };
 
   vendorHash = "sha256-W7Lf9s689oJy4U5sQlkLt3INJwtvzU2pot3EFimp7Jw=";
