From: "PierreBorine" <git@thecakeis.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprscratch: 0.6.5 -> 0.7.0
Date: Sun, 08 Nov 2026 19:04:12 +0000
Message-ID: <585051.patch.3a061b1e2238@nixpkgs.nixlore.dev>
In-Reply-To: <585051@nixpkgs.nixlore.dev>
References: <585051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585051/commits/3a061b1e2238efde93cb574a3e37057dff39c3db
X-GitHub-Login: PierreBorine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprscratch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprscratch/package.nix b/pkgs/by-name/hy/hyprscratch/package.nix
index df2912956959..535fbd158879 100644
--- a/pkgs/by-name/hy/hyprscratch/package.nix
+++ b/pkgs/by-name/hy/hyprscratch/package.nix
@@ -7,17 +7,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprscratch";
-  version = "0.6.5";
+  version = "0.7.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "sashetophizika";
     repo = "hyprscratch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y3OnhY3GzHhxabxOcXWP5PJ/HZhaNOO0UgYM5Kzqkc8=";
+    hash = "sha256-0zSlqkPXu+IBpS4bnkzwaieIzSYbIgpT0mtVwrsas9Y=";
   };
 
-  cargoHash = "sha256-Sms+Nx2xQilN9IROVyuO1pl7fFGF8LYN6EhFcYQBLQs=";
+  cargoHash = "sha256-UImnXfkn9LBEywbm/sud1obXSn99HZmxNWBEYIqUhn0=";
 
   nativeBuildInputs = [ versionCheckHook ];
 
