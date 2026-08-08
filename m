From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.magic-trace: set to x86_64-linux only
Date: Sat, 08 Aug 2026 20:43:57 +0000
Message-ID: <550599.patch.3d072e88ad52@nixpkgs.nixlore.dev>
In-Reply-To: <550599@nixpkgs.nixlore.dev>
References: <550599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550599/commits/3d072e88ad52d331ebb74c1d14a0b48f353d7e6b
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/magic-trace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/magic-trace/default.nix b/pkgs/development/ocaml-modules/magic-trace/default.nix
index 4debd6a5994c..46d761367c45 100644
--- a/pkgs/development/ocaml-modules/magic-trace/default.nix
+++ b/pkgs/development/ocaml-modules/magic-trace/default.nix
@@ -56,7 +56,7 @@ buildDunePackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.alizter ];
     homepage = "https://github.com/janestreet/magic-trace";
-    platforms = lib.platforms.linux;
+    platforms = [ "x86_64-linux" ];
     mainProgram = "magic-trace";
   };
 })
