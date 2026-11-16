From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psitransfer: 2.4.4 -> 2.4.6
Date: Mon, 16 Nov 2026 11:37:11 +0000
Message-ID: <588975.patch.839eaae47c5f@nixpkgs.nixlore.dev>
In-Reply-To: <588975@nixpkgs.nixlore.dev>
References: <588975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588975/commits/839eaae47c5f9d93aa345695d46c5ed944162efb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psitransfer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ps/psitransfer/package.nix b/pkgs/by-name/ps/psitransfer/package.nix
index 7182ebd7f24c..41f7648970f5 100644
--- a/pkgs/by-name/ps/psitransfer/package.nix
+++ b/pkgs/by-name/ps/psitransfer/package.nix
@@ -8,22 +8,22 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "psitransfer";
-  version = "2.4.4";
+  version = "2.4.6";
 
   src = fetchFromGitHub {
     owner = "psi-4ward";
     repo = "psitransfer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A26Mse69+ChyqUKhx5TlIdZYVC5e5bOPQ4DX8eVKcHw=";
+    hash = "sha256-ezrDzMWKIP7SXHgSifwtGNjvaHAX6Yfk95vYjleT8+w=";
   };
 
-  npmDepsHash = "sha256-IgPqX6nxxTWA6gLr2NP42vnGS+e98mWUWBIMSsIriRY=";
+  npmDepsHash = "sha256-kxco70h2Gy3ldjUY93d6i7XpmJXulgjfmbt2lYhmvSo=";
 
   app = buildNpmPackage {
     pname = "psitransfer-app";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-PpUO1u7TcH8ZcTekLcGOn07EnCHqUlbEMS/YzMLSMAs=";
+    npmDepsHash = "sha256-vbb7GGWiYt5ZqqFuEpJTO55oNJ+G5Lu0mXJQM1l7c/E=";
 
     postPatch = ''
       # https://github.com/psi-4ward/psitransfer/pull/284
