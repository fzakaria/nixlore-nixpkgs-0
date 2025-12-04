From: "masrlinu" <5259918+masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apx: add masrlinu as maintainer
Date: Thu, 04 Dec 2025 15:22:54 +0000
Message-ID: <467851.patch.f58ca7b04dc0@nixpkgs.nixlore.dev>
In-Reply-To: <467851@nixpkgs.nixlore.dev>
References: <467851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467851/commits/f58ca7b04dc0d1a70cf995a06562001a017ba9b4
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
index a03aae7eb73c..862a62ca14eb 100644
--- a/pkgs/by-name/ap/apx/package.nix
+++ b/pkgs/by-name/ap/apx/package.nix
@@ -94,6 +94,7 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       dit7ya
       chewblacka
+      masrlinu
     ];
     mainProgram = "apx";
   };
