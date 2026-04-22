From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubeshark: add miniharinn to maintainers
Date: Wed, 22 Apr 2026 08:32:44 +0000
Message-ID: <512296.patch.f6c950452318@nixpkgs.nixlore.dev>
In-Reply-To: <512296@nixpkgs.nixlore.dev>
References: <512296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512296/commits/f6c950452318f8200ce047cfa53e968b4d081840
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubeshark/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ku/kubeshark/package.nix b/pkgs/by-name/ku/kubeshark/package.nix
index b6d480e5ba97..9ccb2474030a 100644
--- a/pkgs/by-name/ku/kubeshark/package.nix
+++ b/pkgs/by-name/ku/kubeshark/package.nix
@@ -75,6 +75,7 @@ buildGoModule (finalAttrs: {
     '';
     maintainers = with lib.maintainers; [
       qjoly
+      miniharinn
     ];
   };
 })
