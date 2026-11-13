From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] verilator: add maintainer evanwporter
Date: Fri, 13 Nov 2026 06:47:48 +0000
Message-ID: <587534.patch.043f7acadd8e@nixpkgs.nixlore.dev>
In-Reply-To: <587534@nixpkgs.nixlore.dev>
References: <587534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587534/commits/043f7acadd8ef377b728d7a2f3f971595f3de510
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verilator/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/verilator/package.nix b/pkgs/by-name/ve/verilator/package.nix
index 452a23dc0021..b0bd2372d0b3 100644
--- a/pkgs/by-name/ve/verilator/package.nix
+++ b/pkgs/by-name/ve/verilator/package.nix
@@ -104,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       thoughtpolice
       karstx
+      evanwporter
     ];
   };
 })
