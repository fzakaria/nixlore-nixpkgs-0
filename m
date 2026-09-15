From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] liburcu: enable strictDeps
Date: Tue, 15 Sep 2026 00:03:43 +0000
Message-ID: <563379.patch.844baee10f5f@nixpkgs.nixlore.dev>
In-Reply-To: <563379@nixpkgs.nixlore.dev>
References: <563379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563379/commits/844baee10f5fd6db76c57c505c656ad2f2424888
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liburcu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/liburcu/package.nix b/pkgs/by-name/li/liburcu/package.nix
index a983e5e99f9a..79a07263be18 100644
--- a/pkgs/by-name/li/liburcu/package.nix
+++ b/pkgs/by-name/li/liburcu/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [ perl ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   preCheck = "patchShebangs tests/unit";
