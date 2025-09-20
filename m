From: "Henrique Oliveira" <ho.henrique@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcu: add co-maintainer
Date: Sat, 20 Sep 2025 14:21:59 +0000
Message-ID: <444651.patch.4abba235ca04@nixpkgs.nixlore.dev>
In-Reply-To: <444651@nixpkgs.nixlore.dev>
References: <444651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444651/commits/4abba235ca04f6b834b6e95ba622feb13f4897e6
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rcu/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 6ce7d03ac7b9..84d75189df4f 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -189,7 +189,10 @@ python3Packages.buildPythonApplication rec {
     description = "All-in-one offline/local management software for reMarkable e-paper tablets";
     homepage = "http://www.davisr.me/projects/rcu/";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
+    maintainers = with lib.maintainers; [
+      OPNA2608
+      m0streng0
+    ];
     hydraPlatforms = [ ]; # requireFile used as src
   };
 }
