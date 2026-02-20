From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sddm-astronaut: add qweered as maintainer
Date: Fri, 20 Feb 2026 01:33:27 +0000
Message-ID: <492325.patch.0415b16d1f05@nixpkgs.nixlore.dev>
In-Reply-To: <492325@nixpkgs.nixlore.dev>
References: <492325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492325/commits/0415b16d1f0562b7bfdce74574b29c1b829d07b1
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sddm-astronaut/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
index e9d40df6b35a..47690d708fa5 100644
--- a/pkgs/by-name/sd/sddm-astronaut/package.nix
+++ b/pkgs/by-name/sd/sddm-astronaut/package.nix
@@ -57,6 +57,7 @@ stdenvNoCC.mkDerivation {
     maintainers = with lib.maintainers; [
       danid3v
       uxodb
+      qweered
     ];
   };
 }
