From: "Noah Biewesch" <dev@noahbiewesch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgbackup: add noahbiewesch as maintainer
Date: Wed, 15 Jul 2026 17:11:48 +0000
Message-ID: <542298.patch.e05779bffcec@nixpkgs.nixlore.dev>
In-Reply-To: <542298@nixpkgs.nixlore.dev>
References: <542298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542298/commits/e05779bffcec2dff2710b1d27b55452ee8ea35f0
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/borgbackup/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/borgbackup/package.nix b/pkgs/by-name/bo/borgbackup/package.nix
index 9300650bace2..4654a67c8561 100644
--- a/pkgs/by-name/bo/borgbackup/package.nix
+++ b/pkgs/by-name/bo/borgbackup/package.nix
@@ -165,6 +165,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     mainProgram = "borg";
     maintainers = with lib.maintainers; [
       dotlambda
+      noahbiewesch
     ];
   };
 })
