From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clockenstein: 2.0.2 -> 2.0.3
Date: Thu, 12 Nov 2026 12:48:33 +0000
Message-ID: <587182.patch.267717f2e36e@nixpkgs.nixlore.dev>
In-Reply-To: <587182@nixpkgs.nixlore.dev>
References: <587182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587182/commits/267717f2e36eb0a088938ad0fa275d6091a7d695
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clockenstein/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clockenstein/package.nix b/pkgs/by-name/cl/clockenstein/package.nix
index 85cd9500732c..1c9d01da4066 100644
--- a/pkgs/by-name/cl/clockenstein/package.nix
+++ b/pkgs/by-name/cl/clockenstein/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clockenstein";
-  version = "2.0.2";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "clockenstein";
     tag = finalAttrs.version;
-    hash = "sha256-BFwjtPjBNa8x/cY7w2qyw4G4PstjThx3gHHhyBC2vEI=";
+    hash = "sha256-kR1E6U2PyEEs2MHw4pyo/pJm5QQb6nreeL7qsWadGEw=";
   };
 
   strictDeps = true;
