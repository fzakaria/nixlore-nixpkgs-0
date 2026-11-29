From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wuffs: enable structuredAttrs
Date: Sun, 29 Nov 2026 01:30:18 +0000
Message-ID: <594832.patch.21cca47839f7@nixpkgs.nixlore.dev>
In-Reply-To: <594832@nixpkgs.nixlore.dev>
References: <594832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594832/commits/21cca47839f7b40398fb57caf3394df86b889306
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wu/wuffs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wu/wuffs/package.nix b/pkgs/by-name/wu/wuffs/package.nix
index 10e7d2a87e9a..47382363837f 100644
--- a/pkgs/by-name/wu/wuffs/package.nix
+++ b/pkgs/by-name/wu/wuffs/package.nix
@@ -20,6 +20,8 @@ buildGoModule (finalAttrs: {
   pname = "wuffs";
   version = "0.3.6";
 
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "dev"
