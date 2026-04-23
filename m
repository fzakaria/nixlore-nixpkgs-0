From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ibm-plex: add ners as maintainer
Date: Thu, 23 Apr 2026 13:34:44 +0000
Message-ID: <512780.patch.4cf561b5d3e0@nixpkgs.nixlore.dev>
In-Reply-To: <512780@nixpkgs.nixlore.dev>
References: <512780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512780/commits/4cf561b5d3e076fcfe4f0420d1aad723bf8e7cc5
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibm-plex/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
index b1f48169c21d..92c0f3c5355e 100644
--- a/pkgs/by-name/ib/ibm-plex/package.nix
+++ b/pkgs/by-name/ib/ibm-plex/package.nix
@@ -44,6 +44,7 @@ stdenvNoCC.mkDerivation {
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
+      ners
       romildo
       ryanccn
     ];
