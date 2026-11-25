From: "Edwin Hao" <22416373@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remotecrab: set __structuredAttrs and strictDeps (nixpkgs-vet)
Date: Wed, 25 Nov 2026 11:26:17 +0000
Message-ID: <592997.patch.9377467d343c@nixpkgs.nixlore.dev>
In-Reply-To: <592997@nixpkgs.nixlore.dev>
References: <592997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592997/commits/9377467d343c1f0c02b558c7545cce13e692c317
X-GitHub-Login: edwin-hao-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remotecrab/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/remotecrab/package.nix b/pkgs/by-name/re/remotecrab/package.nix
index a3c7a6552b98..b875d5e3b1d3 100644
--- a/pkgs/by-name/re/remotecrab/package.nix
+++ b/pkgs/by-name/re/remotecrab/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "remotecrab";
   version = "1.4.5";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     name = "RemoteCrab.dmg";
     url = "https://vgoapp.com/downloads/RemoteCrab-${finalAttrs.version}.dmg";
