From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dnscrypt-proxy: add maintainer
Date: Wed, 21 Oct 2026 04:35:41 +0000
Message-ID: <576681.patch.c893e93d0a91@nixpkgs.nixlore.dev>
In-Reply-To: <576681@nixpkgs.nixlore.dev>
References: <576681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576681/commits/c893e93d0a9101b82d92116495256c4da70aa698
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index d5ccec3c9e7e..d52c5b80e1ff 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -42,6 +42,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://dnscrypt.info/";
     maintainers = with lib.maintainers; [
       atemu
+      magicquark
       waynr
     ];
     mainProgram = "dnscrypt-proxy";
