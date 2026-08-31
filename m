From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-java: 1.26.1 -> 1.56.0
Date: Mon, 31 Aug 2026 21:17:25 +0000
Message-ID: <558556.patch.2ec80b071139@nixpkgs.nixlore.dev>
In-Reply-To: <558556@nixpkgs.nixlore.dev>
References: <558556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558556/commits/2ec80b0711393ec90c3ab17ed9118e94ac0042f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-java/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coc-java/package.nix b/pkgs/by-name/co/coc-java/package.nix
index 48cc8ca2a813..3ae05f197911 100644
--- a/pkgs/by-name/co/coc-java/package.nix
+++ b/pkgs/by-name/co/coc-java/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "coc-java";
-  version = "1.26.1";
+  version = "1.56.0";
 
   src = fetchFromGitHub {
     owner = "neoclide";
     repo = "coc-java";
     tag = finalAttrs.version;
-    hash = "sha256-OKqZk1pt8qt6O+kHYdhAAha5S8YTJBFQPn7oIrjGZgI=";
+    hash = "sha256-ez2ZFFiHy4p56RT0RvdimSiX5SCPYzkn5FS3armOy/0=";
   };
 
-  npmDepsHash = "sha256-FF7EAf6SvO1sGMIE8FCS7MbnpVwVUwVg0SVUsX+i7zg=";
+  npmDepsHash = "sha256-GtRvLza13eB/jM1O7PIqKC9atp8s8dD6qHEPhd2S7Ds=";
 
   passthru.updateScript = nix-update-script { };
 
