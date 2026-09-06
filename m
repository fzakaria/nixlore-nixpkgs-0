From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 581.0.0 -> 583.0.0
Date: Sun, 06 Sep 2026 18:48:35 +0000
Message-ID: <560638.patch.681d21383792@nixpkgs.nixlore.dev>
In-Reply-To: <560638@nixpkgs.nixlore.dev>
References: <560638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560638/commits/681d21383792c15927bf68b1ff73663587b9cebd
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-cloud-sdk/components.json       | 1025 ++++++-----------
 pkgs/by-name/go/google-cloud-sdk/data.nix     |   18 +-
 2 files changed, 384 insertions(+), 659 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.json b/pkgs/by-name/go/google-cloud-sdk/components.json
index 9ed0cffc42e6..e570c9e98592 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.json
+++ b/pkgs/by-name/go/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "73eeb0b0222c8c72ce1cbba3c2ca787d7d89eabc5226463fd59a404f76280138",
         "contents_checksum": "a0096c5a5f0a315397d46a44d19b63f26bca1607a833260032e1efa03d44c9a7",
         "size": 761,
-        "source": "components/google-cloud-sdk-alpha-20260814074256.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "2026.08.14"
+        "build_number": 20260831161632,
+        "version_string": "2026.08.31"
       }
     },
     {
@@ -266,15 +266,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.2.60"
+        "version_string": "0.2.61"
       }
     },
     {
       "data": {
-        "checksum": "4cb8769ee931297704a26d339c54c1fda5537e926795707eac9ff063d44dfacf",
-        "contents_checksum": "110a7a982fb7ec193f89b03ab65b915de27f054154d6c419fac7b4ae4c15d6bc",
-        "size": 69358163,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20260515041400.tar.gz",
+        "checksum": "3236bead35946095928ce8b2eb382aaa0df1e8b52360b6ed8cbf15afb11b926b",
+        "contents_checksum": "1369d75299c28ca61d73b19ffeff84ca9f7da6ea0bf052aef63643601d6e18fe",
+        "size": 83838201,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -299,16 +299,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260515041400,
-        "version_string": "0.2.60"
+        "build_number": 20260821073916,
+        "version_string": "0.2.61"
       }
     },
     {
       "data": {
-        "checksum": "3c54ed23e09a9c728d01a623b2b90f21333e228b742baa55c569529314ca7036",
-        "contents_checksum": "e59ead23a5f4a0f0783e2dd75d420ae428b809213801cc309fd3be859346f05a",
-        "size": 74023167,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20260515041400.tar.gz",
+        "checksum": "3fdcbb80c247d7f060f6acbe8ce122e7924776d3fabc4a0dc3063ffc3edc89f2",
+        "contents_checksum": "7666002b38a591c820dec170029dbc46646f6a8d58bef94d0a126242ee6df200",
+        "size": 88893495,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -333,16 +333,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260515041400,
-        "version_string": "0.2.60"
+        "build_number": 20260821073916,
+        "version_string": "0.2.61"
       }
     },
     {
       "data": {
-        "checksum": "5bed345d9b39360190a14ff0b7068bfef82c5039948366b47e1da8415d3c472b",
-        "contents_checksum": "e59ead23a5f4a0f0783e2dd75d420ae428b809213801cc309fd3be859346f05a",
-        "size": 74023170,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20260515041400.tar.gz",
+        "checksum": "c224abfdb397bf87af4e80074ef35894e275b815b8bfa98bf667480677051d77",
+        "contents_checksum": "7666002b38a591c820dec170029dbc46646f6a8d58bef94d0a126242ee6df200",
+        "size": 88893498,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -367,16 +367,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260515041400,
-        "version_string": "0.2.60"
+        "build_number": 20260821073916,
+        "version_string": "0.2.61"
       }
     },
     {
       "data": {
-        "checksum": "89cd968f9b42cb49c4957acc5d555b1221a133f400b051229ec0a0e31ff698fa",
-        "contents_checksum": "d3c2165a535740cab9a63cf8c968bfe2112808de6197de385fa13f16fa7a5aa1",
-        "size": 62310892,
-        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20260515041400.tar.gz",
+        "checksum": "434bc14a9f1b50eeb6211961287a96695458e8d296c86a2cc5bb8be78b5ad204",
+        "contents_checksum": "683d016c7e33effdb67fd481bac31220b40200e04787ccd7c24bf358027231eb",
+        "size": 75240837,
+        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -401,16 +401,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260515041400,
-        "version_string": "0.2.60"
+        "build_number": 20260821073916,
+        "version_string": "0.2.61"
       }
     },
     {
       "data": {
-        "checksum": "13b3ec43b2c88d3aab608afda19cb9f3c66e720b42f267ac982b926a80990647",
-        "contents_checksum": "38cace8d139e4bf414da54a51d43cfa72d3ae31a867f5be86271fb24786b6e39",
-        "size": 63442983,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20260515041400.tar.gz",
+        "checksum": "7506109dcc7033df68c2c41d70d252cf5e917b3d03d4a857c9a77efd786b0ae4",
+        "contents_checksum": "3fd8465ae13a4d99c0b149c451902b3c153ba0aa157e9769bee095b7a6a9c030",
+        "size": 76295903,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -435,16 +435,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260515041400,
-        "version_string": "0.2.60"
+        "build_number": 20260821073916,
+        "version_string": "0.2.61"
       }
     },
     {
       "data": {
-        "checksum": "884391e4612374de3bc57b2625e9c55958f201570d983e5996544106458dcc93",
-        "contents_checksum": "dd0041716719173c1b721044f281065111e84d882ea47554cd744d2eceb434d5",
-        "size": 68230340,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20260515041400.tar.gz",
+        "checksum": "08f24d0e94d989e606cd85f815055afbf343c5e6bd3048e30787d9f5d543e403",
+        "contents_checksum": "dbaa805d0aa64088fc434686f64d20b1661eab3de9d15dad19d9ae731eaeb5a8",
+        "size": 82002406,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -469,16 +469,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260515041400,
-        "version_string": "0.2.60"
+        "build_number": 20260821073916,
+        "version_string": "0.2.61"
       }
     },
     {
       "data": {
-        "checksum": "112568aa8f217244d9ee6d7005808a980dfbec829f402f98e666e562b29f1767",
-        "contents_checksum": "192606608c4e25892446d1c3c9107616d7791a719660502e58404cfd8bb9b3e8",
-        "size": 65436990,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20260515041400.tar.gz",
+        "checksum": "6cbf30b746cc3795588f3e8773408b07cb05f9ee55e28ae14dd5dd9ef59ee8f6",
+        "contents_checksum": "e0c51b296ca2b9cf192986193a4c8362c0e2f905b37b203bab6b151e8c0b8765",
+        "size": 78607872,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -503,16 +503,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260515041400,
-        "version_string": "0.2.60"
+        "build_number": 20260821073916,
+        "version_string": "0.2.61"
       }
     },
     {
       "data": {
-        "checksum": "ddaecebdafdd96b5a3bfe85c3d3546673e432572aeb8855e61250df87db8fd42",
-        "contents_checksum": "7994a6c0da7e92a8abddc3fc38a5ce7e42e56829e38f923ad1ccb024dd394ac7",
-        "size": 68812425,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20260515041400.tar.gz",
+        "checksum": "48aae3808a90d666ca2a6ea6a1f3d8a8da17aacadeefc87fb9071a044e42e176",
+        "contents_checksum": "9b7c89a688f2661f09c6a557c868069a5ff8a7b377377781b822e9468b83668a",
+        "size": 82708336,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -537,8 +537,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260515041400,
-        "version_string": "0.2.60"
+        "build_number": 20260821073916,
+        "version_string": "0.2.61"
       }
     },
     {
@@ -1050,10 +1050,10 @@
     },
     {
       "data": {
-        "checksum": "b18a83dad33f0421362dabb8898abc65be393788f3dfbf81e5adad96ea8bebad",
-        "contents_checksum": "53ad437db7b915205affbb3dd4e90aba131aeefad24505ec455cc9a7e948d255",
-        "size": 141712309,
-        "source": "components/google-cloud-sdk-app-engine-java-20260612131820.tar.gz",
+        "checksum": "bf963fe2523245e8c9945baab9e133f9ee92d3ba1f9281ee3f752984f7e34b95",
+        "contents_checksum": "a158eb5ffb201f19c01298af805f789dcc8a10ca560f4d79babdb7c77aba2f09",
+        "size": 156913759,
+        "source": "components/google-cloud-sdk-app-engine-java-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1072,8 +1072,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260612131820,
-        "version_string": "5.0.4"
+        "build_number": 20260821073916,
+        "version_string": "5.1.0"
       }
     },
     {
@@ -1138,7 +1138,7 @@
         "checksum": "0034138f7ee8d13690dae0a1443a09ecbdae1e45497360c14dabd2c57a79c8a2",
         "contents_checksum": "eee82cd34806ce26487960b9cf1705786ccf975d34390b179f7b89307dc51044",
         "size": 758,
-        "source": "components/google-cloud-sdk-beta-20260814074256.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1156,8 +1156,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "2026.08.14"
+        "build_number": 20260831161632,
+        "version_string": "2026.08.31"
       }
     },
     {
@@ -1201,10 +1201,10 @@
     },
     {
       "data": {
-        "checksum": "588393774d2bf5af8c58d9a4e97c91541492e2b43e30dcbc149270bb1d2a0424",
-        "contents_checksum": "0fcd29df9864953ffb48cd711e6bb586737839e3afaacaf76735bf313d9366c6",
-        "size": 8515940,
-        "source": "components/google-cloud-sdk-bigtable-darwin-arm-20250530172306.tar.gz",
+        "checksum": "dbf7f469fcc231c5cb3b261c1b08c0c334c5a3f6d2685f62504dbec14ebe2d00",
+        "contents_checksum": "4dcffbe59a36b81519324b65179dbfad35ed6d043777eaad973378f307ebc715",
+        "size": 8717387,
+        "source": "components/google-cloud-sdk-bigtable-darwin-arm-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1230,7 +1230,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
+        "build_number": 20260831161632,
         "version_string": ""
       }
     },
@@ -1271,10 +1271,10 @@
     },
     {
       "data": {
-        "checksum": "d4242d17f02d807e1323f3a99f3f536e30717f7bfda31b174bec91747da09a1f",
-        "contents_checksum": "f2a96ff2ed0724ca5da2084e064153016480b4dfbfe941845f70f23390ac7ec6",
-        "size": 8910949,
-        "source": "components/google-cloud-sdk-bigtable-darwin-x86_64-20250530172306.tar.gz",
+        "checksum": "c5f299cdc167bbb175d47eb7ca9eb1aed3506b98f069d92fd9c17978a58d883b",
+        "contents_checksum": "1282ee86b3e7531ebf159793f5e5e5ae97a93b607bec2418a1ee6af7ca56265c",
+        "size": 9214422,
+        "source": "components/google-cloud-sdk-bigtable-darwin-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1300,16 +1300,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
+        "build_number": 20260831161632,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "e5cfdaf5056babc0ffc8b87e119b5fe02482797104c9a5f21002204d059a3520",
-        "contents_checksum": "eca1b0bc78db7e0140143a76851cc22736dfcd2b04d05e1c0d5620e65dbc376c",
-        "size": 8369110,
-        "source": "components/google-cloud-sdk-bigtable-linux-arm-20250530172306.tar.gz",
+        "checksum": "24630eb3a607729e0224ed7379dbc4a0fac17512a503896611312e07372163ac",
+        "contents_checksum": "4826701d1f2a63f8181ec0bb1af0a4129ba522f4c40ff3cd3455c7d824666c5d",
+        "size": 8204370,
+        "source": "components/google-cloud-sdk-bigtable-linux-arm-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1335,16 +1335,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
+        "build_number": 20260831161632,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "add9a67aea7e3569da4a1f0c7bffaa698c19c2051d33b6273d4d4f4b261dd198",
-        "contents_checksum": "adbdd756d976401e5b364bc29569bcd57de716d405a2d1b54b33c402a77e9628",
-        "size": 8660514,
-        "source": "components/google-cloud-sdk-bigtable-linux-x86-20250530172306.tar.gz",
+        "checksum": "be96872c7c24ee8cc638f754404aa0e8ea1545a1a39f2ab5cbba21df4a3a5832",
+        "contents_checksum": "03e0659c06213c0fbe2d2588e59e88a341638a0a3c6ba98a76ae2e12a19f2f66",
+        "size": 8782606,
+        "source": "components/google-cloud-sdk-bigtable-linux-x86-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1370,16 +1370,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
+        "build_number": 20260831161632,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "fe2fb9c8ac715f0a7844c263007acefb303b76b3dbf38abdec71be3e684a698f",
-        "contents_checksum": "afc8581b818f2b6563ce309d48fb2c3fd35350a027eb77e85e6ef053f56d5dc1",
-        "size": 8929141,
-        "source": "components/google-cloud-sdk-bigtable-linux-x86_64-20250530172306.tar.gz",
+        "checksum": "c323a75c852e661084baeae476f13b1684f13f2948578329d90aa5291266acf3",
+        "contents_checksum": "e6081c910796d7bf792561013f9789fc38dc666b9472ffc28a747d9b76333b55",
+        "size": 8879377,
+        "source": "components/google-cloud-sdk-bigtable-linux-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1405,16 +1405,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
+        "build_number": 20260831161632,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "b990c787c32357b9e364a1f38dc7d6eea581552da77967e711f03d71bd570b6b",
-        "contents_checksum": "5530accc756c663d98e8f58db088bd09df4cb134708cd035aa357834a13c83cb",
-        "size": 8888964,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86-20250530172306.tar.gz",
+        "checksum": "3b1b1f3cd83b37717dc137afddf272bac47598dc6ecbfa2bfe8fdd317c42817c",
+        "contents_checksum": "38b448e8877d12d4a0daad00cf735f643259d6c7a514625bd4f340db2c801240",
+        "size": 9006022,
+        "source": "components/google-cloud-sdk-bigtable-windows-x86-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1440,16 +1440,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
+        "build_number": 20260831161632,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "26f462653ef979c24934a3a8c69982ab65b075051ccc9981a318870c5128d375",
-        "contents_checksum": "0d86cea84c2fce4e181697ccd388f6fbbb29e9b8c2037b39658e5a399914665c",
-        "size": 9119392,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20250530172306.tar.gz",
+        "checksum": "3c943556dc457422b56bc150b0e5c23a933d227982694fbeb1dded51ae51e52d",
+        "contents_checksum": "8d365e454a26a0db62ec720c0e2d982506f8efbfa9888ba25c8edee41e083888",
+        "size": 9046464,
+        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1475,16 +1475,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
+        "build_number": 20260831161632,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "954a92fb0c34dfc607295a230ef126e84ebae0e0827a5ba2424d2622ce3535d6",
-        "contents_checksum": "16f1ebfc39679cfb5e3e3a7f24de0bf9da8f9ba21e86fb90de9244bdd905821b",
-        "size": 2286040,
-        "source": "components/google-cloud-sdk-bq-20260814074256.tar.gz",
+        "checksum": "5bbb4a3adc8d71a6a22fbcfba526a023cd3b52965fb2eb9d01be4338f5cdc773",
+        "contents_checksum": "15f8eab839d2241d8cd7bae1ec442e7ef7136dc5c728605490f157899134be9b",
+        "size": 2289917,
+        "source": "components/google-cloud-sdk-bq-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1504,8 +1504,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "2.1.37"
+        "build_number": 20260831161632,
+        "version_string": "2.1.38"
       }
     },
     {
@@ -2373,15 +2373,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.22.0"
+        "version_string": "2.25.3"
       }
     },
     {
       "data": {
-        "checksum": "2b2ba3a3c96671bc4ae04ecb85255e7ee3fb5903029c0062bf9fa8ecd0f4f4f3",
-        "contents_checksum": "f9fb6da80ff176c8df14b6fc5acece7432c25cdfd7e39a77653c040e7361dc2e",
-        "size": 15566548,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20260529041429.tar.gz",
+        "checksum": "5b7372c2ca981c55c83b948b35ac2872d31cc042f78516e8c922289d7b7535e9",
+        "contents_checksum": "f61e42009455af497ec31136fe5ca78f63feb6836614165d7e7e8b8f5c9e4ecd",
+        "size": 16375212,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2406,16 +2406,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260529041429,
-        "version_string": "2.22.0"
+        "build_number": 20260831161632,
+        "version_string": "2.25.3"
       }
     },
     {
       "data": {
-        "checksum": "38a52d5eed8805956d385680e96216af52df2d7d7f47ccb9ef8ceecea593164a",
-        "contents_checksum": "bedeaf5dbb531b8ab22bb629fda66f662855273c3fcf59b171c3c9a00731697b",
-        "size": 16511443,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20260529041429.tar.gz",
+        "checksum": "75992afd2dfb821b0c83d4c23a70859f4c6da9dce3e9b73f45d2bc0107bc300f",
+        "contents_checksum": "cf99e99a2d9d29e481b83c9de960d1dbc2216f1c55657e4c8a9d8bc6a0a988c1",
+        "size": 17342758,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2440,16 +2440,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260529041429,
-        "version_string": "2.22.0"
+        "build_number": 20260831161632,
+        "version_string": "2.25.3"
       }
     },
     {
       "data": {
-        "checksum": "32b567ca9e34d9c1c51677083934825aed501b8680e2e14a3b7c418eaa31cc87",
-        "contents_checksum": "ee8ce818bba9c2cad57a6e03af86cf9601c3066dcf85053707abf163253e8edf",
-        "size": 14633536,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20260529041429.tar.gz",
+        "checksum": "bac8402871a0410640d3e0240b48660dd19d9bb17b8e6a4b2f51c162890b20eb",
+        "contents_checksum": "ea93198f892f987cb6064d1c6eb056113a595b1e709caafd5a832729bd7cf664",
+        "size": 15385243,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2474,16 +2474,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260529041429,
-        "version_string": "2.22.0"
+        "build_number": 20260831161632,
+        "version_string": "2.25.3"
       }
     },
     {
       "data": {
-        "checksum": "edaf0c1ce07975d7599f6df54255e337b128cbf8b399a3f49cfaa0647d81a75c",
-        "contents_checksum": "4acdb09e181503a7d065bef5d1b9447e87fada3dee01024bfd828ac544eae787",
-        "size": 15341595,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20260529041429.tar.gz",
+        "checksum": "195ffb91fea718052fc2ccc220af9677077c894ac48b62484ecc5c37c7799d51",
+        "contents_checksum": "02bf2054cb997134cde4247330f657db5ed70d6392e1ca65b7fd7389c1cd8622",
+        "size": 16136676,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2508,16 +2508,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260529041429,
-        "version_string": "2.22.0"
+        "build_number": 20260831161632,
+        "version_string": "2.25.3"
       }
     },
     {
       "data": {
-        "checksum": "217a23e785bc030a98a9c17825a9730bbaf5b1b0ff44567fdb2da38175a9875f",
-        "contents_checksum": "fad28f54581c9978489ca51b376c95b49b781dc1c7331cf20714092cb6d2292d",
-        "size": 15931168,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20260529041429.tar.gz",
+        "checksum": "810be0c7b055416f8602bd2a074685b796a08b5e781991b44346ca0644473edd",
+        "contents_checksum": "b6f23c247f93c7f740f1c9ccc50af7a1d8e6867b528b39bc79dd6b33ef9468e2",
+        "size": 16725689,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2542,16 +2542,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260529041429,
-        "version_string": "2.22.0"
+        "build_number": 20260831161632,
+        "version_string": "2.25.3"
       }
     },
     {
       "data": {
-        "checksum": "a659cbc625e37369a116fa9c0c47a97033be916004eaca8fcddb5b7b6eab7a16",
-        "contents_checksum": "24586e721c1b84d0853e8f3aed6d1f0506917cf19aafa7f6509161f9f39c7084",
-        "size": 15397782,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20260529041429.tar.gz",
+        "checksum": "87b5e24e8b71708937c74953a32dd54f8b5a13d01716cf19fb6997616a41f5df",
+        "contents_checksum": "7d0f7c3a907612ca64b3319a272aadd9dd1f78c468952ddfbcf8870c79b6625b",
+        "size": 16190103,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2576,16 +2576,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260529041429,
-        "version_string": "2.22.0"
+        "build_number": 20260831161632,
+        "version_string": "2.25.3"
       }
     },
     {
       "data": {
-        "checksum": "12f5926290d57400ff62c6eb72d5b96307f62aea1a46cdc34e1db988c5e9fcf5",
-        "contents_checksum": "7160a174630992e3b4e8bda0ac1dd54da8724f3e7abe532e4c48bf2395ae6af8",
-        "size": 15795508,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20260529041429.tar.gz",
+        "checksum": "bac3d771f65d79ea68df50971c725972ebef774769c8e790847b4bfcf9967e37",
+        "contents_checksum": "76c1a78e68fd905b8c9a1b39be676dbba9fcff76c0a5f2b412b13ee9dfb55f61",
+        "size": 16589914,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2610,283 +2610,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260529041429,
-        "version_string": "2.22.0"
-      }
-    },
-    {
-      "dependencies": [
-        "cloud_sql_proxy-darwin-arm",
-        "cloud_sql_proxy-darwin-x86_64",
-        "cloud_sql_proxy-linux-arm",
-        "cloud_sql_proxy-linux-x86",
-        "cloud_sql_proxy-linux-x86_64",
-        "cloud_sql_proxy-windows-x86",
-        "cloud_sql_proxy-windows-x86_64"
-      ],
-      "details": {
-        "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
-        "display_name": "Cloud SQL Proxy"
-      },
-      "gdu_only": true,
-      "id": "cloud_sql_proxy",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "arm",
-          "x86",
-          "x86_64"
-        ],
-        "operating_systems": [
-          "LINUX",
-          "MACOSX",
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 0,
-        "version_string": "1.27.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "53f6eba831fdd16a75b290315be4753e826f6b3b2abb8458c95e5af85470279d",
-        "contents_checksum": "2be63d10873f39e791dfae2507a6010de222a142df63354e46ad03370260a040",
-        "size": 7700917,
-        "source": "components/google-cloud-sdk-cloud_sql_proxy-darwin-arm-20211210155428.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud_sql_proxy"
-      ],
-      "details": {
-        "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
-        "display_name": "Cloud SQL Proxy (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "cloud_sql_proxy-darwin-arm",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "arm"
-        ],
-        "operating_systems": [
-          "MACOSX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.27.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "36c550fc7cd33f22688e5859a3e4c93e7aaf503c5171b0b37f90d155baca4174",
-        "contents_checksum": "e1f2fabffeb3a93961c32a19fbe728599f9ef5f602bc9302dddf3491dbfc9f67",
-        "size": 7986647,
-        "source": "components/google-cloud-sdk-cloud_sql_proxy-darwin-x86_64-20211210155428.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud_sql_proxy"
-      ],
-      "details": {
-        "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
-        "display_name": "Cloud SQL Proxy (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "cloud_sql_proxy-darwin-x86_64",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86_64"
-        ],
-        "operating_systems": [
-          "MACOSX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.27.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "36daf7fcd3097dd871c4d7cae925a6f4dee94b9bf342ce6bc5fdc28bc39308e3",
-        "contents_checksum": "c50c0af3d040a47218548822bac4e2f8ddbfb734037ea5769614d2953d6ca232",
-        "size": 7503669,
-        "source": "components/google-cloud-sdk-cloud_sql_proxy-linux-arm-20211210155428.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud_sql_proxy"
-      ],
-      "details": {
-        "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
-        "display_name": "Cloud SQL Proxy (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "cloud_sql_proxy-linux-arm",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "arm"
-        ],
-        "operating_systems": [
-          "LINUX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.27.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "0dee101a9fa6edcc449a85e7ea19ba3047f3c16c5108321df5ab7c47eb97b575",
-        "contents_checksum": "caed77ba8b8c3a2f999ef9e68dce4cf85e793460013f0e32857f3950b4b066b9",
-        "size": 7691309,
-        "source": "components/google-cloud-sdk-cloud_sql_proxy-linux-x86-20211210155428.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud_sql_proxy"
-      ],
-      "details": {
-        "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
-        "display_name": "Cloud SQL Proxy (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "cloud_sql_proxy-linux-x86",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86"
-        ],
-        "operating_systems": [
-          "LINUX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.27.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "a43e22a2b8494ceb3b637b1abde7c3a6192eaaa602ea4b577aa129a0b36e7a2e",
-        "contents_checksum": "ed70eb92475f99513c52a40a5137c30fccf0e96e254905d1af4ff8b9ff919aa0",
-        "size": 8154678,
-        "source": "components/google-cloud-sdk-cloud_sql_proxy-linux-x86_64-20211210155428.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud_sql_proxy"
-      ],
-      "details": {
-        "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
-        "display_name": "Cloud SQL Proxy (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "cloud_sql_proxy-linux-x86_64",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86_64"
-        ],
-        "operating_systems": [
-          "LINUX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.27.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "22746a14a7687df9a4f681c2b8df1215e89446bb16dcd390c0cb6c30a2698ae4",
-        "contents_checksum": "83569a21f534b605f9dc3a41a07a230ea3b161ff8aec1beee91a528a9235e292",
-        "size": 7381389,
-        "source": "components/google-cloud-sdk-cloud_sql_proxy-windows-x86-20211210155428.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud_sql_proxy"
-      ],
-      "details": {
-        "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
-        "display_name": "Cloud SQL Proxy (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "cloud_sql_proxy-windows-x86",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86"
-        ],
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.27.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "cb47a4c839401c2755e16ee09986ae4c6bdff71e1dd8162fd70f181b7c1e3e82",
-        "contents_checksum": "1e2a0a4304009f4c066956e3fae8065ee0d3eaf5aabb7fac19726f9b8c6bf6ac",
-        "size": 7718129,
-        "source": "components/google-cloud-sdk-cloud_sql_proxy-windows-x86_64-20211210155428.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud_sql_proxy"
-      ],
-      "details": {
-        "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
-        "display_name": "Cloud SQL Proxy (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "cloud_sql_proxy-windows-x86_64",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86_64"
-        ],
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.27.0"
+        "build_number": 20260831161632,
+        "version_string": "2.25.3"
       }
     },
     {
@@ -3095,10 +2820,10 @@
     },
     {
       "data": {
-        "checksum": "645f514aede6e7c6d43d758c2464fc78b1d66d98d3dbbe63fa0e64d9370403a9",
-        "contents_checksum": "2b465549bd6ecb6dad4941fefd5e090d967b858daed22342955da03a7c9d9857",
-        "size": 28132031,
-        "source": "components/google-cloud-sdk-core-20260814074256.tar.gz",
+        "checksum": "cecc5d244c10e3bc8ef7449937569c40339b90686b902fd48b4afc6f47ebfeb3",
+        "contents_checksum": "59d359b40a48baa6cca2a73bf8b559fedc0bea5f1225176e240116e49012a6aa",
+        "size": 28301390,
+        "source": "components/google-cloud-sdk-core-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3119,8 +2844,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "2026.08.14"
+        "build_number": 20260831161632,
+        "version_string": "2026.08.31"
       }
     },
     {
@@ -3709,10 +3434,10 @@
     },
     {
       "data": {
-        "checksum": "9172a21983818c1d4e483900a24fd4414a6504689003ca925b882f03d3569589",
-        "contents_checksum": "99ab792999350f67f4a3ac99b3bde9ab7f72d8b277a84714f680e1aff1157c13",
-        "size": 1559930,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20260717053915.tar.gz",
+        "checksum": "fb8009bf21d4d6899976b2dd00b2044dff4e12189b0db8b322069bb06532e443",
+        "contents_checksum": "652df4604de3e03a9ccde3b6c898e4d9dfdd872e9db188a1320d444c45a8706a",
+        "size": 1560315,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3737,16 +3462,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
+        "build_number": 20260821073916,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "87f8e53d6048ca299dd4b522d5fddbf42dfa7799133179ae735dc9c211a08580",
-        "contents_checksum": "5628eb5f9d23beea07339b166e89f33c0eeb8732ae35d857784fe5ae6c78b6be",
-        "size": 1652031,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20260717053915.tar.gz",
+        "checksum": "87995681c3848455dd98c4fc3356874e5e57dbe7ee7cbcdbbb6abc44c7361334",
+        "contents_checksum": "f9d07dde64edac972070a8284aa3fcec601b03949b416dd8d9d1299b29fea94c",
+        "size": 1652388,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3771,16 +3496,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
+        "build_number": 20260821073916,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "6bd9e55305ffaf26f11a6517c8b3cfaa03ff933cc0a2eaf1aface21334977675",
-        "contents_checksum": "67cb8c1020069377dcdfc4c855b146d1ad1c5f27359634299191f7d9ac7116e4",
-        "size": 1489087,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20260717053915.tar.gz",
+        "checksum": "bdd1353cb1f1571321b331586b5ad6abae21be0cd1955b6b70a62f2d090eaded",
+        "contents_checksum": "1bc4f85d086fb1b59a91bdfe233a2f3eba0bb56c26b26a01c57b225881d0f988",
+        "size": 1489387,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3805,16 +3530,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
+        "build_number": 20260821073916,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "c9882793d31e23a7255a1c437eb8fbbcaf75375000287cb33a386f087022dc4b",
-        "contents_checksum": "d2e6e3945a3128ef3655f082bd21431b6da942f989e1c04fe88ecdcd50582407",
-        "size": 1533668,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20260717053915.tar.gz",
+        "checksum": "b7a9e5c1a70c8b6ee84d657ec163f41138488f42aaf7c3cd846caf7ebc62e924",
+        "contents_checksum": "70df5c9abc6fa4acc812dbdf4d316d63ec0a8ee7cb7f979527cceaab8cc4320f",
+        "size": 1533945,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3839,16 +3564,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
+        "build_number": 20260821073916,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "403ed74b30d85a4334d7548fd9405cb71b4091284a8ac7e90161fe171de87198",
-        "contents_checksum": "e0fe375044c1b1da193324818aa19fa8ac6fdf174924e3add5e71b7bf1957578",
-        "size": 1610486,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20260717053915.tar.gz",
+        "checksum": "bbc5a0a1f93eec8996f166c7b014f63cf192ea17bd0fc55aa325e52d543a6a81",
+        "contents_checksum": "6c5c0f220944d4fea32eda27e9a836b7d6074b13ae40607cf380500744a3189d",
+        "size": 1610557,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3873,16 +3598,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
+        "build_number": 20260821073916,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "4b846e1a0782936d98d72c80daff76a2131bc720f93ef64fee70046008c9c785",
-        "contents_checksum": "55acf59d607f763aba02ed74ce188aa9f488e9421324c0de7886d003984600b7",
-        "size": 1551880,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20260717053915.tar.gz",
+        "checksum": "397d5aa18f494a72e0be971688fa9447a1741a85789272fbc1bd6540838ad7c3",
+        "contents_checksum": "f146d50af703994e90a45f3f54f1d1e8d2a6b853599025e86772dbdf7676a57e",
+        "size": 1552025,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3907,16 +3632,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
+        "build_number": 20260821073916,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "4a73982dc8bfe0ec666d9dd9530b2d51211dcdb489d892a6a524c68f053256d0",
-        "contents_checksum": "6e0a933c8f453a9460f9affdc168482f34aad4a5bb6fa8a19052287f90bc36c5",
-        "size": 1618915,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20260717053915.tar.gz",
+        "checksum": "e0d4b76006b3447e2a8df74ed3ecb927a190e36fd11b0bb3d8e302fbf1ebd6b8",
+        "contents_checksum": "3aebe4429ce131033fd2f626101e377e01e8aee6e8ce4a2f68a522866d53ad95",
+        "size": 1618955,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3941,7 +3666,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
+        "build_number": 20260821073916,
         "version_string": "1.0.0"
       }
     },
@@ -4017,10 +3742,10 @@
     },
     {
       "data": {
-        "checksum": "f4059b0410d8a985bfa6313f11bdf9a316e97e79e854557e4373fd2b90849279",
-        "contents_checksum": "f2dd1a6ea19cedca593c7ad0e1919da39b99b2a5e7e66bbc113a7e844945ffa9",
-        "size": 17044081,
-        "source": "components/google-cloud-sdk-gcloud-deps-20260724054717.tar.gz",
+        "checksum": "70ffbfc9fe7744afb02bf7f133643e99fdf152bdfe9e7bef4338423cebbde885",
+        "contents_checksum": "cf73948612660f4ecf269ac56eac32645ef17bc40abbbb250c168ca20c43badc",
+        "size": 7099617,
+        "source": "components/google-cloud-sdk-gcloud-deps-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4045,8 +3770,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260724054717,
-        "version_string": "2026.07.24"
+        "build_number": 20260821073916,
+        "version_string": "2026.08.21"
       }
     },
     {
@@ -4359,10 +4084,10 @@
     },
     {
       "data": {
-        "checksum": "2c7a22f1d75b6a85fc6e44e28cca3fa8f6aa8a8c81e14e1ec3b7abebbb5dc9af",
-        "contents_checksum": "cd4beff93d45489198de5857881aec8009e50e437aa87d7a6b5d10b58d2ec305",
-        "size": 10535456,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20260814074256.tar.gz",
+        "checksum": "fc8394e7621d77cda1be7027f9074a223386f860e7460cfde4414dc280e59827",
+        "contents_checksum": "47a8e084e087ed6200dd3ed2e3c16ea359a66125f0628c2df4ec05e11bf5d83b",
+        "size": 10651138,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4388,7 +4113,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
+        "build_number": 20260831161632,
         "version_string": ""
       }
     },
@@ -4461,15 +4186,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.5.18"
+        "version_string": "0.5.19"
       }
     },
     {
       "data": {
-        "checksum": "bd7634344ddcb90d8458313daa15f4dbb9175f44d4daa5fe7f5552f7794b39e1",
-        "contents_checksum": "3756f7750f6d42ffb8037e49a43507e104273e1fe9e7e0935b45cb8abcadeba3",
-        "size": 3630752,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20260717053915.tar.gz",
+        "checksum": "9ac30d463366586eaa3abd717d0af36fc3347975dfd2eddd314563ff716c8100",
+        "contents_checksum": "34d569d21d8d58767f36d91666de5a0b679880471459b26cd8e6b57fa32ade71",
+        "size": 3634961,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4494,16 +4219,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
-        "version_string": "0.5.18"
+        "build_number": 20260821073916,
+        "version_string": "0.5.19"
       }
     },
     {
       "data": {
-        "checksum": "0b41661ee36e573e22bfe3c4ed39387beb472e4c20984fb6d548790937bccda4",
-        "contents_checksum": "e0ea50b0a4d38169150825e175ebaf794defb7fea3ed26e51fc74be61e5edd15",
-        "size": 3965747,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20260717053915.tar.gz",
+        "checksum": "b171a01f4c3b11fb0dc38346233ae2eb06bd97e8e11196389355911b9b2daef5",
+        "contents_checksum": "984d3f432fb2d6015562736230be3f1c4f82e75956aefe236606cb71fc708135",
+        "size": 3967383,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4528,16 +4253,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
-        "version_string": "0.5.18"
+        "build_number": 20260821073916,
+        "version_string": "0.5.19"
       }
     },
     {
       "data": {
-        "checksum": "82c84a633c2d6ec8d17d128d696b98de0a1c692afea4a707c984f3fb98ecc6fe",
-        "contents_checksum": "0ee3a0a269bf806d0ac9c44f95a73ded8416b2576fe2ae5a8301fce35865f631",
-        "size": 3506251,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20260717053915.tar.gz",
+        "checksum": "711271844e29bb4522a72e937c34e22848267cb536899a2c54ab6c8d18a4c5f5",
+        "contents_checksum": "a1a502f8beb485aa8cda1951f3957befbfdb5087d03714873772ccb4c5224d27",
+        "size": 3509379,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4562,16 +4287,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
-        "version_string": "0.5.18"
+        "build_number": 20260821073916,
+        "version_string": "0.5.19"
       }
     },
     {
       "data": {
-        "checksum": "5a544a0a0c6e9548aedddfb152995c0afbef9e3712be48163e767ca580464f18",
-        "contents_checksum": "3885389159fbefd72bab1effe56056f78a13f091673881a5e7b1adde092be288",
-        "size": 3766662,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20260717053915.tar.gz",
+        "checksum": "0689ca3a1ef507fc63a845dd51e6e888b2140e0f51ca51d350380f8b5326d9c2",
+        "contents_checksum": "882621f20acbe008f8873ca4ce173064c11397d223fe4068f2f59ef828dddf7a",
+        "size": 3772780,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4596,16 +4321,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
-        "version_string": "0.5.18"
+        "build_number": 20260821073916,
+        "version_string": "0.5.19"
       }
     },
     {
       "data": {
-        "checksum": "bf1bdeb5b014ca43b8510b2364a167c9645286226d88adcc2963d6dd379d1b85",
-        "contents_checksum": "16c11fb7e5772d19365248636b315db04e202ebf5f09515354c4998c8ed4f555",
-        "size": 3917353,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20260717053915.tar.gz",
+        "checksum": "60e95ae569f22ff18266ce011541e97fee6c091450e131e9655a63876d9feee0",
+        "contents_checksum": "3f48f9ccb41e912f7f7778868de92d22c31e48d58eff1db865a62c0a94d60eb0",
+        "size": 3919544,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4630,16 +4355,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
-        "version_string": "0.5.18"
+        "build_number": 20260821073916,
+        "version_string": "0.5.19"
       }
     },
     {
       "data": {
-        "checksum": "4ca85cb0fda9c048d0a8243f3f7a53e1ba20e24146eeffe5956e912ebd65598f",
-        "contents_checksum": "f6ecf3361fffc2acaaa714c7dff1107818f6cfa51ab79ee445fafd0becfa8d5b",
-        "size": 3922371,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20260717053915.tar.gz",
+        "checksum": "68e9c11389e49664c7cc897a2565ae80cfd586093de579d401abb55b9e61ba03",
+        "contents_checksum": "517e5cf41a4f113208881cecd986e0a8e8bcd8029b52721ac3e9c8c3b0718054",
+        "size": 3928633,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4664,16 +4389,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
-        "version_string": "0.5.18"
+        "build_number": 20260821073916,
+        "version_string": "0.5.19"
       }
     },
     {
       "data": {
-        "checksum": "8c3a0b59797a031611dd6502313b2aa86886a26a827102ae086dab327089c61b",
-        "contents_checksum": "82bd8b05647f62b984b681409dba75e5d59f8d933fcb074025e1ffefbc93fc87",
-        "size": 4003692,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20260717053915.tar.gz",
+        "checksum": "7e5c9f59a3ba6c73bb60301546c03c7a2b4ce72c628d1b139e1eef67fa07f7fd",
+        "contents_checksum": "4ef6efe772e9674444d85faef69e58ebd56da2e62adcb61c45fbc5b231cff149",
+        "size": 4006229,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4698,8 +4423,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
-        "version_string": "0.5.18"
+        "build_number": 20260821073916,
+        "version_string": "0.5.19"
       }
     },
     {
@@ -4827,15 +4552,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.8107"
+        "version_string": "1.20.8113"
       }
     },
     {
       "data": {
-        "checksum": "35825fe23b15d7604b617218fed998c96b87ca3c413b0cfe8717cc96966d5b8e",
-        "contents_checksum": "c000d3b1e6cbb45d3fc0cd236a3807b696e00b0c1c77a645ae928a4f834bd690",
-        "size": 27751763,
-        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20260814074256.tar.gz",
+        "checksum": "229e80de3a3f25f20a2109cf3d0292af585e427facc0d7c02c8a7cb994b85df8",
+        "contents_checksum": "730de44bcb691875b4f38d97873c6c99c3a2fdbcc5b8998ae25d0b30ad07c3ba",
+        "size": 27791218,
+        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4860,16 +4585,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "1.20.8107"
+        "build_number": 20260821073916,
+        "version_string": "1.20.8113"
       }
     },
     {
       "data": {
-        "checksum": "96a17744595b780d72b3745aec5ff1f32fee3aab4d015306137ec7a4b080fa73",
-        "contents_checksum": "cf37e1eddb2000ce464ae7448703dff00a4ee14c9b9312cac4cea91c138d6490",
-        "size": 29803999,
-        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20260814074256.tar.gz",
+        "checksum": "57e4bebb6156cab3e85e32eba04d1fc3480f52ded69130f2fe7759b007606daf",
+        "contents_checksum": "f7b03950102f72800e53d228ae0d873ff9c1723ab9f5eb421825b05e169fdbdb",
+        "size": 29847786,
+        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4894,16 +4619,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "1.20.8107"
+        "build_number": 20260821073916,
+        "version_string": "1.20.8113"
       }
     },
     {
       "data": {
-        "checksum": "991e4ea71e26eeeed8fc7a9b3d962d44f1a8b508a57282110d43264b89625cdb",
-        "contents_checksum": "c5fecdcd9b526b54f5b0f5cf88a874967a7819272f6e3153016b203ce4d65418",
-        "size": 25901981,
-        "source": "components/google-cloud-sdk-istioctl-linux-arm-20260814074256.tar.gz",
+        "checksum": "30b7be00ea4e73a0e8579e29d676e62764b5b49a606a1c8d8089c98c4adbc5e4",
+        "contents_checksum": "f60c21d5597c116a0bcd75b1c531860c59c66bb201b2e372367f65bebe349428",
+        "size": 25947962,
+        "source": "components/google-cloud-sdk-istioctl-linux-arm-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4928,16 +4653,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "1.20.8107"
+        "build_number": 20260821073916,
+        "version_string": "1.20.8113"
       }
     },
     {
       "data": {
-        "checksum": "65e9bdd42333dca6f6ff87fe456f5c7b4d6b07476278cdfbc76fc44d997dc248",
-        "contents_checksum": "f337697c75f563559dcbb8b9766cb82f8d94883a6159f8b8d490e96619abd8f2",
-        "size": 28742918,
-        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20260814074256.tar.gz",
+        "checksum": "852a1cdc7a50b2c5c75c6951cbbb282da34a3cd56bfbad085d7f35c9f60bffa7",
+        "contents_checksum": "04ec7fac6583187bc77e9eb68e0c02f6ccb920e9d1fcc58e3c40e9c7dd89bcfd",
+        "size": 28793645,
+        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4962,8 +4687,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "1.20.8107"
+        "build_number": 20260821073916,
+        "version_string": "1.20.8113"
       }
     },
     {
@@ -5170,10 +4895,10 @@
     },
     {
       "data": {
-        "checksum": "0ed11224d945a0ca91316bdc06557d915c30673a55418dbaa336eef6d937e961",
-        "contents_checksum": "22748b934d2d126b1a4ab14dc437bf1dd07c6215168c4587e3908fa931e88248",
-        "size": 129936255,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20260731054104.tar.gz",
+        "checksum": "18e8fd3d3f5f601fdc935053635b041a65e8b46760f31c750366f95d664cba4f",
+        "contents_checksum": "e8d7ec3b112110a3eda7ed6d6da1da6b3a5758e521f1c9cb9b2be910d1178f9a",
+        "size": 114779325,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5199,16 +4924,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.35.6"
+        "build_number": 20260831161632,
+        "version_string": "1.35.7"
       }
     },
     {
       "data": {
-        "checksum": "09266400e26bf04e220882c23efd8c4b19c7e6edb7adf4331c6545b8d652d6b9",
-        "contents_checksum": "a6883d3ab7045dd5e9c5bd0518f39cfd5c2d09195064aa188684b952efc1b30d",
-        "size": 141924435,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20260731054104.tar.gz",
+        "checksum": "048f24ee401999e5c2e6b04ecf07b469ab9cc7387936803c436e7f7824c55b5e",
+        "contents_checksum": "b3f21831e4c781e0898091b8360e55a2fdf5aabf2620ba172fce5c69d677ba3c",
+        "size": 125394742,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5234,16 +4959,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.35.6"
+        "build_number": 20260831161632,
+        "version_string": "1.35.7"
       }
     },
     {
       "data": {
-        "checksum": "9a0b39113c27c910e8fd453facbcb329b8b542fbd3bf29894204f4a4fb1cfa63",
-        "contents_checksum": "7ba1462890a7dd6641254df450441d6c489a8b74d3de378357c8a9b7dab3020c",
-        "size": 123677846,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20260731054104.tar.gz",
+        "checksum": "3b413f6b93778380430e24c36952303096ec0ccc45c7266e889106fcf7ffd441",
+        "contents_checksum": "0649f124cb14d2e8aa386edf878c735c347d1963a428019cfe19ee1aee96c3e1",
+        "size": 109223696,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5269,16 +4994,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.35.6"
+        "build_number": 20260831161632,
+        "version_string": "1.35.7"
       }
     },
     {
       "data": {
-        "checksum": "3517f1a8400e2b6c5dbeb2ce54ce606888b0f73baef22d5b25cc5f8f3902e342",
-        "contents_checksum": "4226497c80018c4436c80c405523c4ce77f3176a3dce6b7fbfcb79c1548bc5fa",
-        "size": 129579168,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20260731054104.tar.gz",
+        "checksum": "b6fcb1ad869f67f814d6bf5e203f0a02ba81299ee646c283cfd5243b0365773c",
+        "contents_checksum": "eaaff7ab95cb32e3f99e4dbd70df0b1a98380802df8062254f9d01fd56c6fe90",
+        "size": 114702439,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5304,16 +5029,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.35.6"
+        "build_number": 20260831161632,
+        "version_string": "1.35.7"
       }
     },
     {
       "data": {
-        "checksum": "43966f2a6b6d14397eac367bd0f865ea87dd5a147fe89aa0d377b14c306a538d",
-        "contents_checksum": "165d29937b554acf7b15313e3364451ba236a54a4e72ea4bb90c9db93de8808a",
-        "size": 139224445,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20260731054104.tar.gz",
+        "checksum": "8ea8c7827e9bacb1edf1627a7eab49fdb5c233db0ca9c04adf2b878824f21727",
+        "contents_checksum": "9af7c2a5d66d355dcd8c762334fc11d178d48b5eb06515754b00c655c025c9d1",
+        "size": 122990630,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5339,8 +5064,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.35.6"
+        "build_number": 20260831161632,
+        "version_string": "1.35.7"
       }
     },
     {
@@ -5549,10 +5274,10 @@
     },
     {
       "data": {
-        "checksum": "d493a16c0f3afcab16343b143bd132f1eb5c4b904f63fac9a662bc499a1fd28d",
-        "contents_checksum": "c5cd579d075d1e03482981beef7609277a67705b29e66c5714a5a61848f5544c",
-        "size": 136199876,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20260731054104.tar.gz",
+        "checksum": "09e4f4f73d0720cbc5c21cbaab888a086dd19e73651671a4039aaf6687afd549",
+        "contents_checksum": "39bed62df7dadfe69d342352df23ee5fb65161bcbcdbc6a6783ce0d0effeb1d9",
+        "size": 120605224,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5580,16 +5305,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.35.6"
+        "build_number": 20260831161632,
+        "version_string": "1.35.7"
       }
     },
     {
       "data": {
-        "checksum": "2296597d1edd977846101b7d97ce350ec603dda44f60be0e22b3d9b459e23843",
-        "contents_checksum": "48218eeac5b5dbca1f1a52f445f39d47f5459b40e6926af491b2c3bce0afc893",
-        "size": 142890904,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20260731054104.tar.gz",
+        "checksum": "0670a72674f4d906ae5b4cfcf3eb0abd33612f695e6e1d60e953b1d0714b0de2",
+        "contents_checksum": "3d7324d57728424e08a3e258b26e188648cb417446562eb76b8c8ee687b1b411",
+        "size": 126249555,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5617,8 +5342,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.35.6"
+        "build_number": 20260831161632,
+        "version_string": "1.35.7"
       }
     },
     {
@@ -6418,15 +6143,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.24.3-rc.2"
+        "version_string": "1.25.0-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "e9193db42e34ea2f350c8a32143831da124bfd0c02c5c0c4996e789b4a533587",
-        "contents_checksum": "0cc4594a65e51ce28f668c1fe03fe7561ebb38cc25825c4bd004f886dbd4f5d7",
-        "size": 37327329,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20260731054104.tar.gz",
+        "checksum": "4968126be4f75366d7f38f68f2233db224fc61d98371ea7b056469d9193b25e2",
+        "contents_checksum": "3d30b140f2cf83f01ba9f189b030b7b43175384b795b6bf1cf6af4e963555589",
+        "size": 41221082,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6451,16 +6176,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.24.3-rc.2"
+        "build_number": 20260831161632,
+        "version_string": "1.25.0-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "fb528724e957985583f3fce1c246fa11fac2a40f7fe52cffeef667b1c1967a1e",
-        "contents_checksum": "7803cf9d846a20af90295a99c63bddfe7d9277f611f600a43e9bd81639fdb796",
-        "size": 35166419,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20260731054104.tar.gz",
+        "checksum": "a3cdae37e42bb82b015535354b18520c055a32b53dcaa1fa7404737f182553b1",
+        "contents_checksum": "94280faec34701dc5629601f0729815e93b056ee0f48a83d183c11f5896470af",
+        "size": 39060268,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6485,8 +6210,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.24.3-rc.2"
+        "build_number": 20260831161632,
+        "version_string": "1.25.0-rc.1"
       }
     },
     {
@@ -6720,7 +6445,7 @@
         "checksum": "f135e5f6dd331d28f3ebf299208dbe1993838ad4f2d9d87cbde365a6b760c66c",
         "contents_checksum": "c4caf1dd1ca46b5fb9d759606c18619ffaafff9315db4037ade8b3b628f6312b",
         "size": 782,
-        "source": "components/google-cloud-sdk-preview-20260814074256.tar.gz",
+        "source": "components/google-cloud-sdk-preview-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6738,8 +6463,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "2026.08.14"
+        "build_number": 20260831161632,
+        "version_string": "2026.08.31"
       }
     },
     {
@@ -7585,15 +7310,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "4.0.3"
+        "version_string": "4.0.4"
       }
     },
     {
       "data": {
-        "checksum": "9dbf2b44bd4ad028dcc2b3e28c9c5dec7b68ae50f45978c6ff4567713f904223",
-        "contents_checksum": "aa70fc198e36bca4763b8cd0044d08d73ec7d4d5a000d565c7e4bcc5ec49cd26",
-        "size": 49348451,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-arm-20260724054717.tar.gz",
+        "checksum": "1b0442037c0d195ff795b19e7daf4b91e1d82bc704c111681e0047198ca1c65a",
+        "contents_checksum": "379d2070522512dee19a90cc440f9bf43aa430786cd7d6ed6666e9c19b26c782",
+        "size": 49383451,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-arm-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7618,16 +7343,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260724054717,
-        "version_string": "4.0.3"
+        "build_number": 20260821073916,
+        "version_string": "4.0.4"
       }
     },
     {
       "data": {
-        "checksum": "ed4add86e144f1fbdd17cdf98faff3a230984b0da7b5d25872d9d77c39135b80",
-        "contents_checksum": "1d8d6224c7b2d1469534c6490406a17db9caddb1654fc6ff81ab30586153209a",
-        "size": 52895978,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-x86_64-20260724054717.tar.gz",
+        "checksum": "0a43f1c5d5888a90dfd3cdaa294bacafe6d74c75750352d87d7496f899b253ca",
+        "contents_checksum": "de49ce3c13f624f7c188a9850dc16fa8ce82b0e12a72c633a3934871f2ce39ee",
+        "size": 52929899,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7652,16 +7377,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260724054717,
-        "version_string": "4.0.3"
+        "build_number": 20260821073916,
+        "version_string": "4.0.4"
       }
     },
     {
       "data": {
-        "checksum": "c65ffef9a8b80df530fa3bd53641a48ee7b97112cf44a25a2a9bbe24d5ae1a03",
-        "contents_checksum": "b39e110c2d44dbd6a493a30d91f9fe85c05dc7a09e50b51d8fc5c253eb3ad66d",
-        "size": 30794160,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20260724054717.tar.gz",
+        "checksum": "396f14c39e3f3d6684da2075bdb9639087bf5a78a0df264f1d25420982573a45",
+        "contents_checksum": "78b8b735491c667abf235d42f0a2450017c4223f87b5f692bbeb36d126cfdb2b",
+        "size": 30816088,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7686,16 +7411,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260724054717,
-        "version_string": "4.0.3"
+        "build_number": 20260821073916,
+        "version_string": "4.0.4"
       }
     },
     {
       "data": {
-        "checksum": "351f54cd5c1fcd5044b4e08d834c234cf7231b8717ee29b237f74a1d02fd6527",
-        "contents_checksum": "d44ea4f2a45acedf7ed2d453f3c957c9d4fb90d6ad6a1410d97e5de43166794c",
-        "size": 47866601,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20260724054717.tar.gz",
+        "checksum": "d447b4a66146e75c9a17ba5aeed2b845585433a69bd4781d0eea5d7300e8afba",
+        "contents_checksum": "d07db290bf8bb34fd257bf3f1588d80f0971255bde053bdf76d545ec0cabec99",
+        "size": 47892533,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20260821073916.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7720,8 +7445,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260724054717,
-        "version_string": "4.0.3"
+        "build_number": 20260821073916,
+        "version_string": "4.0.4"
       }
     },
     {
@@ -7985,10 +7710,10 @@
     },
     {
       "data": {
-        "checksum": "0db579165ba1ee59f46b7772298b070a47f775d57e45ec414260445a5d917426",
-        "contents_checksum": "f530583ef6822009960bdc9e0fa9973081838876815f3142faa9c8f5f7309cfa",
-        "size": 102176840,
-        "source": "components/google-cloud-sdk-tests-20260814074256.tar.gz",
+        "checksum": "3574bd4cf19e35420ad8604c440e6dbc18022bd05e6c9f07a2313cdb36501a33",
+        "contents_checksum": "029827c72ea90775d577044a5de4570ad8392668f9dbd3f6e3c42539781b1d34",
+        "size": 68779504,
+        "source": "components/google-cloud-sdk-tests-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -8006,8 +7731,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "2026.08.14"
+        "build_number": 20260831161632,
+        "version_string": "2026.08.31"
       }
     },
     {
@@ -8039,15 +7764,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.2"
+        "version_string": "1.0.3"
       }
     },
     {
       "data": {
-        "checksum": "c54f751c6cac589a27191bc9fae0bad68720fab3e8ef462b1482fbcf25b7ee8b",
-        "contents_checksum": "caf581375c6da426493ef84f3dc6e6076f70380e4f0d6a562ca70511850a1428",
-        "size": 9561106,
-        "source": "components/google-cloud-sdk-universal-maker-darwin-arm-20260724054717.tar.gz",
+        "checksum": "9b6a23774dc7d9d94ff52eecee05677e50a854f8469b6b20e80ef8a59f4dc521",
+        "contents_checksum": "bc7698feaac2e66e7d3b120b97525d2f3a268c45d680f3231d5f5931cac280d0",
+        "size": 9524475,
+        "source": "components/google-cloud-sdk-universal-maker-darwin-arm-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -8072,16 +7797,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260724054717,
-        "version_string": "1.0.2"
+        "build_number": 20260831161632,
+        "version_string": "1.0.3"
       }
     },
     {
       "data": {
-        "checksum": "bec4637ff5d35828628f973a6a3a2dfc48437d4d66f498db7d967bb0487194d6",
-        "contents_checksum": "c5a94418cd76054316240bb3aa3708fa1d040c484c18114bec40677805bbe078",
-        "size": 10075231,
-        "source": "components/google-cloud-sdk-universal-maker-linux-x86_64-20260724054717.tar.gz",
+        "checksum": "34dbefe8706bafbe628a15abb3afc2c1e1d4534d8b996aa89fa0d962c2e3c78a",
+        "contents_checksum": "2a2123e0976abfeb2cb982155df589ed1630d7ef6976822b2487aebf861748f1",
+        "size": 10061854,
+        "source": "components/google-cloud-sdk-universal-maker-linux-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -8106,16 +7831,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260724054717,
-        "version_string": "1.0.2"
+        "build_number": 20260831161632,
+        "version_string": "1.0.3"
       }
     },
     {
       "data": {
-        "checksum": "fc5cb3da882f4317ac8f25a328280b733df0adb5f2c87f65be33b180ed55f517",
-        "contents_checksum": "600ecddaff2a1d1f214cc63a52f330f0e6e6bc7e872de3c91c867fe65ee58683",
-        "size": 10216036,
-        "source": "components/google-cloud-sdk-universal-maker-windows-x86_64-20260724054717.tar.gz",
+        "checksum": "b60fb8d10986ea81f3cb0f3d9304dd3e3e73796c082dc95210027c19cbb1ba66",
+        "contents_checksum": "fbd317af50940b6872ecae44d8758fc075979da0e10863697c1a909d01ba76ef",
+        "size": 10200322,
+        "source": "components/google-cloud-sdk-universal-maker-windows-x86_64-20260831161632.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -8140,8 +7865,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260724054717,
-        "version_string": "1.0.2"
+        "build_number": 20260831161632,
+        "version_string": "1.0.3"
       }
     }
   ],
@@ -8160,11 +7885,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20260814074256,
+  "revision": 20260831161632,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "581.0.0"
+  "version": "583.0.0"
 }
diff --git a/pkgs/by-name/go/google-cloud-sdk/data.nix b/pkgs/by-name/go/google-cloud-sdk/data.nix
index a4a60bc2622e..f0d1d3c9d78e 100644
--- a/pkgs/by-name/go/google-cloud-sdk/data.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/data.nix
@@ -1,23 +1,23 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "581.0.0";
+  version = "583.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-581.0.0-linux-x86_64.tar.gz";
-      sha256 = "14gvc7c0cha7v7jv4bkisc0m3q018kr989agi7hma4xgqmdwzrij";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-583.0.0-linux-x86_64.tar.gz";
+      sha256 = "0xxi4vs6cld358iqgcj44pm667f13vp0j5y7fhcmv6qsar1q4aqb";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-581.0.0-linux-arm.tar.gz";
-      sha256 = "1l00qdriqnnzdbd134v565p3ii50fx133wca5am6qf04yqnwbpyd";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-583.0.0-linux-arm.tar.gz";
+      sha256 = "0clqkah2s2k62i628wc6zmqpns43r01clvfww5bdzibmzy6csgxp";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-581.0.0-darwin-arm.tar.gz";
-      sha256 = "1pabqk9nk2gfmzgp1kfw9qv3v2qk1asxsg5qzyyyn0n353y7jnsx";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-583.0.0-darwin-arm.tar.gz";
+      sha256 = "17z79g05zs5afcjzapj1kzn43c7asrjlf65qwb7vx7nm186y1z6j";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-581.0.0-linux-x86.tar.gz";
-      sha256 = "06lihs49m98mznzr9j6v03pfcqnjf5qvwrqwdr3wzas9kch56qyf";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-583.0.0-linux-x86.tar.gz";
+      sha256 = "1x5avi90wq21h6sy38xpwv6nwfhxwxicwsngv2la5y94ym4rdvfr";
     };
   };
 }
