From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agentaps: 0.7.0 -> 0.8.0
Date: Tue, 01 Dec 2026 00:27:24 +0000
Message-ID: <595878.patch.10d85b73a0d3@nixpkgs.nixlore.dev>
In-Reply-To: <595878@nixpkgs.nixlore.dev>
References: <595878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595878/commits/10d85b73a0d38f2381ecdb7545b9892d6c02bd1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agentaps/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/agentaps/package.nix b/pkgs/by-name/ag/agentaps/package.nix
index 45d37e3337e6..9fb1e0508a48 100644
--- a/pkgs/by-name/ag/agentaps/package.nix
+++ b/pkgs/by-name/ag/agentaps/package.nix
@@ -21,7 +21,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agentaps";
-  version = "0.7.0";
+  version = "0.8.0";
 
   __structuredAttrs = true;
 
@@ -29,10 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cachix";
     repo = "agentaps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5221voW4impMuIoOaNi7xhFU0tb3JlnxwP5E99ZX0O4=";
+    hash = "sha256-g4HvqcqrO5LYVGfhbvsLRF83v4DuxK8X3cWaJKX4ueY=";
   };
 
-  cargoHash = "sha256-E0jX6wQDqwPm25pOXza2L3JJ75PkjXDzgeSFNEInjHg=";
+  cargoHash = "sha256-bUR3Mz2Z7R20BOqdAiq96SMQSwQpFNeA4LmN8pAN/Ds=";
 
   nativeBuildInputs = [
     makeWrapper
