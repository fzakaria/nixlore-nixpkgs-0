From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bird3: add stepbrobd to maintainers
Date: Mon, 30 Nov 2026 19:18:23 +0000
Message-ID: <595742.patch.00d3c0295679@nixpkgs.nixlore.dev>
In-Reply-To: <595742@nixpkgs.nixlore.dev>
References: <595742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595742/commits/00d3c0295679a08697ab1318bd5541e20eae2225
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bird3/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bird3/package.nix b/pkgs/by-name/bi/bird3/package.nix
index 077982555a73..b15269b28ae6 100644
--- a/pkgs/by-name/bi/bird3/package.nix
+++ b/pkgs/by-name/bi/bird3/package.nix
@@ -57,7 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "BIRD Internet Routing Daemon";
     homepage = "https://bird.nic.cz/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ herbetom ];
+    maintainers = with lib.maintainers; [
+      herbetom
+      stepbrobd
+    ];
     platforms = lib.platforms.linux;
   };
 })
