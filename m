From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dnscrypt-proxy: add meta.changelog
Date: Wed, 25 Nov 2026 23:34:12 +0000
Message-ID: <593341.patch.38ad3c88ad58@nixpkgs.nixlore.dev>
In-Reply-To: <593341@nixpkgs.nixlore.dev>
References: <593341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593341/commits/38ad3c88ad58e7eb17a29dbd567880c6c64ab985
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index 92dfe06dadff..ba9144f278f9 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -36,8 +36,8 @@ buildGoModule (finalAttrs: {
   passthru.tests = { inherit (nixosTests) dnscrypt-proxy; };
 
   meta = {
+    changelog = "https://github.com/DNSCrypt/dnscrypt-proxy/blob/${finalAttrs.version}/ChangeLog";
     description = "Tool that provides secure DNS resolution";
-
     license = lib.licenses.isc;
     homepage = "https://dnscrypt.info/";
     maintainers = with lib.maintainers; [
