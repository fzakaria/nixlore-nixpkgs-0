From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] google-cloud-sdk: 565.0.0 -> 570.0.0
Date: Wed, 27 May 2026 14:47:13 +0000
Message-ID: <524872.patch.0811b44efb71@nixpkgs.nixlore.dev>
In-Reply-To: <524872@nixpkgs.nixlore.dev>
References: <524872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524872/commits/0811b44efb7130743c588c1fc1cd011f9bc63708
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-cloud-sdk/components.json       | 1108 ++++++++---------
 pkgs/by-name/go/google-cloud-sdk/data.nix     |   22 +-
 2 files changed, 565 insertions(+), 565 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.json b/pkgs/by-name/go/google-cloud-sdk/components.json
index 7a11bb526e05..acc4d7db6250 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.json
+++ b/pkgs/by-name/go/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "73eeb0b0222c8c72ce1cbba3c2ca787d7d89eabc5226463fd59a404f76280138",
         "contents_checksum": "a0096c5a5f0a315397d46a44d19b63f26bca1607a833260032e1efa03d44c9a7",
         "size": 761,
-        "source": "components/google-cloud-sdk-alpha-20260410153504.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "2026.04.10"
+        "build_number": 20260522195849,
+        "version_string": "2026.05.22"
       }
     },
     {
@@ -266,15 +266,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.2.58"
+        "version_string": "0.2.60"
       }
     },
     {
       "data": {
-        "checksum": "b298e696fc87bbb38f2c50f99a043049c76e50477f301e8e53a8bbfd2c4a4b8d",
-        "contents_checksum": "ab06e191832a1a62d7523aa0f5581459bd6e15089beda487c4f459eb2f67bb39",
-        "size": 67053785,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20260102151133.tar.gz",
+        "checksum": "4cb8769ee931297704a26d339c54c1fda5537e926795707eac9ff063d44dfacf",
+        "contents_checksum": "110a7a982fb7ec193f89b03ab65b915de27f054154d6c419fac7b4ae4c15d6bc",
+        "size": 69358163,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -299,16 +299,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260102151133,
-        "version_string": "0.2.58"
+        "build_number": 20260515041400,
+        "version_string": "0.2.60"
       }
     },
     {
       "data": {
-        "checksum": "238101f743618297db819db3a19706bd7411bd123a03e9661cb09ae569c93c56",
-        "contents_checksum": "0fb515e859b2df6d959dea5f22249b7cad19803dad3748afb8651ecca2a6fda4",
-        "size": 71413966,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20260102151133.tar.gz",
+        "checksum": "3c54ed23e09a9c728d01a623b2b90f21333e228b742baa55c569529314ca7036",
+        "contents_checksum": "e59ead23a5f4a0f0783e2dd75d420ae428b809213801cc309fd3be859346f05a",
+        "size": 74023167,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -333,16 +333,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260102151133,
-        "version_string": "0.2.58"
+        "build_number": 20260515041400,
+        "version_string": "0.2.60"
       }
     },
     {
       "data": {
-        "checksum": "f1efb0b6cf0bea087364ae456222b341e1abc9326f5c3035af5eecd38c610b1a",
-        "contents_checksum": "0fb515e859b2df6d959dea5f22249b7cad19803dad3748afb8651ecca2a6fda4",
-        "size": 71413969,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20260102151133.tar.gz",
+        "checksum": "5bed345d9b39360190a14ff0b7068bfef82c5039948366b47e1da8415d3c472b",
+        "contents_checksum": "e59ead23a5f4a0f0783e2dd75d420ae428b809213801cc309fd3be859346f05a",
+        "size": 74023170,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -367,16 +367,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260102151133,
-        "version_string": "0.2.58"
+        "build_number": 20260515041400,
+        "version_string": "0.2.60"
       }
     },
     {
       "data": {
-        "checksum": "1dc7553fe061dbd35a985874498f145798df8737a09707aa2f34b2c6a4ed92ef",
-        "contents_checksum": "9e6c25dd1d4969a82e5437fce3267ab8c71df6caa5620806e526ab79681ace80",
-        "size": 60229916,
-        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20260102151133.tar.gz",
+        "checksum": "89cd968f9b42cb49c4957acc5d555b1221a133f400b051229ec0a0e31ff698fa",
+        "contents_checksum": "d3c2165a535740cab9a63cf8c968bfe2112808de6197de385fa13f16fa7a5aa1",
+        "size": 62310892,
+        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -401,16 +401,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260102151133,
-        "version_string": "0.2.58"
+        "build_number": 20260515041400,
+        "version_string": "0.2.60"
       }
     },
     {
       "data": {
-        "checksum": "114b371a280568d595ffaf45fd88d2ee9ae42aefa1267c5e529c2249eaa9d792",
-        "contents_checksum": "fdf99d3ec6bde9aaf695304e4860f46beedec8736a824672c6f9708bdb44a13e",
-        "size": 60841004,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20260102151133.tar.gz",
+        "checksum": "13b3ec43b2c88d3aab608afda19cb9f3c66e720b42f267ac982b926a80990647",
+        "contents_checksum": "38cace8d139e4bf414da54a51d43cfa72d3ae31a867f5be86271fb24786b6e39",
+        "size": 63442983,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -435,16 +435,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260102151133,
-        "version_string": "0.2.58"
+        "build_number": 20260515041400,
+        "version_string": "0.2.60"
       }
     },
     {
       "data": {
-        "checksum": "47dd04a8d52c2a7194dc4e499bc2b2a229ed4f3b2516f0e547ed363eee596e61",
-        "contents_checksum": "ad32514fbcb59980c07e2d02ea1949bcb8ab54ab83b687a5fdde0f1931ea402c",
-        "size": 65734697,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20260102151133.tar.gz",
+        "checksum": "884391e4612374de3bc57b2625e9c55958f201570d983e5996544106458dcc93",
+        "contents_checksum": "dd0041716719173c1b721044f281065111e84d882ea47554cd744d2eceb434d5",
+        "size": 68230340,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -469,16 +469,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260102151133,
-        "version_string": "0.2.58"
+        "build_number": 20260515041400,
+        "version_string": "0.2.60"
       }
     },
     {
       "data": {
-        "checksum": "1d44d98d8d116720045a1b9c627c29e80d02917da62f9e3d2329fd57d81ee6f6",
-        "contents_checksum": "8326e19a9f889eef66edaf0a5a7239b1e29ae3fb86c75d36b351c59b0d5d4b9e",
-        "size": 62739962,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20260102151133.tar.gz",
+        "checksum": "112568aa8f217244d9ee6d7005808a980dfbec829f402f98e666e562b29f1767",
+        "contents_checksum": "192606608c4e25892446d1c3c9107616d7791a719660502e58404cfd8bb9b3e8",
+        "size": 65436990,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -503,16 +503,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260102151133,
-        "version_string": "0.2.58"
+        "build_number": 20260515041400,
+        "version_string": "0.2.60"
       }
     },
     {
       "data": {
-        "checksum": "ce4d88fab44d3ac14640403d148f6b4e639b1f67b08ec54f336716faaa705161",
-        "contents_checksum": "e1e908914eb7b7c9bf760a25b3597427a866361099872863bb963a5d87b3f59b",
-        "size": 66316905,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20260102151133.tar.gz",
+        "checksum": "ddaecebdafdd96b5a3bfe85c3d3546673e432572aeb8855e61250df87db8fd42",
+        "contents_checksum": "7994a6c0da7e92a8abddc3fc38a5ce7e42e56829e38f923ad1ccb024dd394ac7",
+        "size": 68812425,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -537,8 +537,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260102151133,
-        "version_string": "0.2.58"
+        "build_number": 20260515041400,
+        "version_string": "0.2.60"
       }
     },
     {
@@ -577,15 +577,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.9.77"
+        "version_string": "1.9.78"
       }
     },
     {
       "data": {
-        "checksum": "0c4e850aa0c00fd5aa61db166b9a741bde4fb9942d5074a722a5dc154dcd373c",
-        "contents_checksum": "c082340d4a272588181c290e05f2a979be7efe266ee81773736283ed01847271",
-        "size": 5503969,
-        "source": "components/google-cloud-sdk-app-engine-go-darwin-arm-20260217161033.tar.gz",
+        "checksum": "4a7645f9c02bead2194ac9ce3135eafbc7ef7779c98427b502273d7bd6a0e293",
+        "contents_checksum": "52825fcedc916fa5826b736cbed38e53a21f4dd78e780b99a2fe29847bfde0ef",
+        "size": 5412291,
+        "source": "components/google-cloud-sdk-app-engine-go-darwin-arm-20260501041631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -612,16 +612,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.9.77"
+        "build_number": 20260501041631,
+        "version_string": "1.9.78"
       }
     },
     {
       "data": {
-        "checksum": "9b5a363600fc7e61b1be859451e1753c3d5cf278a17af2e344c99133607f0085",
-        "contents_checksum": "f24914202ea35a2b61c07d668f21500b2e2334293902cfbd9993f66db1c85c07",
-        "size": 5880143,
-        "source": "components/google-cloud-sdk-app-engine-go-darwin-x86_64-20260217161033.tar.gz",
+        "checksum": "000f7a6d154760569113e2375c3ae2d73dbfbb0c795e7b0666ea9ff859f7200d",
+        "contents_checksum": "24642b6890ab1e100a68d9795a9a9500c98c259929b8a04b18b8b515b59d9746",
+        "size": 5788698,
+        "source": "components/google-cloud-sdk-app-engine-go-darwin-x86_64-20260501041631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -648,16 +648,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.9.77"
+        "build_number": 20260501041631,
+        "version_string": "1.9.78"
       }
     },
     {
       "data": {
-        "checksum": "d62306f911da8a3a4857e4a82268d19925261b74d0e4f2a0e19a06cdfb0894f4",
-        "contents_checksum": "9061b1ee77e1aae118e3030d5242547940f946bbbf75a6f6c23858592a02ee48",
-        "size": 5229594,
-        "source": "components/google-cloud-sdk-app-engine-go-linux-arm-20260217161033.tar.gz",
+        "checksum": "adf1b68c87e1b44490af2333bae55e7c1405ab71433d7faff7c00a2ca27277c8",
+        "contents_checksum": "9b3b0c928d0b9b50bed26c3a3158aafab25e2b6f8424c3d1153210b2476a8c3f",
+        "size": 5152112,
+        "source": "components/google-cloud-sdk-app-engine-go-linux-arm-20260501041631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -684,16 +684,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.9.77"
+        "build_number": 20260501041631,
+        "version_string": "1.9.78"
       }
     },
     {
       "data": {
-        "checksum": "e104ca239580b3532294ba57810e72ec57b96d290159607baedb50f6de6e4903",
-        "contents_checksum": "44153a778ae107327c0d3a1ab526f923dbf45a54b39fe94edb9635b9693fd73e",
-        "size": 5598086,
-        "source": "components/google-cloud-sdk-app-engine-go-linux-x86-20260217161033.tar.gz",
+        "checksum": "89492c7365acac5a1dfa312230cd8e386390f6de481082676fac813b86fd7974",
+        "contents_checksum": "e58667258164a5b5f3a35cba3cd5a324e9d1789ab4259ae8a9baf1bc9e26cc99",
+        "size": 5502271,
+        "source": "components/google-cloud-sdk-app-engine-go-linux-x86-20260501041631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -720,16 +720,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.9.77"
+        "build_number": 20260501041631,
+        "version_string": "1.9.78"
       }
     },
     {
       "data": {
-        "checksum": "2b821c5052293a509526bd3aabf38b39b89d0c11721f20b0d89d7fa8aa46d79d",
-        "contents_checksum": "6b2f87e4eba5110e3be5f38ad363bac2b6f7f0b7aa5bf3478dd6c2b86aa87493",
-        "size": 5718820,
-        "source": "components/google-cloud-sdk-app-engine-go-linux-x86_64-20260217161033.tar.gz",
+        "checksum": "462c064f1609a55ebb577981348eae28a144c069c260fde5be29eb89251cc5c0",
+        "contents_checksum": "09b76424fe458581f5e735c99546707a4a794a5432c09386ab0c4e92c0404170",
+        "size": 5630104,
+        "source": "components/google-cloud-sdk-app-engine-go-linux-x86_64-20260501041631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -756,16 +756,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.9.77"
+        "build_number": 20260501041631,
+        "version_string": "1.9.78"
       }
     },
     {
       "data": {
-        "checksum": "680dc0cb891253d5ed9f9f41ed48f386a1657d830f53dbae1444717a9d5a0943",
-        "contents_checksum": "3bb54627e50ba8213361607259cdca8235182e3cefe87be50f6b34b653dbf481",
-        "size": 5698352,
-        "source": "components/google-cloud-sdk-app-engine-go-windows-x86-20260217161033.tar.gz",
+        "checksum": "62000b9e2abbe8c9a6519b0b17bc821a0a29ae6d2394ccc22851e8a8f304183d",
+        "contents_checksum": "87849518ae930ae4c7bf32b4c8d8ec8ca682a6d92564026031a2cdce63f9b109",
+        "size": 5610451,
+        "source": "components/google-cloud-sdk-app-engine-go-windows-x86-20260501041631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -792,16 +792,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.9.77"
+        "build_number": 20260501041631,
+        "version_string": "1.9.78"
       }
     },
     {
       "data": {
-        "checksum": "47e5faafd8f33a44d3ea72d4c500ff2cef46c1826c9376c43edaa608a42ba79f",
-        "contents_checksum": "7c6bf095c1af6da68979687f6d9448358661ef8e09d3995254ffb523bf569697",
-        "size": 5777746,
-        "source": "components/google-cloud-sdk-app-engine-go-windows-x86_64-20260217161033.tar.gz",
+        "checksum": "af8857030e1df692a61a3b0ee840717448f328111250a4f7c050c306d0627f67",
+        "contents_checksum": "fccbd14d5878f3f3b00f639f824109fa9ba78f32ad19ff53c7133272fc6ae965",
+        "size": 5691463,
+        "source": "components/google-cloud-sdk-app-engine-go-windows-x86_64-20260501041631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -828,8 +828,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.9.77"
+        "build_number": 20260501041631,
+        "version_string": "1.9.78"
       }
     },
     {
@@ -1050,10 +1050,10 @@
     },
     {
       "data": {
-        "checksum": "a5e0e706365473c8f97ae55cda35289f9248798626d6f2d0725f956628de502f",
-        "contents_checksum": "3a6453b1dad59e5fcc223756bcd0dd0e6a9f172129721c3ebe3b71b4811c3355",
-        "size": 160451301,
-        "source": "components/google-cloud-sdk-app-engine-java-20260309182415.tar.gz",
+        "checksum": "3db5cc5c80c171b9cbc739b66195f42348c9e9206a3d15fb6d3205a139b26364",
+        "contents_checksum": "e87bce45f050c4ea31e5fe9a989b623bccbf4536960272db741caed38ccd4bc8",
+        "size": 161209627,
+        "source": "components/google-cloud-sdk-app-engine-java-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1072,8 +1072,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260309182415,
-        "version_string": "5.0.0"
+        "build_number": 20260515041400,
+        "version_string": "5.0.2"
       }
     },
     {
@@ -1138,7 +1138,7 @@
         "checksum": "0034138f7ee8d13690dae0a1443a09ecbdae1e45497360c14dabd2c57a79c8a2",
         "contents_checksum": "eee82cd34806ce26487960b9cf1705786ccf975d34390b179f7b89307dc51044",
         "size": 758,
-        "source": "components/google-cloud-sdk-beta-20260410153504.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1156,8 +1156,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "2026.04.10"
+        "build_number": 20260522195849,
+        "version_string": "2026.05.22"
       }
     },
     {
@@ -1481,10 +1481,10 @@
     },
     {
       "data": {
-        "checksum": "14ed719ff905515c55f5e5e2296f5c18e3e73b1057dbfc08332815deb376607e",
-        "contents_checksum": "40c29ae66dbe4d732e10370c712c84492063b9f0f3f4e0220df6f55c36afdd64",
-        "size": 1931708,
-        "source": "components/google-cloud-sdk-bq-20260327141905.tar.gz",
+        "checksum": "36dc0169d6d96c354014efe4b23496b1577d4c376aa962df37e546cde0a0701f",
+        "contents_checksum": "1ceb90c12a731219fed64ba6e5afee62e3f1b38cc041f111515fde99865990c3",
+        "size": 1961600,
+        "source": "components/google-cloud-sdk-bq-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1504,16 +1504,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "2.1.31"
+        "build_number": 20260522195849,
+        "version_string": "2.1.32"
       }
     },
     {
       "data": {
-        "checksum": "abc8c83339176db3b14b0de33f9584577bc2497de0b336afb2c6826a1993b7a5",
-        "contents_checksum": "9df158b40a61db586b1b0efaeb0e354675d373c9ea3d36ab098a33d27e863bef",
-        "size": 1932,
-        "source": "components/google-cloud-sdk-bq-nix-20260323151659.tar.gz",
+        "checksum": "fb69283850a53d12ff842dc50359565dd2e970609f649938d056676fa179f976",
+        "contents_checksum": "f3ba61ab364ab78f073dc3cee56d36a0466793f9ac17678124b8f2c18fe43739",
+        "size": 1948,
+        "source": "components/google-cloud-sdk-bq-nix-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1539,16 +1539,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260323151659,
-        "version_string": "2.1.30"
+        "build_number": 20260424041539,
+        "version_string": "2.1.31"
       }
     },
     {
       "data": {
-        "checksum": "208605a23717689e0792ba4e356e124a6c229b3c43345da772d54547bb30b218",
-        "contents_checksum": "2158266e117090827817fdcd65aab4150e517c02b1e7e7730868a10c5546ec9b",
-        "size": 4017,
-        "source": "components/google-cloud-sdk-bq-win-20260323151659.tar.gz",
+        "checksum": "ed1dd7352dd6fd0aed06970e312b82831b5ec21c60b9fb535f701cb8cd757c14",
+        "contents_checksum": "73de3428c9002e1e1643d9aca7db72d7a406f489fb3532eba427488efa59d023",
+        "size": 4030,
+        "source": "components/google-cloud-sdk-bq-win-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1571,8 +1571,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260323151659,
-        "version_string": "2.1.30"
+        "build_number": 20260424041539,
+        "version_string": "2.1.31"
       }
     },
     {
@@ -1582,8 +1582,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.13 install.",
-        "display_name": "Bundled Python 3.13"
+        "description": "Provides stand-alone Python 3.14 install.",
+        "display_name": "Bundled Python 3.14"
       },
       "gdu_only": false,
       "id": "bundled-python3",
@@ -1602,7 +1602,7 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.13.12"
+        "version_string": "3.14.4"
       }
     },
     {
@@ -1611,8 +1611,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.13.11 installation for UNIX.",
-        "display_name": "Bundled Python 3.13"
+        "description": "Provides stand-alone Python 3.14.5 installation for UNIX.",
+        "display_name": "Bundled Python 3.14"
       },
       "gdu_only": false,
       "id": "bundled-python3-unix",
@@ -1630,15 +1630,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.13.11"
+        "version_string": "3.14.5"
       }
     },
     {
       "data": {
-        "checksum": "dddbc2ac00edc8b3be16fca0dbc411b8b712217ab1849e1ad85813d79f882bcd",
-        "contents_checksum": "1643f4b21c85229e8b40db44953b40072cd4df7ccd48cfcc95c63e68acbbd214",
-        "size": 146063125,
-        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20260403133411.tar.gz",
+        "checksum": "5c4ce4eb75b99cd5e06fae99f6e45c42b88df3225699629715dba64a85a7fd39",
+        "contents_checksum": "f23b948b0e0ed0d93d7e3e51375347b1f72212ce6b5d70b4e8729e404e415b8f",
+        "size": 27198113,
+        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1646,8 +1646,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.13.11 installation for UNIX.",
-        "display_name": "Bundled Python 3.13 (Platform Specific)"
+        "description": "Provides stand-alone Python 3.14.5 installation for UNIX.",
+        "display_name": "Bundled Python 3.14 (Platform Specific)"
       },
       "gdu_only": false,
       "id": "bundled-python3-unix-linux-x86_64",
@@ -1664,16 +1664,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260403133411,
-        "version_string": "3.13.11"
+        "build_number": 20260522195849,
+        "version_string": "3.14.5"
       }
     },
     {
       "data": {
-        "checksum": "0d96baac311687b5c1a91d6a7720eb9fe2f5a14907c7207344ac3597538b1c6f",
-        "contents_checksum": "e53d6df7390a516a4cc84f9e2ae655cb4c7fae462f83a3939dd9d1bcd2eb0cd8",
-        "size": 20447592,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20260403133411.tar.gz",
+        "checksum": "393967c25a467c4faaadda895810a1f725d1c2416fc29e1a4f3c08c57e0c6949",
+        "contents_checksum": "78156598f73fc69a32f30a5efac14c526cf8f44ccf2a7e0ef2db75b915331772",
+        "size": 21432688,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1681,8 +1681,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.13 install.",
-        "display_name": "Bundled Python 3.13 (Platform Specific)"
+        "description": "Provides stand-alone Python 3.14 install.",
+        "display_name": "Bundled Python 3.14 (Platform Specific)"
       },
       "gdu_only": false,
       "id": "bundled-python3-windows-x86",
@@ -1699,16 +1699,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260403133411,
-        "version_string": "3.13.12"
+        "build_number": 20260522195849,
+        "version_string": "3.14.4"
       }
     },
     {
       "data": {
-        "checksum": "7295f06b24ac02a47ebb961084e27879b89e0e2e316787eb1cb20c45f6ef80d5",
-        "contents_checksum": "c780b4cd0be554fd140159a1dab72c2a854ded9b7056102927a3710ba36628dd",
-        "size": 22921013,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20260403133411.tar.gz",
+        "checksum": "dbe1d783730a03c1fe04b47a1e8611754ee021433e2dbbaf8194fc958355f148",
+        "contents_checksum": "0b369522fe69d7c12f178e1ed3b15f6dd15e8fa94d05f1be10c96e75930f81f4",
+        "size": 23967274,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1716,8 +1716,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.13 install.",
-        "display_name": "Bundled Python 3.13 (Platform Specific)"
+        "description": "Provides stand-alone Python 3.14 install.",
+        "display_name": "Bundled Python 3.14 (Platform Specific)"
       },
       "gdu_only": false,
       "id": "bundled-python3-windows-x86_64",
@@ -1734,8 +1734,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260403133411,
-        "version_string": "3.13.12"
+        "build_number": 20260522195849,
+        "version_string": "3.14.4"
       }
     },
     {
@@ -1773,15 +1773,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.25.1"
+        "version_string": "1.25.2"
       }
     },
     {
       "data": {
-        "checksum": "092bf445fff0d3ce7d9a9dff3b7f7eacdc92a5f1b35e01148f4689bb627e2639",
-        "contents_checksum": "55cbc0f2ec0f3b1b36013a277f951f98723a48bdcd0ba9f6dfc752c2012a3db0",
-        "size": 20796374,
-        "source": "components/google-cloud-sdk-cbt-darwin-arm-20260217161033.tar.gz",
+        "checksum": "f9fd7befc6d028f7a38fa34099492c16c49f901130e640c99ab943acb4387f48",
+        "contents_checksum": "f3011e5d199b7e152c687bed956594262fffe3adc7f71ab867c01df00d1d093f",
+        "size": 21326663,
+        "source": "components/google-cloud-sdk-cbt-darwin-arm-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1806,8 +1806,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.25.1"
+        "build_number": 20260424041539,
+        "version_string": "1.25.2"
       }
     },
     {
@@ -1846,10 +1846,10 @@
     },
     {
       "data": {
-        "checksum": "18ff60ab4d412c080e2aafb3d0b37fc95a122450d92cc4dbfaeb40e787e6b485",
-        "contents_checksum": "a196ee578599e4aa45c03417c49b3787be1a3f5123f7c73cc935ed9b0ff64feb",
-        "size": 21763929,
-        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20260217161033.tar.gz",
+        "checksum": "6f304bf2676ba73f645301dbb6a07572f762f46a49150fafd3485822aeaaf07c",
+        "contents_checksum": "a341842a8a8eab06f64bd69ad1ced22bd9256fb96e028bf7f3914236c7c553f0",
+        "size": 22520002,
+        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1874,16 +1874,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.25.1"
+        "build_number": 20260424041539,
+        "version_string": "1.25.2"
       }
     },
     {
       "data": {
-        "checksum": "30dd7bac4e8d3faeb012e41862ccd2cd1731d084af481450e2c4850453f7a393",
-        "contents_checksum": "869c7b9b35fc25530c5f8d77e486e572e422f6cfab371eda3baf1095de506de0",
-        "size": 20154986,
-        "source": "components/google-cloud-sdk-cbt-linux-arm-20260217161033.tar.gz",
+        "checksum": "2b1d69e9d6aeb15b41b36b54efb674be18b6ec7440991080c3ad42179cca1986",
+        "contents_checksum": "50aa5541c8926d3b7eb03021e48055802e44a2420369eaf0e054cb4070c0842d",
+        "size": 19784836,
+        "source": "components/google-cloud-sdk-cbt-linux-arm-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1908,16 +1908,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.25.1"
+        "build_number": 20260424041539,
+        "version_string": "1.25.2"
       }
     },
     {
       "data": {
-        "checksum": "36aa7410222e083ad4689184dd1ea823e29438a788ce633dfe31d0b2eeb2bb3d",
-        "contents_checksum": "97c98ea62a565e8f052c5b304bd67714a6f6ef5a747b08581370e9995f023785",
-        "size": 20181843,
-        "source": "components/google-cloud-sdk-cbt-linux-x86-20260217161033.tar.gz",
+        "checksum": "afefc26436f77b94b9c2187161fd99b10158f84826c56ecdf93b3aaa9cad3c45",
+        "contents_checksum": "1383c094cce313f9965a254e5083f6f439718a3e6421007f51a468269fa3711a",
+        "size": 20389607,
+        "source": "components/google-cloud-sdk-cbt-linux-x86-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1942,16 +1942,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.25.1"
+        "build_number": 20260424041539,
+        "version_string": "1.25.2"
       }
     },
     {
       "data": {
-        "checksum": "f6b2bf144c190242c49d4800f484bb2d603bfaddf6547e7c20944dd9a6f64ac1",
-        "contents_checksum": "4366b17eaeeb23b9b9f6295e5639bed2fc30b57ee6eac1f30758fcc63fedea2c",
-        "size": 21526844,
-        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20260217161033.tar.gz",
+        "checksum": "1c7ea5b19d163983766d2bcce9dc88421df5e4727132e0c51893e7452e800e71",
+        "contents_checksum": "52d17a72cd55254acd0368729f02d176aabc85f1ccc94f02de844cfe0f93ffc8",
+        "size": 21432769,
+        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1976,16 +1976,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.25.1"
+        "build_number": 20260424041539,
+        "version_string": "1.25.2"
       }
     },
     {
       "data": {
-        "checksum": "20e2697d752f61f988811177ad2c9238a4bcc57670f8c086d2a418bf1ee79be7",
-        "contents_checksum": "5839cc9c1dc663038f5cd40e2970e6bb8fbb675d058bcdc795053cb6dfd2f770",
-        "size": 20631234,
-        "source": "components/google-cloud-sdk-cbt-windows-x86-20260217161033.tar.gz",
+        "checksum": "b470ee082147eab2eac52135ef2f4549fdd90a9804f3975a3eb155cd98dee45f",
+        "contents_checksum": "7f7bc98850231ee8e07e8d1a4794e1603edd21bd6a207a718dd6dda760c4e14c",
+        "size": 20877576,
+        "source": "components/google-cloud-sdk-cbt-windows-x86-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2010,16 +2010,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.25.1"
+        "build_number": 20260424041539,
+        "version_string": "1.25.2"
       }
     },
     {
       "data": {
-        "checksum": "5e18637f6517cefb5bf300031d18bc326d8a8fb536b3e3e368020626817c04ec",
-        "contents_checksum": "51032dd5e908436dc1ce40cf60887e3c69a5ace04feb1952356c63d82ef8c821",
-        "size": 21805500,
-        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20260217161033.tar.gz",
+        "checksum": "1db39eaafb94c19001cd2b71533e6f712b622bf6e98f100cab943ae0242b241a",
+        "contents_checksum": "0fc24f91c86cd59d8afecd5f1464accadc27c30b2594486e6b6353a15437c0b1",
+        "size": 21689995,
+        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2044,8 +2044,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260217161033,
-        "version_string": "1.25.1"
+        "build_number": 20260424041539,
+        "version_string": "1.25.2"
       }
     },
     {
@@ -2210,10 +2210,10 @@
     },
     {
       "data": {
-        "checksum": "1c07a67e245e7e68884181e7a144c4a30741484dc890d8ea6c9caa4cb4eecede",
-        "contents_checksum": "9f6ed3282ab5dec172657c013163bc998d0d80c5977149821da177bdb5d49bdf",
-        "size": 66433677,
-        "source": "components/google-cloud-sdk-cloud-firestore-emulator-20260227192638.tar.gz",
+        "checksum": "a3bd4037091144ee5840816f78b4b25ed26629ec57db0b634fbcfddd39d8c4e0",
+        "contents_checksum": "85177a09be2f2195715951819e8333c72e402c2d6a58cfaf326f18a0ada82578",
+        "size": 68261824,
+        "source": "components/google-cloud-sdk-cloud-firestore-emulator-20260501041631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2231,8 +2231,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260227192638,
-        "version_string": "1.20.4"
+        "build_number": 20260501041631,
+        "version_string": "1.21.0"
       }
     },
     {
@@ -2464,15 +2464,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.5.51"
+        "version_string": "1.5.53"
       }
     },
     {
       "data": {
-        "checksum": "c0efad3f3a3bb06b3067bf0b90cd4db1509d50f8b6c51416e5bbdaa149e3baff",
-        "contents_checksum": "d6092cf4d85516311b93d359c2e0e7b9d7036bfa34ec622beaf787f8da0a127e",
-        "size": 46678640,
-        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20260323151659.tar.gz",
+        "checksum": "9a5100d3699466d8c060fa536945cf12a19220921007e1c214a29527e35db995",
+        "contents_checksum": "62a317b4944d0036dba58a4f3877a5c4525bc8b81a735fda74376510b9b7213c",
+        "size": 50862217,
+        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2498,8 +2498,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260323151659,
-        "version_string": "1.5.51"
+        "build_number": 20260515041400,
+        "version_string": "1.5.53"
       }
     },
     {
@@ -2536,15 +2536,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.21.2"
+        "version_string": "2.21.3"
       }
     },
     {
       "data": {
-        "checksum": "66bfe348acc6a469d7baaa6667251e99ded817e4a1d60734be1156fffaf88d1d",
-        "contents_checksum": "1a9f95bbeb63882132da3c35e6a4c0d9f5acfe43421f71a80bc6325f050498b7",
-        "size": 15427196,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20260327141905.tar.gz",
+        "checksum": "ccc27f0bf405d7656ab1930455c0ece1919aa2447bbb1f9cd9a098902e13f117",
+        "contents_checksum": "c31fa283f64a023628080a14ce5255a8ff81ec5c3cd645c5f7fde941e05f451d",
+        "size": 15533709,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2569,16 +2569,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "2.21.2"
+        "build_number": 20260424041539,
+        "version_string": "2.21.3"
       }
     },
     {
       "data": {
-        "checksum": "5a32522ce388be1ff83c030f7055a7319e3419e62bb1c605f51c3cd0e5b5dece",
-        "contents_checksum": "35b86ea5389520078207438fe96636816637de216aac9d4ae305708d3b501256",
-        "size": 16366732,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20260327141905.tar.gz",
+        "checksum": "ac4deb24ea77f49769273218638116a60ba7a46c4978653bad79d8c8cbc5f632",
+        "contents_checksum": "050562cbace683366124acfa2462bd4d189671794b0fe4298c65d838ceec0888",
+        "size": 16484543,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2603,16 +2603,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "2.21.2"
+        "build_number": 20260424041539,
+        "version_string": "2.21.3"
       }
     },
     {
       "data": {
-        "checksum": "9f4cb863dbd374d7284453a9a3ec7dfbb81fb1a24c0bbdd4e5496154ff23de3b",
-        "contents_checksum": "2e8c0b1409329ebc982bc72c4d9e0158261732824ec2ef24d430b03d6c77ce81",
-        "size": 14497926,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20260327141905.tar.gz",
+        "checksum": "fca9e3f259350bf751f57b3583bee37c7d686e4ab0befb45fd3e96502de45029",
+        "contents_checksum": "34643e2562bac5a38e1050060478b8a921ec48d9c00dc054c32e7ac59f93c4e4",
+        "size": 14594078,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2637,16 +2637,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "2.21.2"
+        "build_number": 20260424041539,
+        "version_string": "2.21.3"
       }
     },
     {
       "data": {
-        "checksum": "c4385c5426a0ccf65bdd26f1d84b9b51228800f047ae6ce30df76a36c9f59549",
-        "contents_checksum": "d225d015a9171a94d6a5506f89344392d1cb6f1a52b62b217b9bad6449994bc3",
-        "size": 15196834,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20260327141905.tar.gz",
+        "checksum": "c9963355720d0ae3289561f9e6ce5f8f217374200f165ca32ae3715e62af067b",
+        "contents_checksum": "c0d92f08ed238ccd65f18e398571271ac6ad543be87ff25d3781c7a3bd4e5a4e",
+        "size": 15299692,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2671,16 +2671,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "2.21.2"
+        "build_number": 20260424041539,
+        "version_string": "2.21.3"
       }
     },
     {
       "data": {
-        "checksum": "220b81e26f250a1c17f9c7da39bbfa23af1665a3b845b20bf3be0d14c7f9a860",
-        "contents_checksum": "8b5aae4edc1eee4e1d2f845f15adb915231300ac5b888f7cf2f171f6fdf19b58",
-        "size": 15787311,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20260327141905.tar.gz",
+        "checksum": "5d946f8b9e67cb67be7a8a7dbdcb61eb70269775d27912badebc99c151052278",
+        "contents_checksum": "66ecfaeeb1ef6f9e3f395ea141a0baee639abcdfffdcbf5ce25136d85fc3ece1",
+        "size": 15891668,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2705,16 +2705,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "2.21.2"
+        "build_number": 20260424041539,
+        "version_string": "2.21.3"
       }
     },
     {
       "data": {
-        "checksum": "f8032695f4f2740b2dc66300c208e2321fbf816a08a6865f6961c713fbb9105c",
-        "contents_checksum": "ee93caed952fb431cc26a65e4b857ed64b1948ebd78f5de26ffb3df6f5061383",
-        "size": 15249788,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20260327141905.tar.gz",
+        "checksum": "1d10fece3a49e9001e069f3149375840ae4e865cd4f3f006e5565e391f523a06",
+        "contents_checksum": "5382ac1b593a9fd5b6b9c6832e8265d4707780bb899db170d1681d7042256ee9",
+        "size": 15369544,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2739,16 +2739,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "2.21.2"
+        "build_number": 20260424041539,
+        "version_string": "2.21.3"
       }
     },
     {
       "data": {
-        "checksum": "f5ae1a5a4e840f5bbd0520c1d1d3acb115e64f97723a833cd936fdef77f6bcaa",
-        "contents_checksum": "e0b449f787c33095bfff5dddcd2a944e61847a2c2480e8ff4178de5ad1381549",
-        "size": 15658959,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20260327141905.tar.gz",
+        "checksum": "7566065d0fac9e6c5e60bc6d34cb12c1f09af2cb58c1e58ffd9c36e13eb5f2b8",
+        "contents_checksum": "dc9942f92f3d4dae8637d80a862edd7079d2cd6eb74340a41fb2ee7de545d9c0",
+        "size": 15767602,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2773,8 +2773,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "2.21.2"
+        "build_number": 20260424041539,
+        "version_string": "2.21.3"
       }
     },
     {
@@ -3258,10 +3258,10 @@
     },
     {
       "data": {
-        "checksum": "a8f4c5254d3f0305dd6190bc5443c13437ab46cb9e06c3cb791f7e227c33cf46",
-        "contents_checksum": "f962266f4e4c301cfd7b9fbd9f7f9ca208c357728e6c6ad92059fd4db2ae7087",
-        "size": 26586563,
-        "source": "components/google-cloud-sdk-core-20260410153504.tar.gz",
+        "checksum": "f50fd231823ec731cd34e038479a1f1670622be678ad2ef2efbc41cd387dd66a",
+        "contents_checksum": "d69db53551263a1d65b3ed6231372eece03c842e5b70222437561458d69704fe",
+        "size": 26931270,
+        "source": "components/google-cloud-sdk-core-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3283,16 +3283,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "2026.04.10"
+        "build_number": 20260522195849,
+        "version_string": "2026.05.22"
       }
     },
     {
       "data": {
-        "checksum": "df42b69344a9d9b7203783d732d90436d98ef62474fdb44034a66e23735fee63",
-        "contents_checksum": "aa64fad70746ed66eee52acdedd4d214c76909b14b639ac5bfcd49aecbd68217",
-        "size": 2323,
-        "source": "components/google-cloud-sdk-core-nix-20260323151659.tar.gz",
+        "checksum": "152d90d35cb838eae2b7c2a84412946921afbaf2357c42943266714a60c89d23",
+        "contents_checksum": "1b5311bbb6c2912d9788e39ecfba6dab60489bbe0be5cf6d883cff60c90ad09e",
+        "size": 2342,
+        "source": "components/google-cloud-sdk-core-nix-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3320,8 +3320,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260323151659,
-        "version_string": "2026.03.23"
+        "build_number": 20260424041539,
+        "version_string": "2026.04.24"
       }
     },
     {
@@ -3861,10 +3861,10 @@
     },
     {
       "data": {
-        "checksum": "0541f660e3090697bc8b8bcbc0f242894d9575e1781dec76fd7c63823166661b",
-        "contents_checksum": "d60f3411d14daca426e49f274cde72e9d2bc1fd51225bde607239d964e46405f",
-        "size": 1558950,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20260410153504.tar.gz",
+        "checksum": "1a730e2f148db27be49a79c0f5fd13e6ff6d0cd61996af38104bff20e174deb5",
+        "contents_checksum": "ce193dd2684864d6af596f158bf91c0a88bb17f99094c7f0f198f69ce0bc0582",
+        "size": 1559099,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3889,16 +3889,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
+        "build_number": 20260424041539,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "9b93a36b2257ef04c1fcf1e72b0271ac2b491eb3b08e49f1fd6f63444b534d32",
-        "contents_checksum": "d3ac239b0f3f725d33b78ce5a8c2865098f80f30cdd70391eb977e9a8fab58f4",
-        "size": 1651208,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20260410153504.tar.gz",
+        "checksum": "278095e31073ed94603319133bc710197f883c4f2c5f59442be67b482ed90035",
+        "contents_checksum": "e53488dbaadb47f379ac44bed2644f0a96d088f8b7f2cbf9a62c5323b301c4db",
+        "size": 1651138,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3923,16 +3923,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
+        "build_number": 20260424041539,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "d389d702cc09e0029f50140abffe7501324af16f2aad67c85b6cf0f35fa51058",
-        "contents_checksum": "be615287ed9702bb63fe3c6550bcedfe511cfab1a736f240c0e7704142e5685b",
-        "size": 1487655,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20260410153504.tar.gz",
+        "checksum": "92bbf024e7d94b2d3539b1d9ae291d023c82ad48782c884686bbd63b8b78aa97",
+        "contents_checksum": "998ae850dd5dba592b41d4b793434ace7f5cde7cbad1b0648981f19610e8ad39",
+        "size": 1487731,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3957,16 +3957,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
+        "build_number": 20260424041539,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "f031f3197f82bd0b0c2773f0c544aa95a18c61cd0446794dd9b14363c19e331a",
-        "contents_checksum": "bfdeb73269d61622c38d36bff696cf69b0bae1c0363d8a46f8de18c69bb9bbe3",
-        "size": 1530370,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20260410153504.tar.gz",
+        "checksum": "83c1ced62c360d6425607b315277ec5f1b87df8305682e55389fc9b50b436d7a",
+        "contents_checksum": "069ebcb975e9c016db5255a6f945ced5120ff87c5e1a0cf00460e71873643ffd",
+        "size": 1530126,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3991,16 +3991,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
+        "build_number": 20260424041539,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "72fd154b4293fc2cfbafa4f9081a1a11ddd11b59b105c1176adef29e0411e0f7",
-        "contents_checksum": "75ea40c1d7251f91d3ad79a7b388940ace58231919c1462603d9faf3861eb858",
-        "size": 1609196,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20260410153504.tar.gz",
+        "checksum": "8340d041176f82eb5f3317be38a9747423277929f9c1ac90f0772619dc4be55d",
+        "contents_checksum": "7ce85b1d6a7b2200b7f292b63a3d7a80c99321a994ee8c4b669fba5cfb476983",
+        "size": 1609375,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4025,16 +4025,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
+        "build_number": 20260424041539,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "52a84db60214ce54c12213a3bd863e8901acda8e155434d2329b4eb643ebe9f0",
-        "contents_checksum": "fb06d15cccf5cfe4e35de0e69eeeca294e7cd8855ad43ee1f96cf54f82696378",
-        "size": 1550513,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20260410153504.tar.gz",
+        "checksum": "1b4f1fe769807106e5dac8f684a20587d5c28c9615c90db31284660e329edc43",
+        "contents_checksum": "880ceb265b3c04cacafbb22c2abf8e7b188af4a3352d8310faed6419cd79993b",
+        "size": 1550255,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4059,16 +4059,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
+        "build_number": 20260424041539,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "2120256b9383959c410ffb4e3fa74a5bbd2e942fcd4237d44d3763ea85f89188",
-        "contents_checksum": "28f85192de753c26b9f44b1889425b784a11be988a5e705d4647be1c995b8d55",
-        "size": 1617397,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20260410153504.tar.gz",
+        "checksum": "f6d498b68a667e5e0ce8849f4d72230ae84d1b8c6d61ea70bb1333596b67f229",
+        "contents_checksum": "293b57b50e20dce38e73028f556dd86fafa194cc3d49bee255702418a553a115",
+        "size": 1617351,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4093,16 +4093,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
+        "build_number": 20260424041539,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "649ebee16b03155a2bfbab5424452a892f42b360b4a23af2e3b8a4478d9dba98",
-        "contents_checksum": "e5ce6aeac49fffa4757f76248e5be9cf9881a19699d8bc4d2a297d6f619f4d59",
-        "size": 16981371,
-        "source": "components/google-cloud-sdk-gcloud-deps-20260410153504.tar.gz",
+        "checksum": "48ab2f1108df52ef8f9fdfe1243dc33cccad3268aab4bcb29541b90b30e92bb7",
+        "contents_checksum": "6fe354cc2c33e1bdd37254743c255fcda6e7813f2bac881b86bac7f173ea1692",
+        "size": 17004212,
+        "source": "components/google-cloud-sdk-gcloud-deps-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4126,8 +4126,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "2026.04.10"
+        "build_number": 20260522195849,
+        "version_string": "2026.05.22"
       }
     },
     {
@@ -4370,10 +4370,10 @@
     },
     {
       "data": {
-        "checksum": "cf587e5381873ed9fef7325b5f86eec0285bfc400a2b26522cb8a185faa87d11",
-        "contents_checksum": "2c27ac38e619b6ddcd6e88b057631bd28bddd212a3fd5c340e2659e99f5684f2",
-        "size": 9948689,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20260410153504.tar.gz",
+        "checksum": "b055b08477d447826318cd53ef9d7537ee3da7b9d2df156247c7074adaccb4f3",
+        "contents_checksum": "e1e7d958160e7a2ad3f12d771f657a1cd04a3f660587b611792e7f1dfea958ff",
+        "size": 10112315,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4399,7 +4399,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
+        "build_number": 20260522195849,
         "version_string": ""
       }
     },
@@ -4437,15 +4437,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.5.12"
+        "version_string": "0.5.15"
       }
     },
     {
       "data": {
-        "checksum": "b856c88990edab0d1167bff9ff515ec9dc872fd2f3e48c62938fc2adccdccada",
-        "contents_checksum": "91eac6b0f052871c6ef2ae56c331e77dea316ac6579ed75afeb0d2837aa5ce00",
-        "size": 3749853,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20260220152956.tar.gz",
+        "checksum": "e322b0636d5033317a228113355c3c57682fbb4dfc978f84fcd64142ee34f350",
+        "contents_checksum": "d29c922d2dedaabf5868580db9c85c12da89fffce2aae2dc9a8978ad8f720be9",
+        "size": 3630649,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4470,16 +4470,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260220152956,
-        "version_string": "0.5.12"
+        "build_number": 20260522195849,
+        "version_string": "0.5.15"
       }
     },
     {
       "data": {
-        "checksum": "13d2d1d3d7fe819637629f7ead4b52ea6089c8b603c836f0c41efdb6e99b6b1f",
-        "contents_checksum": "26830948567b470b14976894fe3b412d5163d705acd4928862853eac092df362",
-        "size": 3971422,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20260220152956.tar.gz",
+        "checksum": "007837056dc543d4d0d4beb710a9c99c3969295d14d64f32270aa090777adc97",
+        "contents_checksum": "5d66f00e48b7c11c827b5e7389eb1c04643b1c49e343b6f7c098b5e1737df861",
+        "size": 3965596,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4504,16 +4504,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260220152956,
-        "version_string": "0.5.12"
+        "build_number": 20260522195849,
+        "version_string": "0.5.15"
       }
     },
     {
       "data": {
-        "checksum": "fc8e7268e3b8e740303ff61a9242dc1b3bcd5635e297d1abef2e1a348869dadc",
-        "contents_checksum": "0d271901a543bd6f412d2feaba59586e8828d94404cf6bcf3cf0d9de276b58b8",
-        "size": 3605651,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20260220152956.tar.gz",
+        "checksum": "31621b10fce07b21a88346e7da879228679222c44f9cbbd79df8c15cce120abd",
+        "contents_checksum": "6493d898ea151ad3662418b326c6ebade1a4c6604c0d523c0c3381766c77e94a",
+        "size": 3505474,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4538,16 +4538,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260220152956,
-        "version_string": "0.5.12"
+        "build_number": 20260522195849,
+        "version_string": "0.5.15"
       }
     },
     {
       "data": {
-        "checksum": "fceadd809469924e0440bcefe657593098c2dfe75e3a3792d7c37daa0364162c",
-        "contents_checksum": "e3c192d9a116ab76eb3fb6f2279acc9606b7bbc08ba9de332b5ace88f0d931a9",
-        "size": 3798407,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20260220152956.tar.gz",
+        "checksum": "e6dd1df3549bebdf2fd1492913aae7fc17b496d1d1b3a946ea4d936fcdb2edb9",
+        "contents_checksum": "fd4891132ef39a28a75816b1e7916fd67c154ca60e0281adfeec654d73006468",
+        "size": 3766308,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4572,16 +4572,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260220152956,
-        "version_string": "0.5.12"
+        "build_number": 20260522195849,
+        "version_string": "0.5.15"
       }
     },
     {
       "data": {
-        "checksum": "6b88ad484c0eeadfc4853e98422333ae4c35b61acc51a96b72bab0ac54761db8",
-        "contents_checksum": "4e9229fdf2f66a91d5bc6c005003d89863b7767b5cf1dfa8814a5c3934b6460a",
-        "size": 3976354,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20260220152956.tar.gz",
+        "checksum": "6fe4d9912430671f1d1b3e214fccee6c8fd2b1e6153d816065a5d2702ec01920",
+        "contents_checksum": "39d859df3e858f73b0e8679d2986b51c449f163b509d1f94e99124e4023c1b10",
+        "size": 3917059,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4606,16 +4606,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260220152956,
-        "version_string": "0.5.12"
+        "build_number": 20260522195849,
+        "version_string": "0.5.15"
       }
     },
     {
       "data": {
-        "checksum": "12e12e83d7d6503d376fcde4e2a8bbb99e78e254d8316ab3d07b893d65955304",
-        "contents_checksum": "2f98a4d9293428561713103d5d130287919d70d5c056cfb0d8a2b9a0a4ce5a21",
-        "size": 3815313,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20260220152956.tar.gz",
+        "checksum": "4b510a9dd75910b08b635561245b91a8860b29336aa23f3b22a3f85f19ececec",
+        "contents_checksum": "3f3f17cfbbdee9cedd19ec92ee615f5c087395a4a72e5a4ffa1317949c9c8c22",
+        "size": 3921847,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4640,16 +4640,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260220152956,
-        "version_string": "0.5.12"
+        "build_number": 20260522195849,
+        "version_string": "0.5.15"
       }
     },
     {
       "data": {
-        "checksum": "99eebc0e2a79fb122ca7adbd4e24995e03105cbfabbc60bf82925710a07d3ff2",
-        "contents_checksum": "152bcd6eadbb29b185628d4d7fd6b619fcf9a4ae2c2ba10a3f1febf2387ff043",
-        "size": 4050346,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20260220152956.tar.gz",
+        "checksum": "790f083118d440b0aea63e7952a410e556011185f4fb1cecdea201661e24cfbd",
+        "contents_checksum": "6eb6578c4e15d8d1b2b434289f7da45922b1d714fa85e092249aaea788aa5bac",
+        "size": 4003072,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4674,16 +4674,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260220152956,
-        "version_string": "0.5.12"
+        "build_number": 20260522195849,
+        "version_string": "0.5.15"
       }
     },
     {
       "data": {
-        "checksum": "282fb40496d6ef4d3d0eaa7b29a7ea26d02506bb41f84393544edd3381c46a0f",
-        "contents_checksum": "95b0aa261263235323416ac127435fdfff219ea3bb95da5bf21e1c1a3adb4555",
-        "size": 12962580,
-        "source": "components/google-cloud-sdk-gsutil-20260309182415.tar.gz",
+        "checksum": "7547324a1843fa88f7ac9f21692bc489e3c3390fd77d875bb225745111ae5cc9",
+        "contents_checksum": "0758ee8a4e3cf55fd39183f4f367252ded3685d2133d9a2b1bb9b7b5d6378e6e",
+        "size": 12967034,
+        "source": "components/google-cloud-sdk-gsutil-20260501041631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4703,16 +4703,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260309182415,
-        "version_string": "5.36"
+        "build_number": 20260501041631,
+        "version_string": "5.37"
       }
     },
     {
       "data": {
-        "checksum": "a7590b08435016601eb963d4c1693a368a1296226d7bd2f8f2058c3b44dd7834",
-        "contents_checksum": "57ebeb7a58f7d9b9bd50a4856ec80cdb5626eee2fe4fab962187ffb66f1a572d",
-        "size": 1946,
-        "source": "components/google-cloud-sdk-gsutil-nix-20260323151659.tar.gz",
+        "checksum": "0574f2bbc2c2ff45a4e05bdcb105ad9130f700a8e3aa818da2cd048a953f95e6",
+        "contents_checksum": "d4b773405421bc2d55fa3855ff90f92b4b1664b3dae04d3355bddefea296e845",
+        "size": 1963,
+        "source": "components/google-cloud-sdk-gsutil-nix-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4738,16 +4738,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260323151659,
+        "build_number": 20260424041539,
         "version_string": "5.36"
       }
     },
     {
       "data": {
-        "checksum": "4d92a5c1cf35309d9aa00cd1cb76571b55546f94f78ffd2bf9ed681bbd62211f",
-        "contents_checksum": "69a520f59f5d635c04a68a955fc0ab0a718c4691c52d057ea88919db153dcb25",
-        "size": 4068,
-        "source": "components/google-cloud-sdk-gsutil-win-20260323151659.tar.gz",
+        "checksum": "d3a447517eb87490a3321cbbf6ccc61e1dede82e0780a45ce285e27038676a5e",
+        "contents_checksum": "586bb04007ace9f46492928751bd1b5a2d89619f6432b81c4d297d13d5d5fcb4",
+        "size": 4085,
+        "source": "components/google-cloud-sdk-gsutil-win-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4770,7 +4770,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260323151659,
+        "build_number": 20260424041539,
         "version_string": "5.36"
       }
     },
@@ -4803,15 +4803,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.873"
+        "version_string": "1.20.877"
       }
     },
     {
       "data": {
-        "checksum": "c4f6e50e7db2eba053d50b3fd4d7c543ab6c43296b5a515e117a3d3b89764276",
-        "contents_checksum": "d969a033492acc01499e224bc71c3e5facfc6ba45a6c85eaeed11791c5fbed78",
-        "size": 27619963,
-        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20260410153504.tar.gz",
+        "checksum": "ff7cd700cb1989ef19c2fc891739b34fa30194cd23e0c7dcda920c5dfeea9e2d",
+        "contents_checksum": "f97862978eb273e49fca2c82b4cd37c32c8bbd6e9ea8dd460d085c8db0dfd284",
+        "size": 27688540,
+        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4836,16 +4836,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "1.20.873"
+        "build_number": 20260515041400,
+        "version_string": "1.20.877"
       }
     },
     {
       "data": {
-        "checksum": "a1cb292cd3453f94d0c415d3448f2438a5649c2e5cc0e32bb82b9c9e8102e4e7",
-        "contents_checksum": "fbc8d07de04a1a16e20d53f7014c8a0f9b5801d8275a5e6527fbc29497f34049",
-        "size": 29667912,
-        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20260410153504.tar.gz",
+        "checksum": "183affcf57d81b0ea9a405a1fc02ec9a48d71428fc0e462cf45ade4991e357e1",
+        "contents_checksum": "6d01bb9e451787f4ff69216fe6ceebcddf3b2fb780f0f87fd44103c700e7f416",
+        "size": 29738252,
+        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4870,16 +4870,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "1.20.873"
+        "build_number": 20260515041400,
+        "version_string": "1.20.877"
       }
     },
     {
       "data": {
-        "checksum": "fbbff387c46fb2d242802a547c7bb5281d4934185f79905c98c643e9ca1e24a3",
-        "contents_checksum": "e7c2599cb65aeb6add263af86be84de4f3bf0c381f047572c78419ad5279e74f",
-        "size": 25794794,
-        "source": "components/google-cloud-sdk-istioctl-linux-arm-20260410153504.tar.gz",
+        "checksum": "8dc2b09bf92615afe926d17c5a4e2094802bc4e11fe50d81611f8961bc3374fa",
+        "contents_checksum": "6a48260c4ec1cef46258c10c0d71e4a1c7b644c8d0473c204b8e01fb48a838c6",
+        "size": 25836266,
+        "source": "components/google-cloud-sdk-istioctl-linux-arm-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4904,16 +4904,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "1.20.873"
+        "build_number": 20260515041400,
+        "version_string": "1.20.877"
       }
     },
     {
       "data": {
-        "checksum": "b73e08d15a137da57046d240cc70df020f0947867f13705ec1249acf48d03e20",
-        "contents_checksum": "db7df82d1aae4c75c05274a20f30e82521bad04fa081cfb0590229cdd262cf11",
-        "size": 28626471,
-        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20260410153504.tar.gz",
+        "checksum": "a4c524a879f7166654585df74ef966b461e3aff409c6a5521bbdc1b53e286be4",
+        "contents_checksum": "48b7357f5c617b18413403b4ad75d5e099f57bee387fe07024e03eca2e27193e",
+        "size": 28677993,
+        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4938,8 +4938,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "1.20.873"
+        "build_number": 20260515041400,
+        "version_string": "1.20.877"
       }
     },
     {
@@ -4971,15 +4971,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.0-beta.60"
+        "version_string": "1.0.0-beta.62"
       }
     },
     {
       "data": {
-        "checksum": "58cf016d08a31e44eee0d1931ec1ee67a34e35f8ddf5c5dada828aecba5dabaf",
-        "contents_checksum": "066d99b33af4b6535beb0ccd1e3fb0beb97d38295313595f24cb1f6f148f39f3",
-        "size": 16755933,
-        "source": "components/google-cloud-sdk-kpt-darwin-arm-20260209155903.tar.gz",
+        "checksum": "5ba2d4a6f7a166a56ce92c3cff9e2147dbaa08e7623dfd5264708f7664eb4d09",
+        "contents_checksum": "042edad6ea73acbfa8cb8b642e6326dbfb4d1557571efaeef6a315f572d824df",
+        "size": 17187175,
+        "source": "components/google-cloud-sdk-kpt-darwin-arm-20260508041647.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5004,16 +5004,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260209155903,
-        "version_string": "1.0.0-beta.60"
+        "build_number": 20260508041647,
+        "version_string": "1.0.0-beta.62"
       }
     },
     {
       "data": {
-        "checksum": "d832fb0bd7134ce74694b985f0d3185a5623532779d242124bd86f1848b66766",
-        "contents_checksum": "818324482c7a1ecfc13a1286fc06394457ca5daf604d8344e3473e7de8277280",
-        "size": 18236441,
-        "source": "components/google-cloud-sdk-kpt-darwin-x86_64-20260209155903.tar.gz",
+        "checksum": "4f6c1f5eaebf334deb290a270c4795dc87d256b4ea8b1a187f28455189c2b3f1",
+        "contents_checksum": "844a88d74b6ab552dfda4612bbce30c8cd30c3c27e0a697510f09cbcf01792e5",
+        "size": 18703765,
+        "source": "components/google-cloud-sdk-kpt-darwin-x86_64-20260508041647.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5038,16 +5038,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260209155903,
-        "version_string": "1.0.0-beta.60"
+        "build_number": 20260508041647,
+        "version_string": "1.0.0-beta.62"
       }
     },
     {
       "data": {
-        "checksum": "236b4e231d0489bebf7e268b468595d8c072cb263ab53a0b3000f52c6263d845",
-        "contents_checksum": "2d584ffb4e4ea5061391edd86b4e2545ef240f437bb810296903a827bdf07c93",
-        "size": 15980447,
-        "source": "components/google-cloud-sdk-kpt-linux-arm-20260209155903.tar.gz",
+        "checksum": "c9047f62f9416b9a0d235d95e979c11b6ab2d2c7182d80edd3d113bda6869b14",
+        "contents_checksum": "4991e04e3b3d5293832f5b58ada8007dd515c3f130a6c0ac21fc24cceb737447",
+        "size": 16390379,
+        "source": "components/google-cloud-sdk-kpt-linux-arm-20260508041647.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5072,16 +5072,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260209155903,
-        "version_string": "1.0.0-beta.60"
+        "build_number": 20260508041647,
+        "version_string": "1.0.0-beta.62"
       }
     },
     {
       "data": {
-        "checksum": "40484fd82d7f62a26e5c2b28948537003953c62bac5f2fe6b6db9bba27b6c9fb",
-        "contents_checksum": "0ac329379adfc89bf64c25589315a50d7e428b7ab2f9ff53c2352e02dd1fe418",
-        "size": 17922484,
-        "source": "components/google-cloud-sdk-kpt-linux-x86_64-20260209155903.tar.gz",
+        "checksum": "fff161d09347eb8841fa15db2a4c1edd3c1d70601bb4433f31acdc7c7643fc8b",
+        "contents_checksum": "4b5901211c560f0b9e26243e18915ca5861e05adee206abc6b6e08c0547fe203",
+        "size": 18376870,
+        "source": "components/google-cloud-sdk-kpt-linux-x86_64-20260508041647.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5106,16 +5106,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260209155903,
-        "version_string": "1.0.0-beta.60"
+        "build_number": 20260508041647,
+        "version_string": "1.0.0-beta.62"
       }
     },
     {
       "data": {
-        "checksum": "9a65a1d374b13ac4ea23c9305561de7ea9026f1f5c460a8922ec0f22009f14d7",
-        "contents_checksum": "fdf440f3a6e479e4b85d7e8313cbc1d339cc163ce8dfc166ff20acc568a95db8",
-        "size": 37725,
-        "source": "components/google-cloud-sdk-kubectl-20260220152956.tar.gz",
+        "checksum": "47193b95cd41f76f42c6bc6d96722b3a927545535c7fd888ccbe7b074e726a3e",
+        "contents_checksum": "5ce3c05efe79403e4e740b22e001492a175d712663971f30e565bba4e1e06268",
+        "size": 38680,
+        "source": "components/google-cloud-sdk-kubectl-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5140,16 +5140,16 @@
       "platform": {},
       "platform_required": true,
       "version": {
-        "build_number": 20260220152956,
-        "version_string": "1.34.4"
+        "build_number": 20260424041539,
+        "version_string": "1.35.3"
       }
     },
     {
       "data": {
-        "checksum": "0996caca4b29d90072983e7bcf35fca1fec73b8b8be14b1dc3186f589924de5f",
-        "contents_checksum": "7daec707120074fc1524f2ff4448588d8e9dcede544f45e9ad1cf43f379a741d",
-        "size": 113993238,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20260327141905.tar.gz",
+        "checksum": "3281be981f88b551e355a6f61274524b57f2f0af50620a05fc582301220c09ec",
+        "contents_checksum": "9d11b7c25e2c408e1dec448f63e5344be61a9fa70efa49ea9ad627e5048ce9a1",
+        "size": 129595574,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5175,16 +5175,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "1.34.6"
+        "build_number": 20260515041400,
+        "version_string": "1.35.3"
       }
     },
     {
       "data": {
-        "checksum": "ed8d57d11f10377927fb63fd13b8eb8c61f2a72a04365cb8e42e3bc1eef53a1b",
-        "contents_checksum": "8d6903becce2d886bb0203abb743f728323a7f80694042cdc0e1314a96411e64",
-        "size": 122645470,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20260327141905.tar.gz",
+        "checksum": "cf3a60416fc4ccd42ce589265dc62defc61f3877a8436c39a73d9c73a5a23d2b",
+        "contents_checksum": "02667a97e2985370255bc6d45ceddf0da944df76f8f16dbff1c79cb5de156eae",
+        "size": 141493156,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5210,16 +5210,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "1.34.6"
+        "build_number": 20260515041400,
+        "version_string": "1.35.3"
       }
     },
     {
       "data": {
-        "checksum": "4082ccf5276316f7a8ae6d728a2d60f279f034312342ef50edd12def95af9cae",
-        "contents_checksum": "b1cfcd3d426edcb1c9793d32c9e73f88e5eacf29ca927a04d00bbc3e3e761444",
-        "size": 113215098,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20260327141905.tar.gz",
+        "checksum": "fae58c7eb1c052652ab746a7b58fc501130f8ef06bf0ddcc61dfc3693b50e0b5",
+        "contents_checksum": "db92514c5d0a8cb24e38aab9db96a4e1870d63653fde611f74f94567b7b00b6e",
+        "size": 123354908,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5245,16 +5245,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "1.34.6"
+        "build_number": 20260515041400,
+        "version_string": "1.35.3"
       }
     },
     {
       "data": {
-        "checksum": "a4bf5ba361f502f38f35b0a84729f67b704278588987108d6a3a56b365e1531f",
-        "contents_checksum": "9c897b28dde0958f9c439d409cbbc6c2b6fdafc68b0c75fddfb787777fa028d9",
-        "size": 111548010,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20260327141905.tar.gz",
+        "checksum": "bf018bf69210259714acef77dc201453cbfbb05a109d432e57d3ff93aa69339d",
+        "contents_checksum": "b30774a88ab14d11daac47dc6479d21b52d9eb8492254858c48442711f5a2c08",
+        "size": 129148804,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5280,16 +5280,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "1.34.6"
+        "build_number": 20260515041400,
+        "version_string": "1.35.3"
       }
     },
     {
       "data": {
-        "checksum": "ed99dfdb12228d24a340d1d5bb942d4d23e0b5ea3ed420ddee0772cd4b52fd8a",
-        "contents_checksum": "d17e6cef8149c24d2086c643a3871c3509b38a4f48a43d0af8af5a3e959ed3ce",
-        "size": 120237169,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20260327141905.tar.gz",
+        "checksum": "439ae6a4cf445313882856753422e8207c67bec9cbd2a32f27049bd9b839a7dc",
+        "contents_checksum": "15717c31b87f794d11fae4f959fdc2bbd70980c51f1d6be12d2f51f853cc3ef3",
+        "size": 138800055,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5315,8 +5315,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "1.34.6"
+        "build_number": 20260515041400,
+        "version_string": "1.35.3"
       }
     },
     {
@@ -5525,10 +5525,10 @@
     },
     {
       "data": {
-        "checksum": "6b273a5667ca5d18304b1be75262496036bfe573c8522f7fc8ca7c18c8fb201e",
-        "contents_checksum": "a97a0bda438f6f30f323e35563f7b7749e0976f196bf4da5df03c912d8e0a069",
-        "size": 117143503,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20260327141905.tar.gz",
+        "checksum": "320f2edd5ecb28cc40ef918b6a654e7eeb8dcef09772f946cdcc6261a5ba9163",
+        "contents_checksum": "63ad4c48c27f009bc038bdf5dc5c717a28241d7a8c7a916cbac85c75c6ebf69b",
+        "size": 135749599,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5556,16 +5556,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "1.34.6"
+        "build_number": 20260515041400,
+        "version_string": "1.35.3"
       }
     },
     {
       "data": {
-        "checksum": "222f2541e5a1ac7778d44f3a4a3a66d9f7f044b8659a82d52f436548e75a9b50",
-        "contents_checksum": "d93b37257f21fc8995abe8d563325380837aeac234ef7f28755eda57a1da244f",
-        "size": 123446846,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20260327141905.tar.gz",
+        "checksum": "fcf232d2d0fef2fc206c551430bd37ab6ce25674c78c8ce45a7d37d235e82d95",
+        "contents_checksum": "811c2af8bf2a8f70a06825e27a5881c9c8375946d56b1ddd4c2ca4d10e7d21a9",
+        "size": 142462897,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5593,8 +5593,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260327141905,
-        "version_string": "1.34.6"
+        "build_number": 20260515041400,
+        "version_string": "1.35.3"
       }
     },
     {
@@ -6394,15 +6394,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.23.3-rc.1"
+        "version_string": "1.24.0-rc.4"
       }
     },
     {
       "data": {
-        "checksum": "95e4168b583390c3e93bada555af962063fb5c592c529640cff37370a9e6befd",
-        "contents_checksum": "6c209d0440f531bb498953756bac7ff2f5a362bc9d7bb586f8c4cb6982ccb2d3",
-        "size": 36245301,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20260403133411.tar.gz",
+        "checksum": "89f0c860867a26d0336bedfc50e156423c3621fdf46a9dfbb99af5639041bada",
+        "contents_checksum": "cb84f96a12c98e46678ab8ebed3f2b629c3e6051571bb5909f8a2a73b1e9d327",
+        "size": 36289828,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6427,16 +6427,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260403133411,
-        "version_string": "1.23.3-rc.1"
+        "build_number": 20260515041400,
+        "version_string": "1.24.0-rc.4"
       }
     },
     {
       "data": {
-        "checksum": "6b6fd6f2e89b398445ac7532e3b218fccc035d040a597ccdb810c3ee00eed2a0",
-        "contents_checksum": "d7d172dd63e03ed1f3cbe010c24ac8c31dc0557b71c5b01157207b3c9f34353a",
-        "size": 34190409,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20260403133411.tar.gz",
+        "checksum": "e52eb85942627f7421efa560d803760a8da69302cf23c0d974bac6e3f22267a9",
+        "contents_checksum": "6d1fc8af7363dfaa148b27e33e0e3998e75e5bd5bf353b31ab61f75914c4c33e",
+        "size": 34233993,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20260515041400.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6461,8 +6461,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260403133411,
-        "version_string": "1.23.3-rc.1"
+        "build_number": 20260515041400,
+        "version_string": "1.24.0-rc.4"
       }
     },
     {
@@ -6696,7 +6696,7 @@
         "checksum": "f135e5f6dd331d28f3ebf299208dbe1993838ad4f2d9d87cbde365a6b760c66c",
         "contents_checksum": "c4caf1dd1ca46b5fb9d759606c18619ffaafff9315db4037ade8b3b628f6312b",
         "size": 782,
-        "source": "components/google-cloud-sdk-preview-20260410153504.tar.gz",
+        "source": "components/google-cloud-sdk-preview-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6714,16 +6714,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "2026.04.10"
+        "build_number": 20260522195849,
+        "version_string": "2026.05.22"
       }
     },
     {
       "data": {
-        "checksum": "4729eb7b3728b8beefda189f8c11b103efe3b24d790e5e513aab2b131aba3b3a",
-        "contents_checksum": "b1e1328f3b23e41dc84a9c43b941368d65819ca7ef07ed74836f741b4b56ad7f",
-        "size": 52988278,
-        "source": "components/google-cloud-sdk-pubsub-emulator-20260410153504.tar.gz",
+        "checksum": "eeab005d37988604732716b75ceccab5cc35908cbdcad7552cd5770d8a878be8",
+        "contents_checksum": "97b80b607dfd5113774ee39ca3e42ce08e767606c3239e062225a8e2ef551760",
+        "size": 52988621,
+        "source": "components/google-cloud-sdk-pubsub-emulator-20260508041647.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6741,8 +6741,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "0.8.31"
+        "build_number": 20260508041647,
+        "version_string": "0.8.32"
       }
     },
     {
@@ -7149,15 +7149,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.18.3"
+        "version_string": "2.21.0"
       }
     },
     {
       "data": {
-        "checksum": "143e6b3470baa0e15d2f737aad9eca886ffc1377bbfcb472dba31f4676eeb215",
-        "contents_checksum": "969e066b0a9975b10f202b952eda470d860f9b09cd79aa535400ccd77bbcd3e3",
-        "size": 35541689,
-        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20260410153504.tar.gz",
+        "checksum": "774dc9eb10e5909379581cbacb2143839a56c8d03b6582ee6ff69c393eb9a035",
+        "contents_checksum": "e2b9f9dbd641c3d0f419b03bbc32cb02b6aa626613d47cabbd43ab3094f2bb4c",
+        "size": 36323037,
+        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7183,16 +7183,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "2.18.3"
+        "build_number": 20260522195849,
+        "version_string": "2.21.0"
       }
     },
     {
       "data": {
-        "checksum": "991b665f9c1b3efc673c2b891aff955992b9bbdbf1ff1afa7d97ea92a5cbb6ad",
-        "contents_checksum": "9f1e553d3921fdbcf4fdb8b2516d89faf0bd982e5e458af8bb57e99fa0fa810e",
-        "size": 39041567,
-        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20260410153504.tar.gz",
+        "checksum": "229ed8ba1211e461a70c1db3dd195733c62209bf0b8d9376ab226c3893940738",
+        "contents_checksum": "db788eb9a7796d80b65122b78a117cbcf085e7467165249d1c0a4e11d42ed01b",
+        "size": 40063663,
+        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7218,16 +7218,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "2.18.3"
+        "build_number": 20260522195849,
+        "version_string": "2.21.0"
       }
     },
     {
       "data": {
-        "checksum": "587089ea6423cb661463ff0be6dcd34c7a0148b7aaa20754569c88f15bf2edd8",
-        "contents_checksum": "afa492119fc1ce0cf3fab7fe3e28d04f5dd370e4d8dfdccb0c05e8c70fe2d7a1",
-        "size": 32104271,
-        "source": "components/google-cloud-sdk-skaffold-linux-arm-20260410153504.tar.gz",
+        "checksum": "3f5fbffdfd9b606e950aa358f5184da4b942cb751fb01d6d618f756519a90e81",
+        "contents_checksum": "6cbe98ce9576c99e7fbcc9a2e3dbe82422fe2689d033b19aae57e31b1ff61cbc",
+        "size": 32826891,
+        "source": "components/google-cloud-sdk-skaffold-linux-arm-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7253,16 +7253,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "2.18.3"
+        "build_number": 20260522195849,
+        "version_string": "2.21.0"
       }
     },
     {
       "data": {
-        "checksum": "76c8fca8d4ade485662b80de32c815aa9675f76d40e2f6e67f992fd3807fe0fe",
-        "contents_checksum": "5b7d98630b2ca88ff985c0c0b3b842fcfd714863b52d2c1fc9e4bc39f77ff385",
-        "size": 35680246,
-        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20260410153504.tar.gz",
+        "checksum": "2431a095d3517716fcd16327fd1fd8d21fdc5ad1ea842804f63b056e1d366b31",
+        "contents_checksum": "337cd09c4f04704391be2b5eea9dafcb8f0aec4afc6f6725b3f4b8a5526a2b49",
+        "size": 36617648,
+        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7288,16 +7288,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "2.18.3"
+        "build_number": 20260522195849,
+        "version_string": "2.21.0"
       }
     },
     {
       "data": {
-        "checksum": "3c9a8ebbd2efe9c002bf659a72857f5bf610acb803594a3d8543b745c6b3555f",
-        "contents_checksum": "68a65ea966d2024cddcdfe6b87c96f9550be2ae8f166d2b44ad522201a3bd47d",
-        "size": 33294645,
-        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20260410153504.tar.gz",
+        "checksum": "63d026c7a7e628995ef5ab8a9290a0c2d333edfb8082c83de58b2c525b613d05",
+        "contents_checksum": "cd3fbe30a1756d171124afd8cdf6b990f967e5f2ce591ba6ff61c12945c04c67",
+        "size": 34089352,
+        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7323,8 +7323,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "2.18.3"
+        "build_number": 20260522195849,
+        "version_string": "2.21.0"
       }
     },
     {
@@ -7561,15 +7561,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.26.0"
+        "version_string": "4.0.0"
       }
     },
     {
       "data": {
-        "checksum": "820f323cf7378ae87f5164ffb846f4f2d6a10674c5c209cf27b1afb3dc0ada1e",
-        "contents_checksum": "5c9b0671197a4aecf0eb8b495860910451b86cb58e94d231c7bdd94681d2c636",
-        "size": 50998169,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-arm-20260410153504.tar.gz",
+        "checksum": "4cce948b1f2c208ef6b8d7382669fd1cc0a11c59518f7b29f79221a32497dda5",
+        "contents_checksum": "ec056c97ca96499fe0b38733608be97cbd8fdf80a929b218bd3f86bd53c30420",
+        "size": 49175217,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-arm-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7594,16 +7594,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "3.26.0"
+        "build_number": 20260522195849,
+        "version_string": "4.0.0"
       }
     },
     {
       "data": {
-        "checksum": "6632c78c2be0ce5f3ab6bbdb8cde36063fb275c3597c1b246a910ebb4064681c",
-        "contents_checksum": "43a6b4393dee5599f709b41762126110a023e81a9a66690ffcbdc70a52fb814a",
-        "size": 54769356,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-x86_64-20260410153504.tar.gz",
+        "checksum": "5cc52784b8bd81e015df76aeea5722ab1aa23f5f7006f4921012add6d82aa250",
+        "contents_checksum": "1e56d74f8a06770165d763d1dc1cf06ce9ec79b96bdff58b4f3ec7183999a487",
+        "size": 52705797,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-x86_64-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7628,16 +7628,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "3.26.0"
+        "build_number": 20260522195849,
+        "version_string": "4.0.0"
       }
     },
     {
       "data": {
-        "checksum": "13e17ffae75833c5ae507bfa81faa58e74f992c4b70b6819d93829e0855d56f6",
-        "contents_checksum": "025b76341d66cb7ddc8e0f9b921f77408bee6d868f5b9530e1a4487906bf674d",
-        "size": 31853738,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20260410153504.tar.gz",
+        "checksum": "44d7d28ee51211cccf7b48af10d27ca0b8ff04d9d99273426f0e3fe59feac55e",
+        "contents_checksum": "58e3b6f07924c73df5d5864224fb50d420c4ef56827dce5734b70a06c2bc29d2",
+        "size": 30701269,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7662,16 +7662,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "3.26.0"
+        "build_number": 20260522195849,
+        "version_string": "4.0.0"
       }
     },
     {
       "data": {
-        "checksum": "de59184f81ff3d3b858987fd4b235333e827a351ce895d8ae431a2cda635824b",
-        "contents_checksum": "04458bbf05e6c6c76d32b2aad99352f059c4d095ccaf91215f691afb9447a39a",
-        "size": 49547464,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20260410153504.tar.gz",
+        "checksum": "ed781ca871ee8a0a9b54df41da1cc03d047590e6a74c8717cc4a365b336a0c4b",
+        "contents_checksum": "48dc3e96a825a9e5a50ce367a13f51cc77f483255831473cd515c4b815db189a",
+        "size": 47709901,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7696,8 +7696,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "3.26.0"
+        "build_number": 20260522195849,
+        "version_string": "4.0.0"
       }
     },
     {
@@ -7729,7 +7729,7 @@
         "checksum": "616b251f0ef9daf38ac151c622403fd0563ac378cedaa20cf3132a75be05249a",
         "contents_checksum": "a7771f6c72699f4212a02b3d53b23b20c9d223f13791e5b0988792d56fcd85d4",
         "size": 3782047,
-        "source": "components/google-cloud-sdk-ssh-tools-windows-20240614142823.tar.gz",
+        "source": "components/google-cloud-sdk-ssh-tools-windows-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7751,7 +7751,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240614142823,
+        "build_number": 20260522195849,
         "version_string": ""
       }
     },
@@ -7961,10 +7961,10 @@
     },
     {
       "data": {
-        "checksum": "f7a3cf8ba42abb716e22b484e9988cc13070792cc01eb3eda1fe2da94fab3fbc",
-        "contents_checksum": "64f58fbac9c41c4ff84af4a80e72b7109e522556dcbc914565fe7587eceb6d86",
-        "size": 63495337,
-        "source": "components/google-cloud-sdk-tests-20260410153504.tar.gz",
+        "checksum": "57d3959ff5bd088846d14a555aaf51e7783d3ecfd946ef4739544d28950f2710",
+        "contents_checksum": "3a35163b848317e0f06773d921d16b3c5f9ef1c66ffadaedf0138065ee8c6027",
+        "size": 63058184,
+        "source": "components/google-cloud-sdk-tests-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7982,8 +7982,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260410153504,
-        "version_string": "2026.04.10"
+        "build_number": 20260522195849,
+        "version_string": "2026.05.22"
       }
     }
   ],
@@ -8002,11 +8002,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20260410153504,
+  "revision": 20260522195849,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "565.0.0"
+  "version": "570.0.0"
 }
diff --git a/pkgs/by-name/go/google-cloud-sdk/data.nix b/pkgs/by-name/go/google-cloud-sdk/data.nix
index 4d9c1bff9dd6..5f38c0ca139b 100644
--- a/pkgs/by-name/go/google-cloud-sdk/data.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/data.nix
@@ -1,27 +1,27 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "565.0.0";
+  version = "570.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-565.0.0-linux-x86_64.tar.gz";
-      sha256 = "0pra5cr46bf5k729m30xbs3s1vw8vkix7p33j9h8gvmqhr66fwh9";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-570.0.0-linux-x86_64.tar.gz";
+      sha256 = "1qx246cy1mcngky4gcg65lzzw64anab9hqpmp6v7dqfqfld64p5k";
     };
     x86_64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-565.0.0-darwin-x86_64.tar.gz";
-      sha256 = "1hyrr6kkbaqz6nhn029l1rwyn416jcvvyd41187vgpyr5b2ldd0h";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-570.0.0-darwin-x86_64.tar.gz";
+      sha256 = "1gk6rrj8p30zraw3n2ajy50vnd5v724s5bnhnilnml03is7ssamd";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-565.0.0-linux-arm.tar.gz";
-      sha256 = "0jx0h0skicy16g2572rblj59a4f5q3fxbaxhfs03ldqr15fjg647";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-570.0.0-linux-arm.tar.gz";
+      sha256 = "085ykvz0y6madak8aak4bh0qyafqyiflmck0nkcb4xv6kmw6s3fa";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-565.0.0-darwin-arm.tar.gz";
-      sha256 = "1b7h0gzp58fkkln5v0dnki2j73akankhjm67205qah9hskaq06cd";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-570.0.0-darwin-arm.tar.gz";
+      sha256 = "0vn6bz4lm6h9lsdnqywaj03p3b2175zsnmjf5mdgwdv7rd4iiwzs";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-565.0.0-linux-x86.tar.gz";
-      sha256 = "19nba1qp87yf1wr94rabvkgf584i8pkvsp01qqd5la6hhmcpg0zn";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-570.0.0-linux-x86.tar.gz";
+      sha256 = "07cmank5cx9bikc56jbnrrc9xx3qhzki8lcfbi6kxlqy8hwc9xba";
     };
   };
 }
