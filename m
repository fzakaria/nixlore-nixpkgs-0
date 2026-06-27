From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.xstatic-asciinema-player: fix meta.homepage URL
Date: Sat, 27 Jun 2026 12:25:36 +0000
Message-ID: <536019.patch.f101a8b6084e@nixpkgs.nixlore.dev>
In-Reply-To: <536019@nixpkgs.nixlore.dev>
References: <536019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536019/commits/f101a8b6084ef6375c54caf54d47bfa739c176fa
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xstatic-asciinema-player/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
index 595c898b9b92..c46ae917ccef 100644
--- a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
+++ b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "xstatic.pkg.asciinema_player" ];
 
   meta = {
-    homepage = "https://github.com/python-xstatic/asciinema-player";
+    homepage = "https://github.com/xstatic-py/xstatic-asciinema-player";
     description = "Asciinema-player packaged for python";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ aither64 ];
