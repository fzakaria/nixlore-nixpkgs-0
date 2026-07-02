From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazydocker: add yvnth as maintainer
Date: Thu, 02 Jul 2026 13:47:26 +0000
Message-ID: <537806.patch.22e4bd92d2a8@nixpkgs.nixlore.dev>
In-Reply-To: <537806@nixpkgs.nixlore.dev>
References: <537806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537806/commits/22e4bd92d2a8852d91fbe4df0e862f92f10c4bb5
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazydocker/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/lazydocker/package.nix b/pkgs/by-name/la/lazydocker/package.nix
index 99171a46f077..db5312136836 100644
--- a/pkgs/by-name/la/lazydocker/package.nix
+++ b/pkgs/by-name/la/lazydocker/package.nix
@@ -44,6 +44,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       das-g
+      yvnth
     ];
     mainProgram = "lazydocker";
   };
