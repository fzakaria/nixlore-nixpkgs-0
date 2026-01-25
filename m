From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-chrome: remove JohnRTitor as co-maintainer
Date: Sun, 25 Jan 2026 18:51:21 +0000
Message-ID: <483721.patch.a317bd2b6622@nixpkgs.nixlore.dev>
In-Reply-To: <483721@nixpkgs.nixlore.dev>
References: <483721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483721/commits/a317bd2b6622d92a01da8eb2ba2006b9d82135c5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per request in https://github.com/NixOS/nixpkgs/pull/483541#issuecomment-3796760529.

(cherry picked from commit c97df140fe4981f9203a20700c7497e00f42493f)
---
 pkgs/by-name/go/google-chrome/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index b11bf84e58ab..3eb22dcaa055 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -315,7 +315,6 @@ let
     homepage = "https://www.google.com/chrome/browser/";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
-      johnrtitor
       mdaniels5757
     ];
     platforms = lib.platforms.darwin ++ [ "x86_64-linux" ];
