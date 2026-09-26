From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] gowebly: fix homepage
Date: Sat, 26 Sep 2026 10:26:41 +0000
Message-ID: <567139.patch.b3341f1bd5f7@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/b3341f1bd5f7d707075ceb2cd654919b9f60851d
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gowebly/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gowebly/package.nix b/pkgs/by-name/go/gowebly/package.nix
index ae484dc3f453..4dde6bcf3657 100644
--- a/pkgs/by-name/go/gowebly/package.nix
+++ b/pkgs/by-name/go/gowebly/package.nix
@@ -60,7 +60,7 @@ buildGoModule rec {
       with Go on the backend, using htmx, hyperscript or Alpine.js,
       and the most popular CSS frameworks on the frontend.
     '';
-    homepage = "https://gowebly.org";
+    homepage = "https://github.com/gowebly/gowebly";
     changelog = "https://github.com/gowebly/gowebly/releases/tag/v${version}";
     license = lib.licenses.asl20;
     mainProgram = "gowebly";
