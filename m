From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.warp-lang: modernize libmathdx
Date: Sun, 29 Nov 2026 05:57:33 +0000
Message-ID: <594904.patch.6bc37f168f7d@nixpkgs.nixlore.dev>
In-Reply-To: <594904@nixpkgs.nixlore.dev>
References: <594904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594904/commits/6bc37f168f7dd36d53c29cedaa68ae3e2ab641c1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/warp-lang/libmathdx.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/warp-lang/libmathdx.nix b/pkgs/development/python-modules/warp-lang/libmathdx.nix
index 1a44ce52c732..e49a609167a1 100644
--- a/pkgs/development/python-modules/warp-lang/libmathdx.nix
+++ b/pkgs/development/python-modules/warp-lang/libmathdx.nix
@@ -35,6 +35,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "libmathdx";
   version = release.version or "unsupported";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "static"
