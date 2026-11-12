From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-stack: add mdaniels5757 as co-maintainer
Date: Thu, 12 Nov 2026 21:08:04 +0000
Message-ID: <587372.patch.4f871ee23174@nixpkgs.nixlore.dev>
In-Reply-To: <587372@nixpkgs.nixlore.dev>
References: <587372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587372/commits/4f871ee23174502054fb4debd903c7f644299e17
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-stack/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gh/gh-stack/package.nix b/pkgs/by-name/gh/gh-stack/package.nix
index 7969097e4445..9f233aaf553a 100644
--- a/pkgs/by-name/gh/gh-stack/package.nix
+++ b/pkgs/by-name/gh/gh-stack/package.nix
@@ -53,6 +53,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       antoineco
       ethancedwards8
+      mdaniels5757
     ];
     mainProgram = "gh-stack";
   };
