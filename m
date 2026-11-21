From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 593.0.0 -> 594.0.0
Date: Sat, 21 Nov 2026 12:35:08 +0000
Message-ID: <591266.patch.b0e8b09679ca@nixpkgs.nixlore.dev>
In-Reply-To: <591266@nixpkgs.nixlore.dev>
References: <591266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591266/commits/b0e8b09679ca43b3d84c74380db910169e0eb75c
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-cloud-sdk/components.json       | 320 +++++++++++-------
 pkgs/by-name/go/google-cloud-sdk/data.nix     |  18 +-
 2 files changed, 206 insertions(+), 132 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.json b/pkgs/by-name/go/google-cloud-sdk/components.json
index cb59b0ded5cd..7b5172fbb78e 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.json
+++ b/pkgs/by-name/go/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "73eeb0b0222c8c72ce1cbba3c2ca787d7d89eabc5226463fd59a404f76280138",
         "contents_checksum": "a0096c5a5f0a315397d46a44d19b63f26bca1607a833260032e1efa03d44c9a7",
         "size": 761,
-        "source": "components/google-cloud-sdk-alpha-20261106082013.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "2026.11.06"
+        "build_number": 20261113082344,
+        "version_string": "2026.11.13"
       }
     },
     {
@@ -921,7 +921,7 @@
         "checksum": "0034138f7ee8d13690dae0a1443a09ecbdae1e45497360c14dabd2c57a79c8a2",
         "contents_checksum": "eee82cd34806ce26487960b9cf1705786ccf975d34390b179f7b89307dc51044",
         "size": 758,
-        "source": "components/google-cloud-sdk-beta-20261106082013.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -939,8 +939,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "2026.11.06"
+        "build_number": 20261113082344,
+        "version_string": "2026.11.13"
       }
     },
     {
@@ -1324,10 +1324,10 @@
     },
     {
       "data": {
-        "checksum": "7b5fafe0a35adc2990c828dd6509b2711d13ca2f4545734a1830fb0583f1ecdd",
-        "contents_checksum": "41ad9056a99633087d22c5944d099e4fa424348baf1a7d30d95790e34be110d5",
-        "size": 253834009,
-        "source": "components/google-cloud-sdk-bqms-20261106082013.tar.gz",
+        "checksum": "da5c7f6238fbbc3646c27e795cfa0cb7a539208872a0a89cbdcdf1245f87497c",
+        "contents_checksum": "40ec9c728b1083351a0df2ae09890ff4ef3af510dcb92ea8589f03ee813253ef",
+        "size": 216028255,
+        "source": "components/google-cloud-sdk-bqms-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1347,8 +1347,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "0.2.19"
+        "build_number": 20261113082344,
+        "version_string": "0.2.28"
       }
     },
     {
@@ -2320,15 +2320,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.160.0"
+        "version_string": "1.161.0"
       }
     },
     {
       "data": {
-        "checksum": "cc3cf03265c787a99a017ab3807fd65a5238ff876a0efa2666772f423523d137",
-        "contents_checksum": "cea0b75383abfc4d1f12c013cb2fca0330a91e0728102685fe08792417aee58c",
-        "size": 200240408,
-        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20261106082013.tar.gz",
+        "checksum": "3191c681aa2bfc857b82868e5f4cb720294037adeab2b926b27647e2df80d044",
+        "contents_checksum": "cc8e92342da71c7ec7e300367ddcf0c00ec6007633a58837696634564c768a5e",
+        "size": 220137620,
+        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2353,16 +2353,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.160.0"
+        "build_number": 20261113082344,
+        "version_string": "1.161.0"
       }
     },
     {
       "data": {
-        "checksum": "1c1fa4a6ad3ed8afbade4ff41ac0a3fd8c514ac120d8477b9723a24ec1f7a480",
-        "contents_checksum": "14079afbd7df593ee305dd679ddc3337225fca3ba3a5d9111c1c03f9435963f3",
-        "size": 209648869,
-        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20261106082013.tar.gz",
+        "checksum": "e7b8dd24ceef89969080b03a8785f61977873f21425d2a8242662474f6fa39fd",
+        "contents_checksum": "08d92345aeabc9028164bad9f6c58c28f15829634953714853440203c8468288",
+        "size": 230086072,
+        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2387,16 +2387,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.160.0"
+        "build_number": 20261113082344,
+        "version_string": "1.161.0"
       }
     },
     {
       "data": {
-        "checksum": "297a51d78d6d283fa3ca5a0ae53b518e5a145ad7bd1c19298ced04ca79b9cf30",
-        "contents_checksum": "5820f859509fea7e6d8fbd11cea8f75505259dd7fb351d9cc994ad6cc23ed6a4",
-        "size": 180930927,
-        "source": "components/google-cloud-sdk-config-connector-linux-arm-20261106082013.tar.gz",
+        "checksum": "5477882c3e26edf29a8911d718a72e3f5195326997e15c4db47668bb8be32a12",
+        "contents_checksum": "574f84e82c2627a1a84355d6a8f49fe0b0c541d64c4a6a841870fe6235987daa",
+        "size": 198312140,
+        "source": "components/google-cloud-sdk-config-connector-linux-arm-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2421,16 +2421,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.160.0"
+        "build_number": 20261113082344,
+        "version_string": "1.161.0"
       }
     },
     {
       "data": {
-        "checksum": "2a2031d5d4ad76582c56b855095a4f18ee65dc8c43d56a77161ce9718af7f068",
-        "contents_checksum": "c2214eed8ddd92b3f4a1b4b134bcf4b09b5bf1c3de032c626d9bca7bd47a567a",
-        "size": 193924045,
-        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20261106082013.tar.gz",
+        "checksum": "b5657ff32fe7249ff1b8eec5398db844fbbafb9237f80dfbc55ab8e11f7e6941",
+        "contents_checksum": "6366c9d32ef5b3d0fad01c9e551bad89ffd4ec779b7e684ded481128a2982eec",
+        "size": 212260710,
+        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2455,16 +2455,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.160.0"
+        "build_number": 20261113082344,
+        "version_string": "1.161.0"
       }
     },
     {
       "data": {
-        "checksum": "7d328464bd617dd7fa1fa5269a3b772d4e2d787534224a145f7c2c3915d6dc10",
-        "contents_checksum": "c8f5b9c55ba20fedf0aed593c24283476521e938b0eaba8fb10cccae5d82fea9",
-        "size": 195269491,
-        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20261106082013.tar.gz",
+        "checksum": "d5317f8914848142bbe1660b15d3364a11f0178a22e914098818641fddb34d3d",
+        "contents_checksum": "5297e75071aaa1ecdc48f97715a8336e93e46534ff4420f2fd3bff3e1ae96cee",
+        "size": 213724534,
+        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2489,16 +2489,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.160.0"
+        "build_number": 20261113082344,
+        "version_string": "1.161.0"
       }
     },
     {
       "data": {
-        "checksum": "2a6431ab49e659ab93e412815f459c4ea2ff485ba9aa6d190818f703967976d3",
-        "contents_checksum": "806dacf403249451fb5216b2b2ea09ccf8bdac8a1752466c6e5350f8ad2fae06",
-        "size": 30620337,
-        "source": "components/google-cloud-sdk-core-20261106082013.tar.gz",
+        "checksum": "1c2fdd00db6bb1d60b0cda31eb3eabe2c0c8b762fb5a1aa7e9d2c30ace1e0b50",
+        "contents_checksum": "73f0dc56083cbfacb0202614ef385311d5fefec62688f1f49658493a3448a0ce",
+        "size": 30713902,
+        "source": "components/google-cloud-sdk-core-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2519,8 +2519,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "2026.11.06"
+        "build_number": 20261113082344,
+        "version_string": "2026.11.13"
       }
     },
     {
@@ -2561,10 +2561,10 @@
     },
     {
       "data": {
-        "checksum": "d037558f8b7701caf4a1c94e62c8eb4fa9cc4de0e45e8693f32fbe052ee0daf5",
-        "contents_checksum": "c898818a5b38bb2d85653c49ef46e6581d2b4ad51c2e17f190350da377563569",
-        "size": 3606,
-        "source": "components/google-cloud-sdk-core-win-20260622153051.tar.gz",
+        "checksum": "5e6f7cfbb8f407487071381b4a0f64af1d108e4771853a69819a4accb54459e6",
+        "contents_checksum": "942ddd2442fed315e7fe780ca7d387401b7bc873c49367a5df25d97f721985df",
+        "size": 3604,
+        "source": "components/google-cloud-sdk-core-win-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2588,8 +2588,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260622153051,
-        "version_string": "2026.06.22"
+        "build_number": 20261113082344,
+        "version_string": "2026.11.13"
       }
     },
     {
@@ -3628,7 +3628,9 @@
     {
       "dependencies": [
         "core",
-        "gcloud-go-linux-x86_64"
+        "gcloud-go-linux-arm",
+        "gcloud-go-linux-x86_64",
+        "gcloud-go-windows-x86_64"
       ],
       "details": {
         "description": "HIGHLY EXPERIMENTAL AND UNSUPPORTED. Early preview of a Go-based launcher for gcloud. Installing this component may cause gcloud, bq, gsutil, and component installs or updates to behave unexpectedly or stop working, and may require reinstalling the Google Cloud CLI to recover. Do not install unless directed to by the Google Cloud CLI team.",
@@ -3641,10 +3643,12 @@
       "is_required": false,
       "platform": {
         "architectures": [
+          "arm",
           "x86_64"
         ],
         "operating_systems": [
-          "LINUX"
+          "LINUX",
+          "WINDOWS"
         ]
       },
       "platform_required": false,
@@ -3655,10 +3659,45 @@
     },
     {
       "data": {
-        "checksum": "fe43f7b5f8591136488c67452f8d0384a16e3de17f2edfad9d2cfa85f7811b76",
-        "contents_checksum": "4de17ee72f6f2637080a4e6790425f7bccea44bc53b46e52833b3705a4e4dd44",
-        "size": 14490685,
-        "source": "components/google-cloud-sdk-gcloud-go-linux-x86_64-20261106082013.tar.gz",
+        "checksum": "57ca48ddd3e0f5468a89af5ae1caaaed0b321c4d262a695fb452953fbf80aea2",
+        "contents_checksum": "8b12d2439f58f79d04800a429bd3fa40849fb6fe45104efdcdbdc05a51760038",
+        "size": 14376382,
+        "source": "components/google-cloud-sdk-gcloud-go-linux-arm-20261113082344.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "core",
+        "gcloud-go"
+      ],
+      "details": {
+        "description": "HIGHLY EXPERIMENTAL AND UNSUPPORTED. Early preview of a Go-based launcher for gcloud. Installing this component may cause gcloud, bq, gsutil, and component installs or updates to behave unexpectedly or stop working, and may require reinstalling the Google Cloud CLI to recover. Do not install unless directed to by the Google Cloud CLI team.",
+        "display_name": "gcloud-go launcher (EXPERIMENTAL: MAY RENDER GCLOUD NON-FUNCTIONAL) (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "gcloud-go-linux-arm",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm"
+        ],
+        "operating_systems": [
+          "LINUX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20261113082344,
+        "version_string": "0.1.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "e412249db2b46105fafb5ebdff53cf854a9675e3b7ddcf716541fbdd9f5d044a",
+        "contents_checksum": "8a65beba58047825c61026727e68213640af20c1ef5ef93d54e20ce402fbf1b3",
+        "size": 15174032,
+        "source": "components/google-cloud-sdk-gcloud-go-linux-x86_64-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3684,7 +3723,42 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
+        "build_number": 20261113082344,
+        "version_string": "0.1.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "2f7461689b0ae2efdca7aebd62a80c7211f215d73f852f6d5eeeb1e5a1a77aa9",
+        "contents_checksum": "da5d12b003736890ca374aa996e4fbadd853122bf7b5691bd8b8414d013e5c91",
+        "size": 15520020,
+        "source": "components/google-cloud-sdk-gcloud-go-windows-x86_64-20261113082344.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "core",
+        "gcloud-go"
+      ],
+      "details": {
+        "description": "HIGHLY EXPERIMENTAL AND UNSUPPORTED. Early preview of a Go-based launcher for gcloud. Installing this component may cause gcloud, bq, gsutil, and component installs or updates to behave unexpectedly or stop working, and may require reinstalling the Google Cloud CLI to recover. Do not install unless directed to by the Google Cloud CLI team.",
+        "display_name": "gcloud-go launcher (EXPERIMENTAL: MAY RENDER GCLOUD NON-FUNCTIONAL) (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "gcloud-go-windows-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "WINDOWS"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20261113082344,
         "version_string": "0.1.0"
       }
     },
@@ -4193,15 +4267,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.8143"
+        "version_string": "1.20.8156"
       }
     },
     {
       "data": {
-        "checksum": "f949db4e5383932fe9dab6e6edea9763952d2473b7ea39795e0fdf08835bc906",
-        "contents_checksum": "c4d244f8ecc7ea3288292be690c5b8418e70744d7accf20eb853897fb1ab45ad",
-        "size": 28501766,
-        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20261016073856.tar.gz",
+        "checksum": "770cac51d7a96cb09d3a33d58f3a5cce69aec4a12e649774f03599b368774f5e",
+        "contents_checksum": "dccb1a0da482a4f8b62a8da7316ceb3acc320908c3209806a45b36fd42da715d",
+        "size": 28540905,
+        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4226,16 +4300,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.20.8143"
+        "build_number": 20261113082344,
+        "version_string": "1.20.8156"
       }
     },
     {
       "data": {
-        "checksum": "ac17dfaae8039e0d9ca0e157c6e3ef9d50a6de359f7aebddd3ba48410a55cfef",
-        "contents_checksum": "d9cd218eb74d1d69e69293edb8bb5e48dea1f90b79272ca47669e367cccf6963",
-        "size": 30660887,
-        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20261016073856.tar.gz",
+        "checksum": "1fd697590cdb1c6a8710238f6cbc1930cfc1e143186a8431ad7a4cc0ef932228",
+        "contents_checksum": "5c9bf09bc3b5cc3318b643701999e40c665d2a01c315c1fe9c42f86d08fcd06b",
+        "size": 30712076,
+        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4260,16 +4334,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.20.8143"
+        "build_number": 20261113082344,
+        "version_string": "1.20.8156"
       }
     },
     {
       "data": {
-        "checksum": "6d8b4286e348f0ea0512d9f037a8cc4e953e8df185c91b93a480dcae98e412f1",
-        "contents_checksum": "dba6d375cf55ac3c70582c2cba455a9c296dcfb29f9d88e002c55f3eca0c071b",
-        "size": 26614070,
-        "source": "components/google-cloud-sdk-istioctl-linux-arm-20261016073856.tar.gz",
+        "checksum": "24d6882e7edff3890c46cdbe40c5a51a33f06bcf61963871522f5ee7599e23cb",
+        "contents_checksum": "bf7b37947a2aaead43e15e9a0d630ba435f05c793b70ca478b2931d2144fb47b",
+        "size": 26652825,
+        "source": "components/google-cloud-sdk-istioctl-linux-arm-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4294,16 +4368,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.20.8143"
+        "build_number": 20261113082344,
+        "version_string": "1.20.8156"
       }
     },
     {
       "data": {
-        "checksum": "6520a9f8b2e7cd1e6d323bf859552f3ebdb2ac79be7f0b7682835bd45e092699",
-        "contents_checksum": "be43e494c1f175a54e616a660e2aecda9fb48d94b9955ea116042c0b610ae7d3",
-        "size": 29573225,
-        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20261016073856.tar.gz",
+        "checksum": "3c1d998838c8105c82e2fe0028e327af447ed67b66731d107bf862f3dc88b20d",
+        "contents_checksum": "1b8bb50889a0a6d1fea7c358b3034e47b610591a410982a77f50639e80d8f459",
+        "size": 29612929,
+        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4328,8 +4402,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.20.8143"
+        "build_number": 20261113082344,
+        "version_string": "1.20.8156"
       }
     },
     {
@@ -5721,7 +5795,7 @@
         "checksum": "f135e5f6dd331d28f3ebf299208dbe1993838ad4f2d9d87cbde365a6b760c66c",
         "contents_checksum": "c4caf1dd1ca46b5fb9d759606c18619ffaafff9315db4037ade8b3b628f6312b",
         "size": 782,
-        "source": "components/google-cloud-sdk-preview-20261106082013.tar.gz",
+        "source": "components/google-cloud-sdk-preview-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5739,8 +5813,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "2026.11.06"
+        "build_number": 20261113082344,
+        "version_string": "2026.11.13"
       }
     },
     {
@@ -6586,15 +6660,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "4.0.8"
+        "version_string": "4.0.9"
       }
     },
     {
       "data": {
-        "checksum": "da3822c61efe3c546c4ac7514c0a46b431db514bb63cdfcae93aa0ba83f449a7",
-        "contents_checksum": "6a8adf7fcd7aad3689737328cd574179f1fc99ae672bc190fa54f21d56ffff71",
-        "size": 50795227,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-arm-20261106082013.tar.gz",
+        "checksum": "6412982d3cdf7a13ab7cd8ceaca31803ec9b8c6986026f37f8e9c9eb769c8745",
+        "contents_checksum": "9b3b08b47a6fdc5b3382f3bf71976c92ffeb7b895b73d65ed476c5a9d67e0a78",
+        "size": 43633580,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-arm-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6619,16 +6693,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "4.0.8"
+        "build_number": 20261113082344,
+        "version_string": "4.0.9"
       }
     },
     {
       "data": {
-        "checksum": "cd67d27802e0874b9913a785dc596656235df8a56df6095193a593a0d8a8db35",
-        "contents_checksum": "fe872d14f24f7c637bae5672820e4b08b05b2f37dc14667cbce8cdcb11bb0184",
-        "size": 54525050,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-x86_64-20261106082013.tar.gz",
+        "checksum": "9c9371c5f82e735e810cccbfee68e98c6e2b596d07a3ce0a6aa29c3c530b95d5",
+        "contents_checksum": "46b5708864fd9135f6d552596843c9a8683af21cdbcc3bc5f5be1581fbd4b8ac",
+        "size": 46669363,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-x86_64-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6653,16 +6727,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "4.0.8"
+        "build_number": 20261113082344,
+        "version_string": "4.0.9"
       }
     },
     {
       "data": {
-        "checksum": "cf674e0d6c5c32137cca39996b63b11a9d5fe808f18a056bdf7468b24517d909",
-        "contents_checksum": "1c197e1d58070b5a4f9022d791b2e22a4047a6dcd476071e42a05321a21cb1e3",
-        "size": 29050052,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20261106082013.tar.gz",
+        "checksum": "67d0deb9dcc7039c6c965c788547fc46c29bde37a13bfba2178a8cfd38daedb4",
+        "contents_checksum": "263a6425f9288fcc4579578055425786df1dd1789046c819931b65387518a656",
+        "size": 25196484,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6687,16 +6761,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "4.0.8"
+        "build_number": 20261113082344,
+        "version_string": "4.0.9"
       }
     },
     {
       "data": {
-        "checksum": "934c4a0c03c1a30501cdd480378c356dc69b03dc38eb57b0f11c9c8325ba1a61",
-        "contents_checksum": "f76147992e08a942463618d0170fb579907af183502851ad503d2bf47f03c8d1",
-        "size": 49356574,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20261106082013.tar.gz",
+        "checksum": "6807eb1c4e8f984c98169b62c69a02a1640bd59e9d22a8420160f1d705213863",
+        "contents_checksum": "2b233c71e7b6e49cec55905011c54bb68c0456957c820264f3d029d50c9d369b",
+        "size": 42490171,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6721,8 +6795,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "4.0.8"
+        "build_number": 20261113082344,
+        "version_string": "4.0.9"
       }
     },
     {
@@ -6986,10 +7060,10 @@
     },
     {
       "data": {
-        "checksum": "0bdabd8b523ba0683fa43c46abbf4d36b1e7bead19d5cc4b92b7ad13117145a4",
-        "contents_checksum": "ea62cd770e9d8cf72212b53cd4b90d4ae145a8ca4de38aafb5eed87b96c8e937",
-        "size": 135536983,
-        "source": "components/google-cloud-sdk-tests-20261106082013.tar.gz",
+        "checksum": "8bef806d15f057cb9414f2212e4b6bd0940bb9d7d4b5416a27d6e8e1982be948",
+        "contents_checksum": "90d2a26ec0ae7074c5703755dd374d42d92c9086db2357d39fd9bbb8f8b730b2",
+        "size": 137315016,
+        "source": "components/google-cloud-sdk-tests-20261113082344.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7007,8 +7081,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "2026.11.06"
+        "build_number": 20261113082344,
+        "version_string": "2026.11.13"
       }
     },
     {
@@ -7161,11 +7235,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20261106082013,
+  "revision": 20261113082344,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "593.0.0"
+  "version": "594.0.0"
 }
diff --git a/pkgs/by-name/go/google-cloud-sdk/data.nix b/pkgs/by-name/go/google-cloud-sdk/data.nix
index 28812ead4b65..06b4741c7ee4 100644
--- a/pkgs/by-name/go/google-cloud-sdk/data.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/data.nix
@@ -1,23 +1,23 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "593.0.0";
+  version = "594.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-593.0.0-linux-x86_64.tar.gz";
-      sha256 = "0n3aa1656bqgdvzmkgklvm4si60g7cnqqd7vs31axpkdbl628vz3";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-594.0.0-linux-x86_64.tar.gz";
+      sha256 = "1q3bkvmir5jw7gfqmljkfkyxffwzah4py91lrngly9dpxxzbbbyw";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-593.0.0-linux-arm.tar.gz";
-      sha256 = "1sfqp02xfb79h4s9fqfbkk9k63l7rc6c5hg7jixvc4vgj1p3b3f9";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-594.0.0-linux-arm.tar.gz";
+      sha256 = "038kncgcnj0wjcvy2x8nckgx7fnxxnxdb9gyajsa1yasdpym91fh";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-593.0.0-darwin-arm.tar.gz";
-      sha256 = "1bxnlrcp9y2qdkdg0bssbzaj7c9vzw2523ldagallj915cmsmmki";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-594.0.0-darwin-arm.tar.gz";
+      sha256 = "0mxabd68pn751215ysp1xk83xdzrw0f9gfw2zcfiq69736ixa0gw";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-593.0.0-linux-x86.tar.gz";
-      sha256 = "1hlhm2yz7w6xr2l1cs48wxkd83jphi8b3z6gls2j9pdq97h3c242";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-594.0.0-linux-x86.tar.gz";
+      sha256 = "0mkqqrcc2hmp12z658gm6fj16lp6s9dyh4hbdjsdfgln56asfr41";
     };
   };
 }
