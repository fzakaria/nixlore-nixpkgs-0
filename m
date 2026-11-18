From: "Xela" <git@xela.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grimmory: update frontend pnpmDeps to fetcherVersion 5
Date: Wed, 18 Nov 2026 20:50:24 +0000
Message-ID: <590066.patch.eb6ef1db23c7@nixpkgs.nixlore.dev>
In-Reply-To: <590066@nixpkgs.nixlore.dev>
References: <590066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590066/commits/eb6ef1db23c766abe9c16199a25bab6652438a15
X-GitHub-Login: xela-zone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimmory/frontend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grimmory/frontend.nix b/pkgs/by-name/gr/grimmory/frontend.nix
index 7e9c8e0c6a2b..a72db9af775a 100644
--- a/pkgs/by-name/gr/grimmory/frontend.nix
+++ b/pkgs/by-name/gr/grimmory/frontend.nix
@@ -23,8 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-wOldjA3z+KknkGjLJKz4J0ddWnP3DN/x6jSVuKgI35I=";
+    fetcherVersion = 5;
+    hash = "sha256-xHnKk+EsYqLRQY6cbHjV4Bt3Jozd1nle4yCKzgLpop0=";
   };
 
   nativeBuildInputs = [
