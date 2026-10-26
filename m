From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] inter-nerdfont: add Propo variant
Date: Mon, 26 Oct 2026 05:59:38 +0000
Message-ID: <579096.patch.d48f9ad698e7@nixpkgs.nixlore.dev>
In-Reply-To: <579096@nixpkgs.nixlore.dev>
References: <579096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579096/commits/d48f9ad698e77d152cb096ece562b58614694845
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inter-nerdfont/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/inter-nerdfont/package.nix b/pkgs/by-name/in/inter-nerdfont/package.nix
index 9a4d5761def0..c708a745691a 100644
--- a/pkgs/by-name/in/inter-nerdfont/package.nix
+++ b/pkgs/by-name/in/inter-nerdfont/package.nix
@@ -22,6 +22,7 @@ stdenvNoCC.mkDerivation {
   buildPhase = ''
     runHook preBuild
     nerd-font-patcher --quiet --complete --careful ${inter}/share/fonts/truetype/Inter.ttc
+    nerd-font-patcher --quiet --complete --careful --variable-width-glyphs ${inter}/share/fonts/truetype/Inter.ttc
     runHook postBuild
   '';
 
