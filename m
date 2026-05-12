From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npkill: 0.12.2 -> 0.12.2-1
Date: Tue, 12 May 2026 16:53:27 +0000
Message-ID: <519487.patch.111f0478d00d@nixpkgs.nixlore.dev>
In-Reply-To: <519487@nixpkgs.nixlore.dev>
References: <519487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519487/commits/111f0478d00d3cb65ea7b26bb73d4acfc06b4448
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npkill/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npkill/package.nix b/pkgs/by-name/np/npkill/package.nix
index 517da4bc26c8..02e2d0cb5e6f 100644
--- a/pkgs/by-name/np/npkill/package.nix
+++ b/pkgs/by-name/np/npkill/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "npkill";
-  version = "0.12.2";
+  version = "0.12.2-1";
 
   src = fetchFromGitHub {
     owner = "voidcosmos";
     repo = "npkill";
     rev = "v${version}";
-    hash = "sha256-0pouc+5kl5bjaNYz81OD5FZppYXKdyMBRvEq/DedEV4=";
+    hash = "sha256-I0qo8sRkG9GVAA4oLDiTDsHtdrmnkdAk7QOXMWWDKmA=";
   };
 
-  npmDepsHash = "sha256-3ggcr0KxWbO5mHRgtB5rzGYQvpDoiy9EyRS0O+9MJEI=";
+  npmDepsHash = "sha256-scR7LF9UkDvQzAqe5TSKajr6VNrnjM2KZI7k2KLmoCc=";
 
   strictDeps = true;
 
