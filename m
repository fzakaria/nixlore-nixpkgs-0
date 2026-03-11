From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gotenberg: add maintainer videl
Date: Wed, 11 Mar 2026 20:51:49 +0000
Message-ID: <499022.patch.35f25eb87ace@nixpkgs.nixlore.dev>
In-Reply-To: <499022@nixpkgs.nixlore.dev>
References: <499022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499022/commits/35f25eb87ace8ff15f3eb6b2a06845d5f21e5e06
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotenberg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index ea1afb5c0fd9..f23a77461a10 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -114,6 +114,6 @@ buildGo125Module rec {
     homepage = "https://gotenberg.dev";
     changelog = "https://github.com/gotenberg/gotenberg/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ videl ];
   };
 }
