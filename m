From: "William" <baduhai@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: added baduhai as maintainer of valent
Date: Wed, 22 Oct 2025 17:04:15 +0000
Message-ID: <454607.patch.ec5a0cab7b1f@nixpkgs.nixlore.dev>
In-Reply-To: <454607@nixpkgs.nixlore.dev>
References: <454607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454607/commits/ec5a0cab7b1f1df3a417d4e330c8fc4ff4bea502
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valent/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/valent/package.nix b/pkgs/by-name/va/valent/package.nix
index 67dd97493e1a..b52e9067eed9 100644
--- a/pkgs/by-name/va/valent/package.nix
+++ b/pkgs/by-name/va/valent/package.nix
@@ -94,7 +94,10 @@ stdenv.mkDerivation (finalAttrs: rec {
       cc0
       cc-by-sa-30
     ];
-    maintainers = with lib.maintainers; [ aleksana ];
+    maintainers = with lib.maintainers; [
+      aleksana
+      baduhai
+    ];
     platforms = lib.platforms.linux;
   };
 })
