From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hostapd: add meta.mainProgram
Date: Tue, 16 Jun 2026 10:56:20 +0000
Message-ID: <532282.patch.0797f6e79361@nixpkgs.nixlore.dev>
In-Reply-To: <532282@nixpkgs.nixlore.dev>
References: <532282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532282/commits/0797f6e79361eff44e51658b09726359b7638297
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hostapd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ho/hostapd/package.nix b/pkgs/by-name/ho/hostapd/package.nix
index 1d6b53f4c8a0..1387b69dffdd 100644
--- a/pkgs/by-name/ho/hostapd/package.nix
+++ b/pkgs/by-name/ho/hostapd/package.nix
@@ -128,6 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://w1.fi/hostapd/";
     description = "User space daemon for access point and authentication servers";
     license = lib.licenses.bsd3;
+    mainProgram = "hostapd";
     maintainers = with lib.maintainers; [ oddlama ];
     platforms = lib.platforms.linux;
   };
