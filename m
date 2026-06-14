From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] run0-sudo-shim: adopt by kuflierl; adopt by grimmauld
Date: Sun, 14 Jun 2026 17:55:27 +0000
Message-ID: <531733.patch.23368bc7a4de@nixpkgs.nixlore.dev>
In-Reply-To: <531733@nixpkgs.nixlore.dev>
References: <531733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531733/commits/23368bc7a4de044b5997bd9bb2d46a0715454a95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f33c86ea293a315d0d89b2c2a26996981b2d0da)
---
 pkgs/by-name/ru/run0-sudo-shim/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
index fe131cb291b2..937d0da8bfae 100644
--- a/pkgs/by-name/ru/run0-sudo-shim/package.nix
+++ b/pkgs/by-name/ru/run0-sudo-shim/package.nix
@@ -39,6 +39,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       zimward
+      kuflierl
+      grimmauld
     ];
   };
 })
