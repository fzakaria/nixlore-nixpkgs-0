From: "skyblocknooobb" <106971790+skyblocknooobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] helium: remove from all-packages.nix
Date: Tue, 19 May 2026 08:55:12 +0000
Message-ID: <521873.patch.b18e27afcee7@nixpkgs.nixlore.dev>
In-Reply-To: <521873@nixpkgs.nixlore.dev>
References: <521873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521873/commits/b18e27afcee7629b63478a9f012a017645275158
X-GitHub-Login: skyblocknooobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0d06018f77f..16044b061ce7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9457,8 +9457,6 @@ with pkgs;
 
   heimer = libsForQt5.callPackage ../applications/misc/heimer { };
   
-  helium = callPackage ../applications/networking/browsers/helium { };
-
   hydrogen-web-unwrapped =
     callPackage ../applications/networking/instant-messengers/hydrogen-web/unwrapped.nix
       { };
