From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lixPackageSets.lix_2_95.lix: 2.95.2 -> 2.95.4
Date: Tue, 13 Oct 2026 14:28:34 +0000
Message-ID: <573612.patch.40226539824c@nixpkgs.nixlore.dev>
In-Reply-To: <573612@nixpkgs.nixlore.dev>
References: <573612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573612/commits/40226539824c2f361dc5d920963726ab94508d7d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lix.systems/blog/2026-10-13-lix-cves/
https://docs.lix.systems/manual/lix/2.95/release-notes/rl-2.95.html#lix-2953-2026-05-08
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/tools/package-management/lix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 1e9255e31206..4a10ab257d00 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -211,14 +211,14 @@ lib.makeExtensible (
       attrName = "lix_2_95";
 
       lix-args = rec {
-        version = "2.95.2";
+        version = "2.95.4";
 
         src = fetchFromGitea {
           domain = "git.lix.systems";
           owner = "lix-project";
           repo = "lix";
           rev = version;
-          hash = "sha256-nFxJMIdcGTI9NiHAa5HZ2BmcGFLwC2pTq+V4Gjc499I=";
+          hash = "sha256-B9WyW2eor6/daKKi81S5Zryr/p8x/5XRhTVf5c6xNwA=";
         };
 
         cargoDeps = rustPlatform.fetchCargoVendor {
