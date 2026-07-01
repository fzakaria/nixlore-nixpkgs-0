From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hcom: 0.7.22 -> 0.7.23
Date: Wed, 01 Jul 2026 14:55:25 +0000
Message-ID: <537455.patch.a84b6a24af44@nixpkgs.nixlore.dev>
In-Reply-To: <537455@nixpkgs.nixlore.dev>
References: <537455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537455/commits/a84b6a24af4461096a66c7cf44f058144fd85d12
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aannoo/hcom/compare/v0.7.22...v0.7.23

Changelog: https://github.com/aannoo/hcom/releases/tag/v0.7.23
---
 pkgs/by-name/hc/hcom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hc/hcom/package.nix b/pkgs/by-name/hc/hcom/package.nix
index 23a04fb00be0..7e7d311f5a24 100644
--- a/pkgs/by-name/hc/hcom/package.nix
+++ b/pkgs/by-name/hc/hcom/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hcom";
-  version = "0.7.22";
+  version = "0.7.23";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "aannoo";
     repo = "hcom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nYJ/S6/yNaMU8dJ4NoQbNHa133Ui4mHxc/2Dfmzga90=";
+    hash = "sha256-58AcL/hOi8Fl1Nq6QBOyM7Uf7ZUjBabU4PBzZWo25Vo=";
   };
 
-  cargoHash = "sha256-3wDLq7qymMO5NUK9ekbh9+ij+zp5Ny1lFcxVmHzti+4=";
+  cargoHash = "sha256-cGhssU75BrNmHqxYWvqRcjNxB70rxYHXBz3hZDY+was=";
 
   doCheck = true;
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
