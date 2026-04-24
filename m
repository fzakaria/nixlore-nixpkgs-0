From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] wolfSSL: correct `meta.license`
Date: Fri, 24 Apr 2026 21:33:37 +0000
Message-ID: <513189.patch.1ef14cb759f4@nixpkgs.nixlore.dev>
In-Reply-To: <513189@nixpkgs.nixlore.dev>
References: <513189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513189/commits/1ef14cb759f46d2450c8b92c6a3e5333d3c98c36
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched from `GPL-2.0-or-later` to `GPL-3.0-or-later`
in a CVE‐fixing patch release:

* <https://github.com/wolfSSL/wolfssl/releases/tag/v5.8.2-stable>
* <https://github.com/wolfSSL/wolfssl/commit/629c5b4cf61ac717d40678b5cd65974b42077af6>

I’ll omit my opinion on the wisdom of that decision.

(cherry picked from commit 5c6ab576b399cfe5abfbd8a593a0dee55d8086bf)
---
 pkgs/by-name/wo/wolfssl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/wolfssl/package.nix b/pkgs/by-name/wo/wolfssl/package.nix
index e904c4dfefcc..2e6a0adb0951 100644
--- a/pkgs/by-name/wo/wolfssl/package.nix
+++ b/pkgs/by-name/wo/wolfssl/package.nix
@@ -114,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.wolfssl.com/";
     changelog = "https://github.com/wolfSSL/wolfssl/releases/tag/v${finalAttrs.version}-stable";
     platforms = lib.platforms.all;
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       fab
       vifino
