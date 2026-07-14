From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sequoia-sq: add anish to maintainers
Date: Tue, 14 Jul 2026 02:08:54 +0000
Message-ID: <541659.patch.94e565a31d64@nixpkgs.nixlore.dev>
In-Reply-To: <541659@nixpkgs.nixlore.dev>
References: <541659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541659/commits/94e565a31d646629b276a630b3d6ca15707e1abc
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-sq/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index 764f5af492ce..383f556a1ad6 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -79,6 +79,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       minijackson
       doronbehar
       dvn0
+      anish
     ];
     mainProgram = "sq";
   };
