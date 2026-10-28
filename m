From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtklock-powerbar-module: 4.0.0 -> 5.0.1
Date: Wed, 28 Oct 2026 01:38:32 +0000
Message-ID: <579888.patch.2070a2c8ecad@nixpkgs.nixlore.dev>
In-Reply-To: <579888@nixpkgs.nixlore.dev>
References: <579888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579888/commits/2070a2c8ecad15ac4cdf9c88813ae28d3a6bce49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtklock-powerbar-module/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtklock-powerbar-module/package.nix b/pkgs/by-name/gt/gtklock-powerbar-module/package.nix
index db251f1a0293..9f9b30c9ce7a 100644
--- a/pkgs/by-name/gt/gtklock-powerbar-module/package.nix
+++ b/pkgs/by-name/gt/gtklock-powerbar-module/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtklock-powerbar-module";
-  version = "4.0.0";
+  version = "5.0.1";
 
   src = fetchFromGitHub {
     owner = "jovanlanik";
     repo = "gtklock-powerbar-module";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Zakdta1i0o7S2AbHydlonnh5OMGVgGjB2H/AiHgQT9A=";
+    hash = "sha256-Bz7peVkxNi1vn5uPCpB7nT5J30WAAm22WWYuAhXkNlI=";
   };
 
   nativeBuildInputs = [
