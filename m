From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ee: adopt
Date: Thu, 04 Sep 2025 13:45:49 +0000
Message-ID: <440169.patch.500ec2fc673d@nixpkgs.nixlore.dev>
In-Reply-To: <440169@nixpkgs.nixlore.dev>
References: <440169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440169/commits/500ec2fc673da5e0d670129dff04b50c94c4038d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ee/ee/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ee/ee/package.nix b/pkgs/by-name/ee/ee/package.nix
index efe71101b186..0b4707c79499 100644
--- a/pkgs/by-name/ee/ee/package.nix
+++ b/pkgs/by-name/ee/ee/package.nix
@@ -48,5 +48,6 @@ stdenv.mkDerivation {
     license = lib.licenses.bsd2;
     platforms = lib.platforms.unix;
     mainProgram = "ee";
+    maintainers = with lib.maintainers; [ qweered ];
   };
 }
