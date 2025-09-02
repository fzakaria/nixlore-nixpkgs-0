From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wrkflw: add tebriel as maintainer
Date: Tue, 02 Sep 2025 19:03:07 +0000
Message-ID: <439683.patch.f52a81e42e1c@nixpkgs.nixlore.dev>
In-Reply-To: <439683@nixpkgs.nixlore.dev>
References: <439683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439683/commits/f52a81e42e1cfea3d845bfea4ebcfd927f4935f9
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrkflw/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wr/wrkflw/package.nix b/pkgs/by-name/wr/wrkflw/package.nix
index 52049c242a0f..3ea67f6f612a 100644
--- a/pkgs/by-name/wr/wrkflw/package.nix
+++ b/pkgs/by-name/wr/wrkflw/package.nix
@@ -40,6 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       awwpotato
       FKouhai
+      tebriel
     ];
     mainProgram = "wrkflw";
   };
