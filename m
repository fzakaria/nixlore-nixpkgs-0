From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mautrix-whatsapp: enable checkPhase
Date: Tue, 16 Dec 2025 15:16:48 +0000
Message-ID: <471381.patch.2aba79fdde38@nixpkgs.nixlore.dev>
In-Reply-To: <471381@nixpkgs.nixlore.dev>
References: <471381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471381/commits/2aba79fdde38c65b302a7257046211656282a12f
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-whatsapp/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index 09242903af4c..7f11da789617 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -29,8 +29,6 @@ buildGoModule rec {
 
   vendorHash = "sha256-eyukS+rEysjhaywxzgqKP11IJF2SY9FSluQIOESZ6mk=";
 
-  doCheck = false;
-
   ldflags = [
     "-s"
     "-w"
