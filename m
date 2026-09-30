From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] servo: remove maintainer hexa
Date: Wed, 30 Sep 2026 14:50:56 +0000
Message-ID: <568688.patch.59ae40c57adc@nixpkgs.nixlore.dev>
In-Reply-To: <568688@nixpkgs.nixlore.dev>
References: <568688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568688/commits/59ae40c57adc513441106013b4329424f1dc4749
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/by-name/se/servo/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 53714ecea8fe..1f2b79ea74b1 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -187,7 +187,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://servo.org";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
-      hexa
       niklaskorz
     ];
     teams = with lib.teams; [ ngi ];
