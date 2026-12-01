From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bird3: add stepbrobd to maintainers
Date: Tue, 01 Dec 2026 02:06:06 +0000
Message-ID: <595906.patch.3fe1503cb322@nixpkgs.nixlore.dev>
In-Reply-To: <595906@nixpkgs.nixlore.dev>
References: <595906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595906/commits/3fe1503cb32216eeae2098ece8251f9d504a5587
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 00d3c0295679a08697ab1318bd5541e20eae2225)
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
