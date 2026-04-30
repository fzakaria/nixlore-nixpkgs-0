From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] autokey: add iamanaws as maintainer
Date: Thu, 30 Apr 2026 03:29:12 +0000
Message-ID: <514936.patch.cd372129aa6b@nixpkgs.nixlore.dev>
In-Reply-To: <514936@nixpkgs.nixlore.dev>
References: <514936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514936/commits/cd372129aa6ba82aabe859479448f335c755090c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autokey/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/autokey/package.nix b/pkgs/by-name/au/autokey/package.nix
index bfe5ebe550dd..1fd01249abf9 100644
--- a/pkgs/by-name/au/autokey/package.nix
+++ b/pkgs/by-name/au/autokey/package.nix
@@ -70,7 +70,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/autokey/autokey";
     description = "Desktop automation utility for Linux and X11";
     license = with lib.licenses; [ gpl3 ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iamanaws ];
     platforms = lib.platforms.linux;
   };
 })
