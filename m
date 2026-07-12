From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] yams: adopt by acidbong
Date: Sun, 12 Jul 2026 05:55:35 +0000
Message-ID: <540960.patch.ebacc39c0b83@nixpkgs.nixlore.dev>
In-Reply-To: <540960@nixpkgs.nixlore.dev>
References: <540960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540960/commits/ebacc39c0b83efe74f617d555c82422b07f6a5d5
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yams/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yams/package.nix b/pkgs/by-name/ya/yams/package.nix
index f4bc337dbb2e..4f53eb13eada 100644
--- a/pkgs/by-name/ya/yams/package.nix
+++ b/pkgs/by-name/ya/yams/package.nix
@@ -33,6 +33,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Last.FM scrobbler for MPD";
     mainProgram = "yams";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      acidbong
+    ];
   };
 })
