From: "25huizengek1" <25huizengek1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytmdesktop: 2.0.8 -> 2.0.9
Date: Fri, 18 Jul 2025 22:09:19 +0000
Message-ID: <426504.patch.04fbfadbb3ef@nixpkgs.nixlore.dev>
In-Reply-To: <426504@nixpkgs.nixlore.dev>
References: <426504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426504/commits/04fbfadbb3ef63d7f805328e3ba80273d330d535
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytmdesktop/missing-hashes.json | 17 +++++++++++++++++
 pkgs/by-name/yt/ytmdesktop/package.nix         |  6 +++---
 2 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yt/ytmdesktop/missing-hashes.json b/pkgs/by-name/yt/ytmdesktop/missing-hashes.json
index 37a5053f0d07..9451cef69140 100644
--- a/pkgs/by-name/yt/ytmdesktop/missing-hashes.json
+++ b/pkgs/by-name/yt/ytmdesktop/missing-hashes.json
@@ -40,6 +40,23 @@
   "@rollup/rollup-win32-arm64-msvc@npm:4.25.0": "0426d6fb38a910b9613085db4e57449be956a22c58c173a8d8fcb88b8a1e15d86064c4e678aa3d4750dbfcfe8b0b17af58af1824a4e6114b916c0c8a2399fd88",
   "@rollup/rollup-win32-ia32-msvc@npm:4.25.0": "1fe8af4f364e349855b65a91b224284312b609ee801a67e37c74a17099018d4a82bd849d9ffedd9c02dd7a7647a51507bb0085ce2ed21e1f8372912414fdb1e1",
   "@rollup/rollup-win32-x64-msvc@npm:4.25.0": "d8905143cbf990cfef4606d6cb7fa5e39d71b543898bb192057bb517245755d54aa6e38dd350ac11fcff62014c4ad027e9131fa066793754d70d2271ff2709af",
+  "@unrs/resolver-binding-darwin-arm64@npm:1.7.10": "a5f72ce7e38c8db9443b83cbc993665601c6aa301aae150e6039a8d57df026ae794dde897cb54238856e1cbaa4c786f7fa3b3e57e3acad3a46c442b93822d911",
+  "@unrs/resolver-binding-darwin-x64@npm:1.7.10": "20b4d9487033fa75f22d7b08e776e459fe51f514c45bca89e2a2bfeff33d14a862f7460516a33c15f2d92d50fe62572746b9b0873e69647beaa35ba343b0a212",
+  "@unrs/resolver-binding-freebsd-x64@npm:1.7.10": "be5f5f9517845d2051915c06bf3dd13673f229dd768ff016c7fa9f8ed8f23124ff99624485a0ab3dab25914887127b32f11e28e63807e325ef202c62ba44b360",
+  "@unrs/resolver-binding-linux-arm-gnueabihf@npm:1.7.10": "be41cbd5c824000f2a06e86d8463a16f275bebac31ec8c674a399846278a82a501aa2060d29e11d03d84874483152ba929dfcf874095a01641a1b4288182d053",
+  "@unrs/resolver-binding-linux-arm-musleabihf@npm:1.7.10": "351f930ba030a9b18cd25154a28794044d99bf43cf632d62ec25489fe00c4ee1c0874197c76f528774f83a4ad0395157e53e192917da0c1973a313d09e530be2",
+  "@unrs/resolver-binding-linux-arm64-gnu@npm:1.7.10": "7226870726a96d91552e86f66833c41d215091f3cb9408002899585fa8ba87add78fed320ea0ee461692470114c169738d8f5b4aaad030717103d24bbc2da1c8",
+  "@unrs/resolver-binding-linux-arm64-musl@npm:1.7.10": "44040a1eee30c118d4a9ee4a8cc35e9e60e4aee938acefd111d31582268858c08d7fc737d9934af5c471c481b2a4cb635a43bbe6ff1db576303be85984b53bac",
+  "@unrs/resolver-binding-linux-ppc64-gnu@npm:1.7.10": "5aa37a2e67dafdb93572c3b59b0e450bcce84b1897fdda1ee619e661726f1ac4ec3266966605b09ba294459b39f15f77bfc8f3df59bdad2e2dd656f2ceecc68a",
+  "@unrs/resolver-binding-linux-riscv64-gnu@npm:1.7.10": "6d97a8c21f16fbf58557e25440053399c0886c529396d3b3e3a1bb56ceca8353482f7438c33257d866763fa2edbfe9b66ba3eea331111816f589febcf0f3ee30",
+  "@unrs/resolver-binding-linux-riscv64-musl@npm:1.7.10": "c34caf8a5611402917600429f02b77e65ce0a11188889effd331e83f672d24214dd64683a520a4c52d0a3cc71ee8e4e6a5225a3cf48dc5a28c77614aa6692c96",
+  "@unrs/resolver-binding-linux-s390x-gnu@npm:1.7.10": "302199583e3093f9ee32e31f2677391f2adcba0414b92263d3ed977c52c7f466fea8c9603fe44250486c3f4348126a8c58c34fb48dedf3d4a81f73a6f4d30a85",
+  "@unrs/resolver-binding-linux-x64-gnu@npm:1.7.10": "32d07542caeb6b7858a898a324842bf517ad0a8a269bb5cd701038a14882293b57b6156f87eaf77e30dea8e96739715bff1b62590b5fcd89f860ef562577dda7",
+  "@unrs/resolver-binding-linux-x64-musl@npm:1.7.10": "3bcf892ede0f65661a5c1c28c99db3470dbf4cdf3ef334267bb45e799656310a46aae0fcd03d033b9ee78e2255687b7325ed83ba38d1ade7c91f96a6b216c729",
+  "@unrs/resolver-binding-wasm32-wasi@npm:1.7.10": "ca4d3090eb7d4a377a845832eba80a9f56d1cdfe84596af8bcdb72a8e1baf24d95986753f0912e060fb0d910ac11febad74d0e7b82acc60d46c467bd973f03cb",
+  "@unrs/resolver-binding-win32-arm64-msvc@npm:1.7.10": "389a8ec06e409eaa39b4ad8189151d8434318534d090393cedb617a6f4c6ece430ff7e5399f3d812c8b1cc8a5f49d8a7ea82a9eb8f9ca95ce86739b2aae721ce",
+  "@unrs/resolver-binding-win32-ia32-msvc@npm:1.7.10": "a3e799e5eea34135d005d2f088d0e9fcf39d6e26444958f7ff4f60f56deca7ecdffd7f5ca4207ea7549e1c45db5e0dcb8dca62f3c1d9a94059cdd50428489320",
+  "@unrs/resolver-binding-win32-x64-msvc@npm:1.7.10": "7855132a5d6aa3845fc69985e520fb86f77a582ba9e3a798057f088aa1338282d6c8df342cfc458e44a61f750aedc8726d9cbfaeb4a2cea517e95ea7fb52f00f",
   "electron-installer-debian@npm:3.2.0": "9ffb1fe15cf291ab23cd6ef51e20b30ebe003c58f745bc5373a3c0800f793f0cfccebfc01eec1cd6658672522a7dcb9733441cdcf9657624606333a5738538a1",
   "electron-installer-redhat@npm:3.4.0": "78d9d76e04624e8140fdd8fc8ab9c807eac1ca49650ca1efed6ef8ff4577043413f8f4da614896cd7e6b3f93d4ed73ebca43a34d54fea96ba6dd36f2a979859a"
 }
diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
index 154981166927..cf09525f72f6 100644
--- a/pkgs/by-name/yt/ytmdesktop/package.nix
+++ b/pkgs/by-name/yt/ytmdesktop/package.nix
@@ -20,7 +20,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ytmdesktop";
-  version = "2.0.8";
+  version = "2.0.9";
 
   src = fetchFromGitHub {
     owner = "ytmdesktop";
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       find -name .git -print0 | xargs -0 rm -rf
     '';
 
-    hash = "sha256-QiV7U7LoJWvBqjVm7oVfHIiyw10cLSAk4lCQGO8hXtY=";
+    hash = "sha256-uDm8jDkPwxLa+LUK8fPlJMvXInD7T7B+641YyCgYvnI=c";
   };
 
   patches = [
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-piHpm7eeOoDmpgc1SmeJ3wLZHZiUZZGu+Pl30qQYqps=";
+    hash = "sha256-bBd5wWr+j3HQY2+VIAATYVdCh+0tIRlLg68bx4z1+Ys=";
   };
 
   nativeBuildInputs = [
