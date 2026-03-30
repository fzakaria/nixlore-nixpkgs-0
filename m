From: "Thies Oelerich" <thies.oelerich@tuwien.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] plotjuggler: set maintainer to toel
Date: Mon, 30 Mar 2026 14:11:44 +0000
Message-ID: <505016.patch.2a4cf4d7522e@nixpkgs.nixlore.dev>
In-Reply-To: <505016@nixpkgs.nixlore.dev>
References: <505016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505016/commits/2a4cf4d7522e15a635bedecebf40d0693bbc773e
X-GitHub-Login: Thieso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/robotics/plotjuggler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/robotics/plotjuggler/default.nix b/pkgs/applications/science/robotics/plotjuggler/default.nix
index 5a0bac83a2ab..7bef5f50fe43 100644
--- a/pkgs/applications/science/robotics/plotjuggler/default.nix
+++ b/pkgs/applications/science/robotics/plotjuggler/default.nix
@@ -209,7 +209,7 @@ mkDerivation rec {
     homepage = "https://www.plotjuggler.io/";
     description = "Fast, intuitive and extensible time series visualization tool.";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ bouk ];
+    maintainers = with maintainers; [ toel ];
     platforms = platforms.unix;
   };
 }
