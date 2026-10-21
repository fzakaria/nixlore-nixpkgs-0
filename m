From: "Adam Curtis" <adam.curtis.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] amtterm: add kallisti-dev to maintainers
Date: Wed, 21 Oct 2026 13:13:53 +0000
Message-ID: <576828.patch.78fd993b339d@nixpkgs.nixlore.dev>
In-Reply-To: <576828@nixpkgs.nixlore.dev>
References: <576828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576828/commits/78fd993b339dd1001f0f4e51d605c11965400df9
X-GitHub-Login: kallisti-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amtterm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/am/amtterm/package.nix b/pkgs/by-name/am/amtterm/package.nix
index dd3b15d92bf7..c6ecd87cd74f 100644
--- a/pkgs/by-name/am/amtterm/package.nix
+++ b/pkgs/by-name/am/amtterm/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Intel AMT® SoL client + tools";
     homepage = "https://github.com/kraxel/amtterm";
     license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ kallisti-dev ];
     platforms = lib.platforms.linux;
   };
 })
