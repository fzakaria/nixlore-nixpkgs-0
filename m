From: "Mohammed" <88824957+m7medVision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] maintainers: remove maintainers
Date: Fri, 30 Jan 2026 15:32:23 +0000
Message-ID: <485372.patch.2e2398b2135f@nixpkgs.nixlore.dev>
In-Reply-To: <485372@nixpkgs.nixlore.dev>
References: <485372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485372/commits/2e2398b2135f804bc566af9b971501efe67a5619
X-GitHub-Login: m7medVision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazycommit/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/la/lazycommit/package.nix b/pkgs/by-name/la/lazycommit/package.nix
index 8e3c7650eaa7..b590d705fdd0 100644
--- a/pkgs/by-name/la/lazycommit/package.nix
+++ b/pkgs/by-name/la/lazycommit/package.nix
@@ -38,11 +38,7 @@ buildGoModule rec {
     changelog = "https://github.com/m7medvision/lazycommit/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
-      equirosa
-      khaneliman
-      starsep
-      sigmasquadron
+      m7medvision
     ];
     mainProgram = "lazycommit";
   };
