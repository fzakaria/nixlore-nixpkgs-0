From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] intel-oneapi-toolkit: add kilyanni as maintainer
Date: Thu, 25 Jun 2026 16:11:19 +0000
Message-ID: <535322.patch.671123705f14@nixpkgs.nixlore.dev>
In-Reply-To: <535322@nixpkgs.nixlore.dev>
References: <535322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535322/commits/671123705f14f443e89353053b4eefb7f1a0e2dc
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-oneapi-toolkit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
index 453ebdbe2e92..1d75f25e20fa 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
@@ -328,6 +328,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       balsoft
+      kilyanni
     ];
     platforms = [ "x86_64-linux" ];
   };
