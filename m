From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] diamond: add debtquity as maintainer
Date: Wed, 26 Aug 2026 19:13:19 +0000
Message-ID: <556811.patch.9c78312f6efb@nixpkgs.nixlore.dev>
In-Reply-To: <556811@nixpkgs.nixlore.dev>
References: <556811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556811/commits/9c78312f6efb00589de6f42de3b95f32110be201
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diamond/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diamond/package.nix b/pkgs/by-name/di/diamond/package.nix
index 73ed5c947416..63f58111d6bb 100644
--- a/pkgs/by-name/di/diamond/package.nix
+++ b/pkgs/by-name/di/diamond/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/bbuchfink/diamond";
     changelog = "https://github.com/bbuchfink/diamond/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
   };
 })
