From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] corretto: restrict to linux platforms
Date: Mon, 02 Mar 2026 07:48:20 +0000
Message-ID: <495733.patch.2b623d0085a5@nixpkgs.nixlore.dev>
In-Reply-To: <495733@nixpkgs.nixlore.dev>
References: <495733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495733/commits/2b623d0085a514d9606c8b0f872a06ae529d3c36
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/mk-corretto.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index ef5bc738e8a4..4a90c0741d83 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -145,6 +145,7 @@ jdk.overrideAttrs (
       license = lib.licenses.gpl2Only;
       description = "Amazon's distribution of OpenJDK";
       maintainers = with lib.maintainers; [ rollf ];
+      platforms = lib.platforms.linux;
       teams = [ ];
     };
   }
