From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lrdf: enable strictDeps
Date: Fri, 04 Dec 2026 17:37:58 +0000
Message-ID: <597584.patch.efbf6c469439@nixpkgs.nixlore.dev>
In-Reply-To: <597584@nixpkgs.nixlore.dev>
References: <597584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597584/commits/efbf6c469439236bf69ed6ef4044a1c5ecfd8833
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lr/lrdf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lr/lrdf/package.nix b/pkgs/by-name/lr/lrdf/package.nix
index e166f11c84a9..c5cc25b70d9b 100644
--- a/pkgs/by-name/lr/lrdf/package.nix
+++ b/pkgs/by-name/lr/lrdf/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ librdf_raptor2 ];
 
+  strictDeps = true;
+
   inherit doCheck;
 
   enableParallelBuilding = true;
