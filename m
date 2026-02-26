From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/67] vikunja-desktop: migrate from fetcherVersion = 1 to fetcherVersion = 3
Date: Thu, 26 Feb 2026 01:46:56 +0000
Message-ID: <494210.patch.c99c9314adf4@nixpkgs.nixlore.dev>
In-Reply-To: <494210@nixpkgs.nixlore.dev>
References: <494210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494210/commits/c99c9314adf4d12aeaa9f087ade47cdf38f0ced7
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vikunja-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
index cdc83367027b..17cf3c455c2c 100644
--- a/pkgs/by-name/vi/vikunja-desktop/package.nix
+++ b/pkgs/by-name/vi/vikunja-desktop/package.nix
@@ -39,8 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
       sourceRoot
       pnpmInstallFlags
       ;
-    fetcherVersion = 1;
-    hash = "sha256-9KPQaRLep4n+2b9mk8KQoK22zdlMFrCb1VT6SEHxanQ=";
+    fetcherVersion = 3;
+    hash = "sha256-Auex4GrETKlQ8AONzdLZkroWoQmy+PPF8aMKW27Dlo8=";
   };
 
   env = {
