From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ipcalc: enable strictDeps, structuredAttrs
Date: Tue, 17 Nov 2026 02:11:52 +0000
Message-ID: <589282.patch.443c9292928b@nixpkgs.nixlore.dev>
In-Reply-To: <589282@nixpkgs.nixlore.dev>
References: <589282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589282/commits/443c9292928b14c1f94d67e3f1be55ac004f4c72
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipcalc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ip/ipcalc/package.nix b/pkgs/by-name/ip/ipcalc/package.nix
index 857c7a98d37c..c2b0ea700b8f 100644
--- a/pkgs/by-name/ip/ipcalc/package.nix
+++ b/pkgs/by-name/ip/ipcalc/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.2.0";
 
   __darwinAllowLocalNetworking = true;
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitLab {
     owner = "ipcalc";
