From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] oidentd: add h7x4 to meta.maintainers
Date: Mon, 27 Oct 2025 08:27:25 +0000
Message-ID: <456126.patch.7d4b55271a3e@nixpkgs.nixlore.dev>
In-Reply-To: <456126@nixpkgs.nixlore.dev>
References: <456126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456126/commits/7d4b55271a3eb15ff2a9eb3cece2236ef8f5b87d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oidentd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oi/oidentd/package.nix b/pkgs/by-name/oi/oidentd/package.nix
index 4f3745e2851a..5cb76dfb1516 100644
--- a/pkgs/by-name/oi/oidentd/package.nix
+++ b/pkgs/by-name/oi/oidentd/package.nix
@@ -25,5 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://oidentd.janikrabe.com/";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ h7x4 ];
   };
 })
