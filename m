From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] par2cmdline: add tallesCoelho as maintainer
Date: Thu, 13 Aug 2026 00:05:49 +0000
Message-ID: <552070.patch.99b9a9311316@nixpkgs.nixlore.dev>
In-Reply-To: <552070@nixpkgs.nixlore.dev>
References: <552070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552070/commits/99b9a9311316b3ab062055ee16ca984ee8e2fe69
X-GitHub-Login: tallesCoelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/par2cmdline/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/par2cmdline/package.nix b/pkgs/by-name/pa/par2cmdline/package.nix
index dcc61de8a37e..a2338a57eddd 100644
--- a/pkgs/by-name/pa/par2cmdline/package.nix
+++ b/pkgs/by-name/pa/par2cmdline/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
       any kind of file.
     '';
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tallesCoelho ];
     platforms = lib.platforms.all;
   };
 })
