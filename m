From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pingtunnel: add changelog to meta
Date: Sun, 25 Oct 2026 06:48:31 +0000
Message-ID: <578646.patch.da309c823dfc@nixpkgs.nixlore.dev>
In-Reply-To: <578646@nixpkgs.nixlore.dev>
References: <578646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578646/commits/da309c823dfc12bc9a689260427c78f52a09145b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingtunnel/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pi/pingtunnel/package.nix b/pkgs/by-name/pi/pingtunnel/package.nix
index 995c2a1f4348..beb88ffaef5d 100644
--- a/pkgs/by-name/pi/pingtunnel/package.nix
+++ b/pkgs/by-name/pi/pingtunnel/package.nix
@@ -29,6 +29,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Tool that send TCP/UDP traffic over ICMP";
     homepage = "https://github.com/esrrhs/pingtunnel";
+    changelog = "https://github.com/esrrhs/pingtunnel/releases/tag/v${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ oluceps ];
     mainProgram = "pingtunnel";
