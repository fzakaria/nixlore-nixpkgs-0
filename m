From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] statix: add progrm_jarvis to maintainers
Date: Mon, 08 Dec 2025 18:21:13 +0000
Message-ID: <469055.patch.1b0fe557b813@nixpkgs.nixlore.dev>
In-Reply-To: <469055@nixpkgs.nixlore.dev>
References: <469055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469055/commits/1b0fe557b81355fa6cf3d8e2f89484080f253f5d
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/statix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
index 14a142581fea..e3feff3d0bc7 100644
--- a/pkgs/by-name/st/statix/package.nix
+++ b/pkgs/by-name/st/statix/package.nix
@@ -34,6 +34,7 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "statix";
     maintainers = with maintainers; [
       nerdypepper
+      progrm_jarvis
     ];
   };
 }
