From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dash-mpd-cli: use structuredAttrs
Date: Sun, 17 May 2026 23:23:22 +0000
Message-ID: <521395.patch.fa53808e0aaa@nixpkgs.nixlore.dev>
In-Reply-To: <521395@nixpkgs.nixlore.dev>
References: <521395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521395/commits/fa53808e0aaa89726c324495824d6c05e13f928e
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dash-mpd-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
index 6231c59aeeb1..2727ac78ec5b 100644
--- a/pkgs/by-name/da/dash-mpd-cli/package.nix
+++ b/pkgs/by-name/da/dash-mpd-cli/package.nix
@@ -35,6 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-MmZwiH1Qzb5MiwhEYsCVo4xD5YmJ+mObpkgc6J0sfuw=";
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     protobuf
