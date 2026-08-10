From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] oniguruma: enable strictDeps
Date: Mon, 10 Aug 2026 12:11:41 +0000
Message-ID: <551108.patch.56fb34c50c82@nixpkgs.nixlore.dev>
In-Reply-To: <551108@nixpkgs.nixlore.dev>
References: <551108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551108/commits/56fb34c50c8290b911d5837d29c3b69d12affe42
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oniguruma/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/on/oniguruma/package.nix b/pkgs/by-name/on/oniguruma/package.nix
index e0484a75461f..38fac4b1a6ae 100644
--- a/pkgs/by-name/on/oniguruma/package.nix
+++ b/pkgs/by-name/on/oniguruma/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   outputBin = "dev"; # onig-config
 
   nativeBuildInputs = [ autoreconfHook ];
+
+  strictDeps = true;
+
   configureFlags = [ "--enable-posix-api=yes" ];
 
   meta = {
