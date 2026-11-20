From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dav1d: enable strcitDeps
Date: Fri, 20 Nov 2026 17:27:01 +0000
Message-ID: <590932.patch.79e54eff5c2f@nixpkgs.nixlore.dev>
In-Reply-To: <590932@nixpkgs.nixlore.dev>
References: <590932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590932/commits/79e54eff5c2f25ab9bcf36beac5e8f84580e91df
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dav1d/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/dav1d/package.nix b/pkgs/by-name/da/dav1d/package.nix
index c0feda75a56f..17c3d4a18bf6 100644
--- a/pkgs/by-name/da/dav1d/package.nix
+++ b/pkgs/by-name/da/dav1d/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-headers
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Denable_tools=${lib.boolToString withTools}"
     "-Denable_examples=${lib.boolToString withExamples}"
