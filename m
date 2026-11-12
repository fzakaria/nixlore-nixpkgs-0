From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-docs: 6.0.4 -> 6.0.4-preprod
Date: Thu, 12 Nov 2026 09:41:55 +0000
Message-ID: <587091.patch.09e6178dbebe@nixpkgs.nixlore.dev>
In-Reply-To: <587091@nixpkgs.nixlore.dev>
References: <587091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587091/commits/09e6178dbebe69f9d60fce94ab8b6eae794dd89e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lasuite-docs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index e5d1184d14d3..2fcfa5337d4c 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -11,7 +11,7 @@
   yarnConfigHook,
 }:
 let
-  version = "6.0.4";
+  version = "6.0.4-preprod";
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
