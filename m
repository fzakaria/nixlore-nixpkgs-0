From: "Tyler Cook" <10459406+cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wip: bump attest hash
Date: Tue, 28 Apr 2026 03:00:54 +0000
Message-ID: <514299.patch.591a1ddaebb1@nixpkgs.nixlore.dev>
In-Reply-To: <514299@nixpkgs.nixlore.dev>
References: <514299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514299/commits/591a1ddaebb19480bc2054899567d8d135752ab6
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/attest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/attest/package.nix b/pkgs/by-name/at/attest/package.nix
index 3e7bf0cfa088..bc74c69c2b31 100644
--- a/pkgs/by-name/at/attest/package.nix
+++ b/pkgs/by-name/at/attest/package.nix
@@ -13,10 +13,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "fossable";
+    owner = "cilki";
     repo = "attest";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-fc/kzBKuaTIZQd/RD3xWyZfpzP9eMER0FnBgouJVVZM=";
+    tag = "3c12213f59cd13ff54fc415ba153c815e8bc1c17";
+    hash = "sha256-c1ibpul1+gGjajqKfbN9ykBhfLCd2BPVcypzQLmSWoM=";
   };
 
   cargoHash = "sha256-RN8L5HlYshgmfEqkHAfLAnHZVqWlQ4YDyQXfICg/Dtg=";
