From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corepack: 0.36.0 -> 0.37.0
Date: Tue, 08 Dec 2026 10:55:11 +0000
Message-ID: <599184.patch.56dd4fffd68f@nixpkgs.nixlore.dev>
In-Reply-To: <599184@nixpkgs.nixlore.dev>
References: <599184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599184/commits/56dd4fffd68fbb6f43692c652cf5a35848bf92ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4f08728ee5ba0eabebc397355003e2cc1cc5e22)
---
 pkgs/by-name/co/corepack/missing-hashes.json | 54 ++++++++++----------
 pkgs/by-name/co/corepack/package.nix         |  6 +--
 2 files changed, 31 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/co/corepack/missing-hashes.json b/pkgs/by-name/co/corepack/missing-hashes.json
index 9633db8ffb5a..cd9298eab3a0 100644
--- a/pkgs/by-name/co/corepack/missing-hashes.json
+++ b/pkgs/by-name/co/corepack/missing-hashes.json
@@ -25,30 +25,32 @@
   "@esbuild/win32-arm64@npm:0.28.2": "9aa6841164e80b4d77fd267a9cd160be46586ea561fcb6d99507989856682dbdc007ab2d3c320787ea50ec0a2c1802395dc6c3cd4b254eb5ddac8a3a7705c319",
   "@esbuild/win32-ia32@npm:0.28.2": "51d216d2a9cdc1ae2407ac88c4ea02be5b5cc9c618cfd846946b5691f9513de762e6a718222c3de02b14426b4939e040c98de7d424994837bed6ecbb1347b9ff",
   "@esbuild/win32-x64@npm:0.28.2": "b109c1080e6ff5fcd9da0c61a6915d296837702234609b737284c01c38cc3a245caa351702da27114ae9cd17c4a577a5674375c4138269f63a578e46f6686066",
-  "@rolldown/binding-android-arm64@npm:1.0.3": "35e2b7f9e54c526cee5433351b0ef376dd1657d8a6eecf00512dec4720bb02594268bf8d3b661199917bdd286d4370bf3c3461b08eb74f0eae77bd13585e260a",
-  "@rolldown/binding-darwin-arm64@npm:1.0.3": "7e7d168d091053100a785c0240d6d6134039bf0fb7a658624fa33426b148e9b8131d1690729b32a7b1e65329879c15601b7afd576e149ca6feb6302c530ed860",
-  "@rolldown/binding-darwin-x64@npm:1.0.3": "0721c045d1446138e49dca250c8716c1b2eb4f1595bf1226a2c273befa063f91c4623e4cd5d338e969626e4281541b958c4a3d4649c0c553da0ec42292450a8d",
-  "@rolldown/binding-freebsd-x64@npm:1.0.3": "faa48a73ac1b1a4af8ed7b67932a59b62f139d76f21d1ccbe5efb5ab8a5a61e1f5de0b5d9367a9ecd8759bdab3aa1734aefd2214bbe2cfc4b0cb119f6e5391da",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.0.3": "fab607d7639bf6d3393f6e0da0c9680e2d357b550abc50d7dc60cd45e25c788cddee38deac074d9c987e22532d83dcd8a76564710654663bd65622a190548c72",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.0.3": "a067fc8d80a6af88893010abb55d697221afa8f9d3f468082bc759305f2decbf16f8655a5313e6e608d1b2f103d28922607290ab85d575b78930bc9daa777204",
-  "@rolldown/binding-linux-arm64-musl@npm:1.0.3": "b1264d8302780c991260991733cf156c1ed43fed66fce60e5a265577aced196b92907cfcbe8d3262621b8e08106f1f555743c601fe60676c08ffae0edd821128",
-  "@rolldown/binding-linux-ppc64-gnu@npm:1.0.3": "82f33061f5003b99bac68a0637bf7665f6fb2b22cfc025e4d7762afefe703af2acc1cd2df8ff07bb000b0eecd3e59959992481a5b03794604af090eaa843c70f",
-  "@rolldown/binding-linux-s390x-gnu@npm:1.0.3": "a6a3811352aa5db6a793879bf405bb98eaeca06cfd1aae959a9ed70db39b28e0a022ca50524cdd26d0447fa7b9c5ef913281cf543f816ac6e3ea6b6d620af88a",
-  "@rolldown/binding-linux-x64-gnu@npm:1.0.3": "13ece4e580f022a1a70031da2036448097bc38d040d1e87ee81cffd9e1ab8b64673e92843718470e3d07ea664171dc2c20d766cbafbb0ca8774e3c4f0b122c7d",
-  "@rolldown/binding-linux-x64-musl@npm:1.0.3": "6beeffe835e820679868021e01fb629fe124813911dd625bd3d24b1592450c06131b360e284396aca04798e6a85f988917ea00e95b3ea087a32a45441bad3235",
-  "@rolldown/binding-openharmony-arm64@npm:1.0.3": "f8e8352edde4d2345e3e360bb050915daf0d9ee4c491024a08e56088801994f2cbdf0152f81115a089c1870863e6384135765126114cf8481933bc15678e1dde",
-  "@rolldown/binding-wasm32-wasi@npm:1.0.3": "3f73081fc41cbd8c117183fecb0f491a71278472c0640b54e57a3a6705005f54d7997c610244d2ff651d5d688a20596ab1119e3dccf607f59fdea4ec0621da49",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.0.3": "a29f05721b276acdeb7f00b43b9c6241f9c4cc60b820d6b9217d205cfd0ee66a82a29da501e60163c66ce7cc8cb6362f88933b466dea66e3219b38d15954873e",
-  "@rolldown/binding-win32-x64-msvc@npm:1.0.3": "d6afa484d89c9479561a0621709dfc9737584515f87e96fa74f7d153bbde74f81b6ba7aac92187189ffb4dd1795fa152c596a04ae9a41ffab7437babc5a15838",
-  "lightningcss-android-arm64@npm:1.32.0": "1cb326ad39dcb02cf9f45025c167b6900e3a04b08f5149d3c5ee26054b00d08db3736fb69183a6c3ed1cb32dddd148608c784b6631b4777623f7dd0c032c392d",
-  "lightningcss-darwin-arm64@npm:1.32.0": "da954d0c215d0e95f15a92c8717f871017586e1332b98fd40e96196571d2fd3d51a727dc530768afee9f6a04da210510740574dd0c8dbf2ecced79e5996f1a06",
-  "lightningcss-darwin-x64@npm:1.32.0": "b1d298c9173f839e8447d1917ed8bc5ab098ed0fc4e4b419d36ac5afe8b27bf21cb47d00a35c3d2edadcac598086e9b4f26c992a809d79f9681d6865a230d79e",
-  "lightningcss-freebsd-x64@npm:1.32.0": "0eb59f6acf2fcdc944c921b0ac2a16ee803452b9438f573ad6bc41be00040b791ed698698ed5c06f98ef43a6fed0a54987ba3a88da204de9978db2fca96a4a65",
-  "lightningcss-linux-arm-gnueabihf@npm:1.32.0": "7d1ea43986d2370a90cefc920dac3e041e0d19445cc4fdaf244644b57b6937588d7c3a464c31440617231f55a6dad79744cf707912e05f3b46a1694abb5b4e00",
-  "lightningcss-linux-arm64-gnu@npm:1.32.0": "f01ede75f41480a164d18338fa46d9fccdb4a821717174ce848ff8b2aa4badba4f1d331deb3ebec3ee2f0eb95bfa2e35f54877f371427b04e6f36a4783aa1414",
-  "lightningcss-linux-arm64-musl@npm:1.32.0": "38d373f99768f1c5ab6a9c87e1c0ec45eccdb3fe4d216dd5cd06629648c4b0689570ad4e89285d490662cde1790cd36e6b3d176c14e5e31f6869c604aa2df820",
-  "lightningcss-linux-x64-gnu@npm:1.32.0": "0a1433d46a4a010f87b615c3fa43725a456bae259858a2c927899cbf93074f0ae40f49901bf6af6daa30a4d169c86f594f6341fd775bf7b59293b8d7947b81c5",
-  "lightningcss-linux-x64-musl@npm:1.32.0": "a6f48ccc30a73d30563c7b61856d1fd6a8812ce62b1bee797f227e06612df70aab4ccd1908552952f77ca7ff2a51019f62d14ae5310ca67311635eeec55d3a9e",
-  "lightningcss-win32-arm64-msvc@npm:1.32.0": "a919be7fb298c1102bccf18b6f83d54946adfac70ab2ac9c95e4ae38ded76d8f530215b0bcda4d38df4ffc40a70abe3afd91d01d35fd122e7d119ed0e46972d0",
-  "lightningcss-win32-x64-msvc@npm:1.32.0": "5b8d3431aadbdc40a0a7eae32f2415e4f28b547af1a1cd5b35a35d67f772a89492c7fa03e9fc88ce804b14f5f88e412e49fff40d1b0aad67177de815c434207e"
+  "@rolldown/binding-android-arm-eabi@npm:1.3.4": "abea3c5563d2a21c8b503a69eb10c3b36406ad409b39041def31a60b6e62cf7bb21a048102e57166b677c832c49c8086c4faa6a57dbb947b379e94c6ff93fbfe",
+  "@rolldown/binding-android-arm64@npm:1.3.4": "35bd62382b363a351a0616d5d7fbd30e1d2e8e9f7d9f8d73870a99487f1b2151f723930723c1ddbf9aba1553584d1bcaa974b06f4c9947cc9c92bf2432ab06b4",
+  "@rolldown/binding-darwin-arm64@npm:1.3.4": "0dc51c879b8f272b6bab090e5f8e56cf2d096c92d90363763e63bf7860134ae7ed767a78d4d7a27bc58c7aed9fe8779aeb0f17f7d79d68a5bbf782acc996b38b",
+  "@rolldown/binding-darwin-x64@npm:1.3.4": "500bf880a7f5e533c5a59f14b9d2dcd2a6d359abca91f18555bdeb968bccbc83c0faa7c1ff880f93d6efbe321ee85ce0eb2b0ed62087c47368191dc2cdf8f291",
+  "@rolldown/binding-freebsd-x64@npm:1.3.4": "5a8fd2caba0f439f5d9801bb902cf9dbda96fb0ac324047388f9b197c7db9ca98c281ef16b98969782000dd980f413748bee3e2fea65f85d389beba9474880d5",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.3.4": "febfe84cd95b78a67325427093a57cfc871b35924fd5e980fad9e2110a6dd137bab6fdecd1efbb76eef21ffe90f641b2837eecc23088911da2b143d1e252d17e",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.3.4": "aa4bd083cd941f868df46d4914c4b98839779c382e2a703e6646e9f1252d0ff7b95dd48d74d30598a6256bb1bb0564780889407a6c817bdbd6f5084593c0d8f0",
+  "@rolldown/binding-linux-arm64-musl@npm:1.3.4": "668ca33a2bb6a7fb60fc1f3f56146e394b44c1a1ad8b8cb351abb1e88283a46a722f42d9134e114978070e3112b3b44bc824b2ab77c4a25dce1ee2f18ea28037",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.3.4": "2440ce63057deae4bb24a39d2f3c2c9d7ed91531157155a52d3c1f4cf5473f484449cf722e9c228353746f0d9e234831b134f12d3c25703aa7d6c9ebf74819b4",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.3.4": "27a429ec75b186417440c4cb0204ee8224a78fc455e4216b66b85864caa34c1d46c8b3edb26ecd7b9c4a849c6322a5e2993ffc5dc7e71d5237b724d17b7919fc",
+  "@rolldown/binding-linux-x64-gnu@npm:1.3.4": "ea25e50a29ae0b63ccf44c78ac88fa075bcd215ca75ea860b698aa854f434929b5b1200b87fad86905455ce69b030a027f9751af35ee842d32804b948a73da65",
+  "@rolldown/binding-linux-x64-musl@npm:1.3.4": "140630fa7daa5298ee29f36c20c265c6e97abfb9b89b08c8744ddc650aab0d44695e91d47fece1ec026a2d84e5c6dbf455fc25278f66b6ed14a9a7e16afc6058",
+  "@rolldown/binding-openharmony-arm64@npm:1.3.4": "05e4334aac843637d76d15a15b6bb98b543295fa4eb7b58893f6d7eb5565a452fb6d5d2c3b73632124d4d01c08990017acb3d5254f80e19e5e480d302112004a",
+  "@rolldown/binding-wasm32-wasi@npm:1.3.4": "4b2dadb3fa2808d68c1c49c1d686b418724b59843d35acc40a7f42f84912bc98e9e257d14d3cec63f37347d426322ab99b627a774ebd7a087d4e0f99c04fd56c",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.3.4": "cf7bfa4c10c53f53777185123f197b3123ad3344db28922d2f7e0aaf77d79b2dc8717433549a4ab1e18cd1027957f95c60e6178d2132dd949eae66caaafc5985",
+  "@rolldown/binding-win32-x64-msvc@npm:1.3.4": "f4c80d7941d96ab570ccd36a2aa9dd5e4200d68f8cbe2b1f75d7f9e762d15ded5922bf160c07e74a578282fd7d8f1a65943880ba7a62eafd71aa22a610570585",
+  "lightningcss-android-arm64@npm:1.33.0": "46c40a0474a7a9ddcdc33e0ea634912894a9360b6ba6f2bc42f1a817d16992784d2fe6f421d293a90ea94fb481503e27fdc54f0540de0b41d7028fe9e9c9e56a",
+  "lightningcss-darwin-arm64@npm:1.33.0": "398b770e33f66db9e4c14e4a45d0e93fa59644bd29ce5082de79ee9560a5946321ac55e896aa7fb3f177d218bef3f2dca530e209a857f0f066bf3296f5dc0742",
+  "lightningcss-darwin-x64@npm:1.33.0": "132bdab8f7b66dc99730f1ccfcb882880e411420e3f9ca764c348c686112d75962d5d7e928f3bbce7088c1be168d00ea8d722fd909033b807eef191b5a2832c0",
+  "lightningcss-freebsd-x64@npm:1.33.0": "05001395776e994ea1254dcc2613f06b44458ba33769e3a1679a0f577e43632af378cc1582f3bd1cb36e480d237066a371bc04233d6c84f8e2fe9979ab4a4032",
+  "lightningcss-linux-arm-gnueabihf@npm:1.33.0": "d0f6d993846992cf6db80f2992d0b89ffddd65a8260bbe6a1534bde28510bcfa214e8831df9ccfef5ede006a6368de1649e1d96a3e122169286647b704e08f5f",
+  "lightningcss-linux-arm64-gnu@npm:1.33.0": "278a5c553e15ed7645d3e83a3b1515060e98a8742b7008af28d610d6495a09368e73ed8b90bcb537b37249bfc2446ef5b9614b3626222f25153c538909488548",
+  "lightningcss-linux-arm64-musl@npm:1.33.0": "7aa2a2ef42e8c713e6e8eb947bf64d5272c6fdbfca7b4eb3adde555357652be27cc0d84d6fef6266543c2d303943a4c4472679d1e258458119b159f0ca868ffe",
+  "lightningcss-linux-x64-gnu@npm:1.33.0": "fa57a09af3340dc5f11fdbff820fbb7b08e306e69350a500b523c88f54c1e3a40b3785fed6043d69e2e18bacd4b72410518c9b817ee987c704a80851d9201e45",
+  "lightningcss-linux-x64-musl@npm:1.33.0": "4b0cad846f8fbe4ec321a45ef9c0d02cf4277980ac34dcfc7b422b34381e7cb11512819401b01bf029d10aa0fb8a35906ce850ba38d9f43605917ccc9b0b5d4a",
+  "lightningcss-win32-arm64-msvc@npm:1.33.0": "5e4b58d7a41fe3c37ce2af7b1a95c3722a6064a84fb6286ba2cf1106651223403b5a5863ecd3eb8fb9732480e612e30d786b859329391b0197dffc88ca18c953",
+  "lightningcss-win32-x64-msvc@npm:1.33.0": "7beb4c8580f9ea45fea6d92a8de42f706c4935b2ca68f4f5163a2bd9f6ed1574f7e53686e4927883078b07a4063a9fffdc4b41968568354259066c7a70c156a4",
+  "napi-windows-process-start-time@npm:0.1.0": "08a3d3afa8afcdd84898951c9f83bb03d23127746c2d1300a9236852ae846c183304976498201848c4017bab89f5dc8dcae11342cefa452fd0ee5be4b9c0d0e1"
 }
diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
index 543672e79260..76d969f82f8a 100644
--- a/pkgs/by-name/co/corepack/package.nix
+++ b/pkgs/by-name/co/corepack/package.nix
@@ -15,7 +15,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "corepack";
-  version = "0.36.0";
+  version = "0.37.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "nodejs";
     repo = "corepack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oa/4Zjw1UIOt/mTPiBGSKhokDMoBMwhrKi7l3qcKqkI=";
+    hash = "sha256-8CZ1Jx8+I8Q2NFGfU6nBZexybYMkrd61DlM2Bl8VAWY=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +43,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       missingHashes
       src
       ;
-    hash = "sha256-LAzlLQUmjdxg/NNHgCwVK499RM6p/8csrHow6UAMJUY=";
+    hash = "sha256-rob27O77oqUbQedUKFGe1EVkcTQUpn0d39tFr/tP/08=";
   };
 
   postPatch = ''
