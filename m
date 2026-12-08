From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.vegdata: fix build
Date: Tue, 08 Dec 2026 10:41:32 +0000
Message-ID: <599177.patch.0b273d7ffd61@nixpkgs.nixlore.dev>
In-Reply-To: <599177@nixpkgs.nixlore.dev>
References: <599177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599177/commits/0b273d7ffd6146eeca382c96a0671cff7b34e842
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..06baa04294f3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2145,6 +2145,7 @@ let
     "systemPipeShiny"
     "tabs"
     "teal_code"
+    "vegdata"
     "wppi"
     # keep-sorted end
   ];
