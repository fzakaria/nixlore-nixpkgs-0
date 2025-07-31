From: "kiara" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/by-name/cr/crush/package.nix - rev -> tag
Date: Thu, 31 Jul 2025 19:33:31 +0000
Message-ID: <429934.patch.28bac1fe0a8e@nixpkgs.nixlore.dev>
In-Reply-To: <429934@nixpkgs.nixlore.dev>
References: <429934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429934/commits/28bac1fe0a8e38e4ce69896c8c955e4776d9ae46
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/cr/crush/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index 72ef566a59bb..fd87a11df664 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "crush";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-XHdudkll+NUksT+Rdvx3M8SKDpgx4z7M14gIWAY6/hI=";
   };
 
