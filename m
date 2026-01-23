From: "Catalin" <catalin.irimie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: 4.22.6 -> 4.22.7
Date: Fri, 23 Jan 2026 16:50:30 +0000
Message-ID: <483116.patch.295e34d00f2a@nixpkgs.nixlore.dev>
In-Reply-To: <483116@nixpkgs.nixlore.dev>
References: <483116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483116/commits/295e34d00f2a99c83d4e544845d2b5742cb859f2
X-GitHub-Login: ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 502dff10a6f9..bfac60f3e9d8 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -79,11 +79,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "samba";
-  version = "4.22.6";
+  version = "4.22.7";
 
   src = fetchurl {
     url = "https://download.samba.org/pub/samba/stable/samba-${finalAttrs.version}.tar.gz";
-    hash = "sha256-jmvrDM6H+zx2OvlMLcIf1HuP0C1Gs8sd6ypy35JZxCU=";
+    hash = "sha256-EhlYEdRUL2YVNukFW0TVjFMCBBK+r6riBeInv3L2pJc=";
   };
 
   outputs = [
