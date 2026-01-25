From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] caido: 0.53.1 -> 0.55.1
Date: Sun, 25 Jan 2026 19:00:12 +0000
Message-ID: <483724.patch.9eacf1415b8b@nixpkgs.nixlore.dev>
In-Reply-To: <483724@nixpkgs.nixlore.dev>
References: <483724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483724/commits/9eacf1415b8bf74a0c3afd75d743e8d5a5cda86e
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caido/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
index 0b7148069114..7d9d7e37fe05 100644
--- a/pkgs/by-name/ca/caido/package.nix
+++ b/pkgs/by-name/ca/caido/package.nix
@@ -16,7 +16,7 @@ let
     "cli"
     "desktop"
   ];
-  version = "0.53.1";
+  version = "0.55.1";
 
   system = stdenv.hostPlatform.system;
   isLinux = stdenv.isLinux;
