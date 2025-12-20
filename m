From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: add passthru.nix-cli
Date: Sat, 20 Dec 2025 16:29:50 +0000
Message-ID: <472743.patch.e5f5d9f51b71@nixpkgs.nixlore.dev>
In-Reply-To: <472743@nixpkgs.nixlore.dev>
References: <472743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472743/commits/e5f5d9f51b71b645ab6cd69ed03744859e981873
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix/modular/packaging/everything.nix      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/nix/modular/packaging/everything.nix b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
index 19d8260532cc..d1b9134c4450 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
@@ -182,6 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit (nix-cli) version;
+    inherit nix-cli;
     src = patchedSrc;
 
     /**
