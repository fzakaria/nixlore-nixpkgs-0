From: "lignus" <64274485+linnnus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-viewer: add project homepage
Date: Sat, 02 Aug 2025 12:59:04 +0000
Message-ID: <430366.patch.0a877d70adef@nixpkgs.nixlore.dev>
In-Reply-To: <430366@nixpkgs.nixlore.dev>
References: <430366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430366/commits/0a877d70adef740b4a52d2e3bd68291241b18cc3
X-GitHub-Login: linnnus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virt-viewer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/virt-viewer/package.nix b/pkgs/by-name/vi/virt-viewer/package.nix
index 999489c0f61f..4f08bc08e0fd 100644
--- a/pkgs/by-name/vi/virt-viewer/package.nix
+++ b/pkgs/by-name/vi/virt-viewer/package.nix
@@ -103,6 +103,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    homepage = "https://virt-manager.org/";
     description = "Viewer for remote virtual machines";
     maintainers = with maintainers; [
       raskin
