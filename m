From: "Yash Garg" <me@yashgarg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix: yarn deps file hash
Date: Sun, 07 Dec 2025 05:12:10 +0000
Message-ID: <468618.patch.050b58496959@nixpkgs.nixlore.dev>
In-Reply-To: <468618@nixpkgs.nixlore.dev>
References: <468618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468618/commits/050b584969597e697f3664e79127f74feeaab3b0
X-GitHub-Login: yash-garg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ac/actual-server/missing-hashes.json | 16 ----------------
 pkgs/by-name/ac/actual-server/package.nix        |  2 +-
 2 files changed, 1 insertion(+), 17 deletions(-)

diff --git a/pkgs/by-name/ac/actual-server/missing-hashes.json b/pkgs/by-name/ac/actual-server/missing-hashes.json
index 3197fefec9c6..71bbdac4ea6f 100644
--- a/pkgs/by-name/ac/actual-server/missing-hashes.json
+++ b/pkgs/by-name/ac/actual-server/missing-hashes.json
@@ -39,22 +39,6 @@
   "@node-rs/jieba-win32-arm64-msvc@npm:1.10.4": "68146cf2b5324c461847da9fd36aa851aeb5655f94b0178a194630c80926e914b71f5fe60a6853c9197516e2b2680303bf28c405963f8655d0099d335c5178bd",
   "@node-rs/jieba-win32-ia32-msvc@npm:1.10.4": "38deadbf93c6ffb410a880f8938034635e2ca755b956b7cf0b751f287dbfb4b5e58a492f532f23b30e77a7b3889467055c4d9be4d76df8c4416d97f96c242f93",
   "@node-rs/jieba-win32-x64-msvc@npm:1.10.4": "073b499e19d211f416a604a791c7a29c99552b328d0565d8381258a49682f87014274eebdaafcc9477238a2fd555b0e18fedccb45a49715ad3332958c6f43905",
-  "@oxfmt/darwin-arm64@npm:0.15.0": "0cc16eba0aec797e4c743bb8509bb478357e47db1468889d19a1ff38ec81f7ad7df24cce4045db8d1464deea2a5968e33b383e82dd513bd430678a4e8ff913e5",
-  "@oxfmt/darwin-x64@npm:0.15.0": "1fe3c0b0656d05923e196e8cf54a3cc047dca6842120e44176c8961d4413270f3c6bf0e81721756c02911a510774595c483d4ae97acde400fd65876dd4e7af43",
-  "@oxfmt/linux-arm64-gnu@npm:0.15.0": "dc95cf57a9b3234dc8b652d7907da302c048ba8700f5aa29847cb3296610f84c48d2e1d0bf21c7af26ef77cd7cc3fd2cc100dce5571a7025d3ff1a31df7c65a5",
-  "@oxfmt/linux-arm64-musl@npm:0.15.0": "8df5acf1d6a24a84a8b73603786f184c5f1aedb72a1100b21ef3a7ed6c7d45820112d69d5733ccf7077117bdd5efc72f3e00c92385ecee1fffcb58a3c8e23876",
-  "@oxfmt/linux-x64-gnu@npm:0.15.0": "70837dd62e112573030eae27f834ab257509a7efce1e4591ed49498aca0b20abea3e874975cafbfb0c3b50765c6c1e57dc4e0292e99a3c55c27c1884a2545f09",
-  "@oxfmt/linux-x64-musl@npm:0.15.0": "a94d3ffc75a15aeaca8b9ee0c12916363281e0f3129f9378c6491f637b44d216d0993c25e6365ab04c2c47cd9278480dbb031d8374b6d7c2bff91b7944aa4bfb",
-  "@oxfmt/win32-arm64@npm:0.15.0": "aa9fd1076eb82bd564642d46a0138f579f202dc26fb67388f96757905193319546967a9375510080b0be23fcf5e2297c17c0624c9baebc3a6d260c33dea95693",
-  "@oxfmt/win32-x64@npm:0.15.0": "4fa924ca861c36abca1ac6acf825e6aa2f7d578bd65b05b4a96f3a176bdf4582320d9dc278a1af4b16cd703074bb789886d109496b50ffd6c1c4f675e5c9832a",
-  "@oxlint/darwin-arm64@npm:1.30.0": "8d6be0dc2fd2cdc7b20ccc1a2ee0714c9f88cd845370034d3bd1bd7991e6f646149bd390e6e76a474460b95b147d1e4ea4594817bd7ed191427c9eacab967c0d",
-  "@oxlint/darwin-x64@npm:1.30.0": "d7b67557b058f8a3f46ee85149b487515549830609fd8a4bc85e8dbe1c24597b41ff70c63ce9c329b7a3c6239581bdb131312cbb58b5045a50d2e75693bdf310",
-  "@oxlint/linux-arm64-gnu@npm:1.30.0": "27b562aee4ffa75dd819c59acf1f1ac78bbbaba76be3eac3dee37467a4feaf0579f83e4b180cde676a7d3711fc45402c8b6939bc56aa41aa9fcd6bdcb38d8755",
-  "@oxlint/linux-arm64-musl@npm:1.30.0": "b35bff7e42f6e6c1ac4602a5cfb3a0828440d5a2f7d9e8229fe1329cd866d9e9c25dda2d462e3d1c58ef0dcdf19e0415dcbab2839e97e0a62a5cc3e0c04d08d8",
-  "@oxlint/linux-x64-gnu@npm:1.30.0": "7ffd644380810c25e3c6290c3a132059e4ed91ff65ab4687cf037034e5e2c06d0aac0a3ec5e5c3bb628458c7e2896dd8290b5fe1b9b67a3a6e04f5ce5668b188",
-  "@oxlint/linux-x64-musl@npm:1.30.0": "d4f272c75fe72f7036a7b3715bb6e32d4057feed5d69c7b800b586b521a4547e14acb17637eb7823aa2ba6e484bdbe14436f5c6c9d85f0d614832cd93165f4ff",
-  "@oxlint/win32-arm64@npm:1.30.0": "76e2a891dedf7db052dad2b77fe12d4dbb86a30b4ee6f52cebf3145b652168fcee36c719e64c16865290a85b538be3eff550a22012ecc2b99d0bb863b53e8c1a",
-  "@oxlint/win32-x64@npm:1.30.0": "473d67f911e31db4000ff3cecb8da24cfd9f8e3bc6230c972ffc84611dc9b642bbb2ba2f64bfea52b5a67bf83c3e5a5e022ea723672b661443b4de752eb9a578",
   "@parcel/watcher-android-arm64@npm:2.5.1": "e9c94ede3bd5c5d999d117d22ac8032a17f8ebc72db3eff04ccb2b4e6718db19f24bf29a66a610e03f4ee95e2cd7b2d30c15b1845eb897b971fec75dbdd76141",
   "@parcel/watcher-darwin-arm64@npm:2.5.1": "0cab55a55c128ac5742388fc8dbfeb9877018509943801ce8a52b57bb6dca24189d025d38684b1e482cb7816368a52c6434dfe45d3997e2fd2509276f48774ea",
   "@parcel/watcher-darwin-x64@npm:2.5.1": "bf07b8ca9a435fb885fb0ca6565204d2f2098d7f632faf26a6478bb39f538c73b50afca17c193dc189a80a864d85e40f924ec7f21a0e7ad7d0de6f97f7154134",
diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index c6b39ad793cf..f15df810ddbc 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-soP7oHCufTL7RekU479evFSe2LUq2OM56A9TbJ13Nmg=";
+    hash = "sha256-MjJEicYwpXqgaH4c7KAAMek2lwAxT6796plFzt5E6dE=";
   };
 
   pname = "actual-server";
