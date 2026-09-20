From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] cabin: fix homepage
Date: Sun, 20 Sep 2026 03:09:20 +0000
Message-ID: <565116.patch.9bc7e628e4cf@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/9bc7e628e4cf7dbfdf40a2b3ff8575cb1b767ec7
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cabin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cabin/package.nix b/pkgs/by-name/ca/cabin/package.nix
index 53869193e01a..fa1c758ea3d3 100644
--- a/pkgs/by-name/ca/cabin/package.nix
+++ b/pkgs/by-name/ca/cabin/package.nix
@@ -38,7 +38,7 @@ stdenvNoCC.mkDerivation rec {
       adjusted. The curved stem endings have a 10 degree angle. E and F have
       shorter center arms. M is splashed.
     '';
-    homepage = "http://www.impallari.com/cabin";
+    homepage = "https://github.com/impallari/Cabin";
     license = lib.licenses.ofl;
     maintainers = [ ];
     platforms = lib.platforms.all;
