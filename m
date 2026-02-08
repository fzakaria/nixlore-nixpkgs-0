From: =?utf-8?q?Tom=C3=A1=C5=A1_=C4=8Carneck=C3=BD?= <tomc@caurea.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odiff: verified to work on darwin
Date: Sun, 08 Feb 2026 22:35:33 +0000
Message-ID: <488512.patch.465a3c704b02@nixpkgs.nixlore.dev>
In-Reply-To: <488512@nixpkgs.nixlore.dev>
References: <488512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488512/commits/465a3c704b02ea6c26797296ec0f29ffe5473b5d
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odiff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/od/odiff/package.nix b/pkgs/by-name/od/odiff/package.nix
index 4aca5a474e5f..ddb2ca5aac25 100644
--- a/pkgs/by-name/od/odiff/package.nix
+++ b/pkgs/by-name/od/odiff/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/dmtrKovalenko/odiff/releases";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ddogfoodd ];
-    platforms = lib.platforms.linux;
+    platforms = (lib.platforms.linux ++ lib.platforms.darwin);
     mainProgram = "odiff";
   };
 })
