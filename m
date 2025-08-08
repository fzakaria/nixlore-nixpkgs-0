From: "t-monaghan" <tomaghan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sesh: add t-monaghan to maintainers
Date: Fri, 08 Aug 2025 07:34:46 +0000
Message-ID: <431945.patch.92d23e02622b@nixpkgs.nixlore.dev>
In-Reply-To: <431945@nixpkgs.nixlore.dev>
References: <431945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431945/commits/92d23e02622b3f15919cc3081b3943dac26c9dec
X-GitHub-Login: t-monaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sesh/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index 8c7e8dd3a897..d3c8cdaaeed1 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -26,7 +26,10 @@ buildGoModule rec {
     homepage = "https://github.com/joshmedeski/sesh";
     changelog = "https://github.com/joshmedeski/sesh/releases/tag/${src.rev}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ gwg313 ];
+    maintainers = with lib.maintainers; [
+      gwg313
+      t-monaghan
+    ];
     mainProgram = "sesh";
   };
 }
