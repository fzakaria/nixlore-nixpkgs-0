From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] getopt: adopt
Date: Thu, 24 Sep 2026 21:16:23 +0000
Message-ID: <566647.patch.993aec459e53@nixpkgs.nixlore.dev>
In-Reply-To: <566647@nixpkgs.nixlore.dev>
References: <566647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566647/commits/993aec459e53999b2c5faddef615cf854e21f131
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/getopt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/getopt/package.nix b/pkgs/by-name/ge/getopt/package.nix
index e0eada007285..8f29cfc2b5ba 100644
--- a/pkgs/by-name/ge/getopt/package.nix
+++ b/pkgs/by-name/ge/getopt/package.nix
@@ -33,5 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Parses command-line arguments from shell scripts";
     mainProgram = "getopt";
     license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ coolcuber ];
   };
 })
