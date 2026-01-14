From: "Elias Chokeir" <112160364+ltpie123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add maintainer to lazymake package
Date: Wed, 14 Jan 2026 00:48:46 +0000
Message-ID: <479887.patch.ca7c6429889a@nixpkgs.nixlore.dev>
In-Reply-To: <479887@nixpkgs.nixlore.dev>
References: <479887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479887/commits/ca7c6429889a42bfeba76c51419e564f642b7461
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazymake/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lazymake/package.nix b/pkgs/by-name/la/lazymake/package.nix
index 2db7214044ed..f9e6152ae9b6 100644
--- a/pkgs/by-name/la/lazymake/package.nix
+++ b/pkgs/by-name/la/lazymake/package.nix
@@ -36,7 +36,7 @@ buildGoModule rec {
     homepage = "https://github.com/rshelekhov/lazymake";
     changelog = "https://github.com/rshelekhov/lazymake/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ ltpie123 ];
     mainProgram = "lazymake";
     platforms = lib.platforms.unix;
   };
