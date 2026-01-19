From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazaar: 0.7.3 -> 0.7.5
Date: Mon, 19 Jan 2026 20:14:23 +0000
Message-ID: <481741.patch.5a7fe875bc7f@nixpkgs.nixlore.dev>
In-Reply-To: <481741@nixpkgs.nixlore.dev>
References: <481741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481741/commits/5a7fe875bc7ff256e436887a7f7edf8f6e94a8da
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazaar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index ac2d8b37cb26..f8ab2293e67b 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bazaar";
-  version = "0.7.3";
+  version = "0.7.5";
 
   src = fetchFromGitHub {
     owner = "kolunmi";
     repo = "bazaar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T0HQ1bjH2nd9+BJAvhSNcpYp25Jt0sNZxKeTY7EfsSw=";
+    hash = "sha256-c6mAWnX0iKXJqOxe/kgUqmXXVKO7ZEI+vKoYLKOuNos=";
   };
 
   nativeBuildInputs = [
