From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] emblem: 1.6.0 -> 1.7.0
Date: Thu, 01 Oct 2026 19:46:42 +0000
Message-ID: <569148.patch.8d7c69be03a5@nixpkgs.nixlore.dev>
In-Reply-To: <569148@nixpkgs.nixlore.dev>
References: <569148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569148/commits/8d7c69be03a53b65e19e336fa9899ee7e3a6128b
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://gitlab.gnome.org/World/design/emblem/-/compare/1.6.0...1.7.0
---
 pkgs/by-name/em/emblem/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/em/emblem/package.nix b/pkgs/by-name/em/emblem/package.nix
index 034c341f9f6b..bceefe648ded 100644
--- a/pkgs/by-name/em/emblem/package.nix
+++ b/pkgs/by-name/em/emblem/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation rec {
   pname = "emblem";
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -26,14 +26,12 @@ stdenv.mkDerivation rec {
     owner = "design";
     repo = "emblem";
     tag = version;
-    hash = "sha256-OqP6KLaDix4hR/AA+lfaMu4nZPqpAKfYzZu7tr+RUJI=";
-    # Temporary workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
+    hash = "sha256-hKsME/edn8E+tKF3TbhqQF7GsRdbvfXprV4fFgHdx6w=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-J00zw8jOeMLjGyn2Gj4TA5vHjIWOw+x/XEIXMyBFMdw=";
+    hash = "sha256-M0z+twxu16FON/OgbG3SCfVYCHAkkfSzf5QTt983MhA=";
   };
 
   nativeBuildInputs = [
