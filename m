From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.okonomiyaki: mark broken on darwin
Date: Thu, 11 Sep 2025 18:29:14 +0000
Message-ID: <442128.patch.ffcc9f2c5987@nixpkgs.nixlore.dev>
In-Reply-To: <442128@nixpkgs.nixlore.dev>
References: <442128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442128/commits/ffcc9f2c598798bb1ae94964f511f9e9a10e28fe
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.okonomiyaki.aarch64-darwin
---
 pkgs/development/python-modules/okonomiyaki/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/okonomiyaki/default.nix b/pkgs/development/python-modules/okonomiyaki/default.nix
index 812379dda907..365c5ff19265 100644
--- a/pkgs/development/python-modules/okonomiyaki/default.nix
+++ b/pkgs/development/python-modules/okonomiyaki/default.nix
@@ -82,5 +82,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/enthought/okonomiyaki/releases/tag/${src.tag}";
     maintainers = with maintainers; [ genericnerdyusername ];
     license = licenses.bsd3;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
