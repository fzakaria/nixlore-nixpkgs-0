From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] plikd: fix homepage
Date: Sat, 26 Sep 2026 10:25:21 +0000
Message-ID: <567137.patch.05273f4c59de@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/05273f4c59dee9788633da8431d4c02f139c285a
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plikd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plikd/package.nix b/pkgs/by-name/pl/plikd/package.nix
index 4dc2d6459c03..668e2dde8f6c 100644
--- a/pkgs/by-name/pl/plikd/package.nix
+++ b/pkgs/by-name/pl/plikd/package.nix
@@ -55,7 +55,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Scalable & friendly temporary file upload system";
-    homepage = "https://plik.root.gg/";
+    homepage = "https://github.com/root-gg/plik";
     license = lib.licenses.mit;
     mainProgram = "plikd";
     maintainers = [ ];
