From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 591.0.0 -> 592.0.0
Date: Fri, 06 Nov 2026 08:24:16 +0000
Message-ID: <583919.patch.a6ff340d7a4e@nixpkgs.nixlore.dev>
In-Reply-To: <583919@nixpkgs.nixlore.dev>
References: <583919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583919/commits/a6ff340d7a4e4f363cd279488cd54f22b1d4c115
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-cloud-sdk/components.json       | 340 +++++++++---------
 pkgs/by-name/go/google-cloud-sdk/data.nix     |  18 +-
 2 files changed, 175 insertions(+), 183 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.json b/pkgs/by-name/go/google-cloud-sdk/components.json
index 0937874fa0bf..545ce662a7cb 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.json
+++ b/pkgs/by-name/go/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "73eeb0b0222c8c72ce1cbba3c2ca787d7d89eabc5226463fd59a404f76280138",
         "contents_checksum": "a0096c5a5f0a315397d46a44d19b63f26bca1607a833260032e1efa03d44c9a7",
         "size": 761,
-        "source": "components/google-cloud-sdk-alpha-20261026202537.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "2026.10.26"
+        "build_number": 20261030071842,
+        "version_string": "2026.10.30"
       }
     },
     {
@@ -834,10 +834,10 @@
     },
     {
       "data": {
-        "checksum": "bf963fe2523245e8c9945baab9e133f9ee92d3ba1f9281ee3f752984f7e34b95",
-        "contents_checksum": "a158eb5ffb201f19c01298af805f789dcc8a10ca560f4d79babdb7c77aba2f09",
-        "size": 156913759,
-        "source": "components/google-cloud-sdk-app-engine-java-20260821073916.tar.gz",
+        "checksum": "d7a974f119046f34f618f9e69e7965e96cac546055f6d5a7a43412e942d476b5",
+        "contents_checksum": "f5c84a132ce7cc81fb6f1690c78f58e8638dbf522cdf6ee539ffa21daf46ccba",
+        "size": 166079290,
+        "source": "components/google-cloud-sdk-app-engine-java-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -856,8 +856,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "5.1.0"
+        "build_number": 20261030071842,
+        "version_string": "5.2.0"
       }
     },
     {
@@ -921,7 +921,7 @@
         "checksum": "0034138f7ee8d13690dae0a1443a09ecbdae1e45497360c14dabd2c57a79c8a2",
         "contents_checksum": "eee82cd34806ce26487960b9cf1705786ccf975d34390b179f7b89307dc51044",
         "size": 758,
-        "source": "components/google-cloud-sdk-beta-20261026202537.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -939,14 +939,13 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "2026.10.26"
+        "build_number": 20261030071842,
+        "version_string": "2026.10.30"
       }
     },
     {
       "dependencies": [
         "bigtable-darwin-arm",
-        "bigtable-darwin-x86",
         "bigtable-darwin-x86_64",
         "bigtable-linux-arm",
         "bigtable-linux-x86",
@@ -1017,41 +1016,6 @@
         "version_string": ""
       }
     },
-    {
-      "data": {
-        "checksum": "be895d4ef5e80c918c49aabb257226192fccaf54933de967725a7a5ad31ec849",
-        "contents_checksum": "d3291c80aa740ddf5ab17943262c2af6eff226508aa0d48b1a5b5c5cbd913962",
-        "size": 6730815,
-        "source": "components/google-cloud-sdk-bigtable-darwin-x86-20190830142709.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "bigtable",
-        "core"
-      ],
-      "details": {
-        "description": "Provides a tool for local Cloud Bigtable emulation.",
-        "display_name": "Cloud Bigtable Emulator (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "bigtable-darwin-x86",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86"
-        ],
-        "operating_systems": [
-          "MACOSX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20190830142709,
-        "version_string": "2019.08.30"
-      }
-    },
     {
       "data": {
         "checksum": "39f8d865f1e02704590d8b97a8db057f484f577d6a66c86709d309d07b991ce3",
@@ -1457,7 +1421,6 @@
     {
       "dependencies": [
         "cbt-darwin-arm",
-        "cbt-darwin-x86",
         "cbt-darwin-x86_64",
         "cbt-linux-arm",
         "cbt-linux-x86",
@@ -1526,40 +1489,6 @@
         "version_string": "1.25.7"
       }
     },
-    {
-      "data": {
-        "checksum": "730929dfb7fb308bea5206037004409db36c098ee60e25e5a3792fdbb062899f",
-        "contents_checksum": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
-        "size": 94,
-        "source": "components/google-cloud-sdk-cbt-darwin-x86-20220527165258.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cbt"
-      ],
-      "details": {
-        "description": "Provides the cbt tool for interacting with the Cloud Bigtable service.",
-        "display_name": "Cloud Bigtable Command Line Tool (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "cbt-darwin-x86",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86"
-        ],
-        "operating_systems": [
-          "MACOSX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20220527165258,
-        "version_string": "0.12.0"
-      }
-    },
     {
       "data": {
         "checksum": "80ec77ae140c34b0f91e3ed4c0d5bf769259b9e154b1f3545552d9a962647514",
@@ -1793,10 +1722,10 @@
     },
     {
       "data": {
-        "checksum": "e962450b637827664094959571fd92c3680de863936bd481bd0a050f76ca91ba",
-        "contents_checksum": "faea617c17715c87017dfc880554c800fc1b1b4b64c2a97cd13e5da55ed2402f",
-        "size": 70115087,
-        "source": "components/google-cloud-sdk-cloud-firestore-emulator-20260717053915.tar.gz",
+        "checksum": "f92f5fc07cc2d7e1f1e11045ee2b3908d3401c45aaed2ea6bd50b0a9898b6f3b",
+        "contents_checksum": "021b0b4881ee715cbe27a55646d1f8230263262983837af611d3ffdb0aad34e6",
+        "size": 71927891,
+        "source": "components/google-cloud-sdk-cloud-firestore-emulator-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1814,8 +1743,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260717053915,
-        "version_string": "1.22.0"
+        "build_number": 20261030071842,
+        "version_string": "1.23.0"
       }
     },
     {
@@ -2566,10 +2495,10 @@
     },
     {
       "data": {
-        "checksum": "0485899fd0e2897d5eea2e868e4fc3babc3b8440f0435cd5d202cfe1a5b672a3",
-        "contents_checksum": "e5c634ef7547f14a0e7d5b2e736b89158b895b26d91e7b9fd8eb195dffc8d674",
-        "size": 30300472,
-        "source": "components/google-cloud-sdk-core-20261026202537.tar.gz",
+        "checksum": "2de2eb7c365cbeaa2410e92d1080234957b662458229d45af5371a5853d671e1",
+        "contents_checksum": "b5a73e801ebd88b8b8fd3caf05df464cfd58eb5bcc5d08b7050ed5c4bd135913",
+        "size": 30529491,
+        "source": "components/google-cloud-sdk-core-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2590,8 +2519,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "2026.10.26"
+        "build_number": 20261030071842,
+        "version_string": "2026.10.30"
       }
     },
     {
@@ -3418,10 +3347,10 @@
     },
     {
       "data": {
-        "checksum": "35639336bb7c63c6e97ddd508916893fb64d5c4ed44dc6e497a6269cdc08e4f0",
-        "contents_checksum": "8194e568717a5b9ef4aeb4f7cdd0444a5b64e1d5fe20776d2ae4d156999612b3",
-        "size": 7388934,
-        "source": "components/google-cloud-sdk-gcloud-deps-20261022194556.tar.gz",
+        "checksum": "cf73aa27751a2dcd7c749d78246c4c125122d7b4eb81e7b5c56ec000366119ee",
+        "contents_checksum": "2fd36b9216c296d3764a3ef785addd00be78dc8de3b75a5586bccc545ec26075",
+        "size": 7371513,
+        "source": "components/google-cloud-sdk-gcloud-deps-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3446,8 +3375,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "2026.10.22"
+        "build_number": 20261030071842,
+        "version_string": "2026.10.30"
       }
     },
     {
@@ -3695,6 +3624,69 @@
         "version_string": "2021.04.16"
       }
     },
+    {
+      "dependencies": [
+        "core",
+        "gcloud-go-linux-x86_64"
+      ],
+      "details": {
+        "description": "HIGHLY EXPERIMENTAL AND UNSUPPORTED. Early preview of a Go-based launcher for gcloud. Installing this component may cause gcloud, bq, gsutil, and component installs or updates to behave unexpectedly or stop working, and may require reinstalling the Google Cloud CLI to recover. Do not install unless directed to by the Google Cloud CLI team.",
+        "display_name": "gcloud-go launcher (EXPERIMENTAL: MAY RENDER GCLOUD NON-FUNCTIONAL)"
+      },
+      "gdu_only": false,
+      "id": "gcloud-go",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "LINUX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 0,
+        "version_string": "0.1.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "853ebda3a82d69514d72b48b4bcdc9929aecbc43aae3112f118c823718f957e0",
+        "contents_checksum": "8434a32a075a7fe81ebc696075fc662870d7a79416e55ac1b76abdea8334ec53",
+        "size": 14463300,
+        "source": "components/google-cloud-sdk-gcloud-go-linux-x86_64-20261030071842.tar.gz",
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
+      "id": "gcloud-go-linux-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "LINUX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20261030071842,
+        "version_string": "0.1.0"
+      }
+    },
     {
       "data": {
         "checksum": "039f0afb4c03c568fbf44064bf9b05d6995f16a480f8857a425272f4d7f0cc20",
@@ -3799,15 +3791,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.5.20"
+        "version_string": "0.5.21"
       }
     },
     {
       "data": {
-        "checksum": "beb9e6ce595ca4cec5504d7f6cf85ea5863cec3d89a618c6e5249ebe70f295cc",
-        "contents_checksum": "79179b02b45375e11e9fa8905bfaa7a130044eea320bc2f2bbf029a6fe4cfb1a",
-        "size": 3839192,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20261016073856.tar.gz",
+        "checksum": "d56c952f6e39707930cf14537351902ca9289299675ea8c0e1a77a0766e7c390",
+        "contents_checksum": "d515fbdde3ce56a24a55a9a9f8562616d15cb9b39e390b062550066ca5506a4d",
+        "size": 3845163,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3832,16 +3824,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "0.5.20"
+        "build_number": 20261030071842,
+        "version_string": "0.5.21"
       }
     },
     {
       "data": {
-        "checksum": "8f6f6a5d67717e018cd352374ea89bf0c29e7812403ee2ec15df3000fc366f29",
-        "contents_checksum": "c479186c37dcc386bb6f180daa8d97e6d9c6ef8919eb562ccd16db45da463b4f",
-        "size": 4203400,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20261016073856.tar.gz",
+        "checksum": "5ac7dbdfa9e3dd76523baeb0b897f80e67814107b9ce44546b1d590c27a632bc",
+        "contents_checksum": "c81140da84558c046e96acbd5f62a632289e56e1ac9e781b7591a8220aaada56",
+        "size": 4208144,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3866,16 +3858,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "0.5.20"
+        "build_number": 20261030071842,
+        "version_string": "0.5.21"
       }
     },
     {
       "data": {
-        "checksum": "9f53cf95d4bebfe313cd61741d75971b4cd34194fdf00780d754611d22a03528",
-        "contents_checksum": "c509600f37477652eb429632610d6e752e49176a5272632c47cdccebfe7bc745",
-        "size": 3701537,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20261016073856.tar.gz",
+        "checksum": "773ce0d886108cc47d19816449948b4187bc2b54bb26ec55729e2f34e3f45dcc",
+        "contents_checksum": "6440c9a73fcfb43fac63e730d7b1e97283a72dc22f618bdab761fff6240d2767",
+        "size": 3706614,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3900,16 +3892,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "0.5.20"
+        "build_number": 20261030071842,
+        "version_string": "0.5.21"
       }
     },
     {
       "data": {
-        "checksum": "489b5576d599a8c1800878207eef96c25120b70346c205067c41bc53d15f8480",
-        "contents_checksum": "cc9673daf2b3af8ff8c8e45f051384318fdaece3f03aa77a8e52b46333dedae2",
-        "size": 4005837,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20261016073856.tar.gz",
+        "checksum": "e7d0f52c9ab92b4010ad363f4707f53ec6d995ce49be67167e9df47ce2ecf005",
+        "contents_checksum": "8967e906be57b401044337da258842eff0e28715eb9370ec12d1e99621aad32d",
+        "size": 4011679,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3934,16 +3926,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "0.5.20"
+        "build_number": 20261030071842,
+        "version_string": "0.5.21"
       }
     },
     {
       "data": {
-        "checksum": "7ca2be31d6faa232b733cd3e91b98e182771516732d7230c19196b51cde7f823",
-        "contents_checksum": "1f67d1b3da03fb50d13d73f4f484e012475c05e2bb5ff5837ae2c2bda5ddd0cb",
-        "size": 4142085,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20261016073856.tar.gz",
+        "checksum": "b8d3bf3ebce3aff0146d85457146869ea66da7dc62d291e176cb88b6e73dd452",
+        "contents_checksum": "eef89cc09ac7b31df3433fc818a6567f6419493bb8c7a8b290ac87a8575e6a46",
+        "size": 4146699,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3968,16 +3960,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "0.5.20"
+        "build_number": 20261030071842,
+        "version_string": "0.5.21"
       }
     },
     {
       "data": {
-        "checksum": "36d28d35128851030272bb35520d4ed9d3c359bc0541f396b2c41c7f33e07f3d",
-        "contents_checksum": "d040e86e3fe4901210c34e264c40c1fdfa259e265e45035b6edba1e24528afdd",
-        "size": 4191995,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20261016073856.tar.gz",
+        "checksum": "903efa44badddef128aa4ca2749af4f175b8f39b0acbae8db0589f6e1d4a602c",
+        "contents_checksum": "f05827537098b9343c5e282a09e2bb874e5002ad307fa180070699bc8b0e106c",
+        "size": 4196799,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4002,16 +3994,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "0.5.20"
+        "build_number": 20261030071842,
+        "version_string": "0.5.21"
       }
     },
     {
       "data": {
-        "checksum": "acf9f4dae916d08f271305e38c106e74150eb090c5b3754a4775f738ab817f81",
-        "contents_checksum": "e98bb2e14cc8cb8fd65013113d5c030261fc4ba76268be64160b98327e64bad5",
-        "size": 4245265,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20261016073856.tar.gz",
+        "checksum": "476be98558b9731b13f74139dd5dd8e5969d2e61a4f2a892346a52a104e2633c",
+        "contents_checksum": "cb80c2f1ccad6eb01208885cb1135b6166c088985519cc6017f2b9794f8bece7",
+        "size": 4249071,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4036,8 +4028,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "0.5.20"
+        "build_number": 20261030071842,
+        "version_string": "0.5.21"
       }
     },
     {
@@ -5693,7 +5685,7 @@
         "checksum": "f135e5f6dd331d28f3ebf299208dbe1993838ad4f2d9d87cbde365a6b760c66c",
         "contents_checksum": "c4caf1dd1ca46b5fb9d759606c18619ffaafff9315db4037ade8b3b628f6312b",
         "size": 782,
-        "source": "components/google-cloud-sdk-preview-20261026202537.tar.gz",
+        "source": "components/google-cloud-sdk-preview-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5711,8 +5703,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "2026.10.26"
+        "build_number": 20261030071842,
+        "version_string": "2026.10.30"
       }
     },
     {
@@ -6958,10 +6950,10 @@
     },
     {
       "data": {
-        "checksum": "6d95493736a6724a2a50db205354c07fc2ee9572fc42c989870fa565a7f4127a",
-        "contents_checksum": "d39da449b3a84ff32b1736365ca598bf38daff166d0bb368b6a9368a6b76cd9e",
-        "size": 136397047,
-        "source": "components/google-cloud-sdk-tests-20261026202537.tar.gz",
+        "checksum": "e763013135c9fde94c55d392a4e6ddbc6e7a6ec6bd6f698a91a8a42dd740254a",
+        "contents_checksum": "05f4a326c44b13167f94ce8d10eee653f2ee58aec47416da985c732d97768da0",
+        "size": 137050913,
+        "source": "components/google-cloud-sdk-tests-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6979,8 +6971,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "2026.10.26"
+        "build_number": 20261030071842,
+        "version_string": "2026.10.30"
       }
     },
     {
@@ -7012,15 +7004,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.5"
+        "version_string": "1.0.6"
       }
     },
     {
       "data": {
-        "checksum": "c98d15e41aeb92669fd43129ac4819c0e278954f09211e784ee5c9dabc1471f4",
-        "contents_checksum": "ac01c9bc9df872c77d744d96d1054eb5bb85d428d9b5e8da1c0277b8540220fa",
-        "size": 9583693,
-        "source": "components/google-cloud-sdk-universal-maker-darwin-arm-20261002073740.tar.gz",
+        "checksum": "55c863af0bff5264fcb47749e9d92e6956f399c89f94b56160fd48bbaa356dbf",
+        "contents_checksum": "a7239ed77eddcc99b8c93f0308b85299cfa411ec417825f2bb3684d85aef7f9d",
+        "size": 4886316,
+        "source": "components/google-cloud-sdk-universal-maker-darwin-arm-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7045,16 +7037,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261002073740,
-        "version_string": "1.0.5"
+        "build_number": 20261030071842,
+        "version_string": "1.0.6"
       }
     },
     {
       "data": {
-        "checksum": "4a534c9aafdbc6f1f7a1b3c82d4ac120451445ed532bd71315671a777e74ab64",
-        "contents_checksum": "e1bb1be92dda57a46e02fa5812832a8cea7e48f61bb860e4e395a0fdc0127ed7",
-        "size": 10126501,
-        "source": "components/google-cloud-sdk-universal-maker-linux-x86_64-20261002073740.tar.gz",
+        "checksum": "ea950c6e8e2d7af4d0c7f85c726fa04f3919559bd2724346623d533126d8dec0",
+        "contents_checksum": "a442e16b9ddf4176adbb5e572b24ffa4a3e1d70ca92dc73e5f731c950aead45b",
+        "size": 9982511,
+        "source": "components/google-cloud-sdk-universal-maker-linux-x86_64-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7079,16 +7071,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261002073740,
-        "version_string": "1.0.5"
+        "build_number": 20261030071842,
+        "version_string": "1.0.6"
       }
     },
     {
       "data": {
-        "checksum": "d41e9a5693139f55134273319d820d6a00c8e6134da68320cfbe39bcc33b4a42",
-        "contents_checksum": "f75fab8127108a59fa770223f0b4d6a081eeadf3c584ce0bdf75b9db5dec7a1d",
-        "size": 10271944,
-        "source": "components/google-cloud-sdk-universal-maker-windows-x86_64-20261002073740.tar.gz",
+        "checksum": "55a23ca0f01526acbc4aab1f6b1cfbadade4b6f49941a9c3db2e02cf14406c35",
+        "contents_checksum": "0b99fe10a90b7054ea1054661ce0bc293b946771fedbbf064096cbaf08a26d14",
+        "size": 10138901,
+        "source": "components/google-cloud-sdk-universal-maker-windows-x86_64-20261030071842.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7113,8 +7105,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261002073740,
-        "version_string": "1.0.5"
+        "build_number": 20261030071842,
+        "version_string": "1.0.6"
       }
     }
   ],
@@ -7133,11 +7125,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20261026202537,
+  "revision": 20261030071842,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "591.0.0"
+  "version": "592.0.0"
 }
diff --git a/pkgs/by-name/go/google-cloud-sdk/data.nix b/pkgs/by-name/go/google-cloud-sdk/data.nix
index c17236de77fc..4b4cc24ccf25 100644
--- a/pkgs/by-name/go/google-cloud-sdk/data.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/data.nix
@@ -1,23 +1,23 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "591.0.0";
+  version = "592.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-591.0.0-linux-x86_64.tar.gz";
-      sha256 = "09drh6yg5lwsc44bj4mf1hihi83vwnbkgxra0cigyscanq3na9im";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-592.0.0-linux-x86_64.tar.gz";
+      sha256 = "0307xq0c40jyfwcpvg6jajrkkxxbyfawriszkccjb6ib0wf3lyii";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-591.0.0-linux-arm.tar.gz";
-      sha256 = "1jchgi1cyxnqvbmv7bjlxb7qa4i9fv195r2lrga8gvfwxz6sqj3d";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-592.0.0-linux-arm.tar.gz";
+      sha256 = "0wmcl59lgkkjhmcm694r6d8qr6nkj85s6k99n6b4qlzbgbpvpqfm";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-591.0.0-darwin-arm.tar.gz";
-      sha256 = "09jwi19dn39p9mh17r4zqiskqi97cw8jgdx3ka910a7301x2fljm";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-592.0.0-darwin-arm.tar.gz";
+      sha256 = "177zmnnjcw9q415c3m9wzd5py4rbkdz2jnbi8hf1zswb6127wsnh";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-591.0.0-linux-x86.tar.gz";
-      sha256 = "15wv63p9rxyzrkjn11b0a0gx1g8kxki5rih0hpjms1mm36fk2fjx";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-592.0.0-linux-x86.tar.gz";
+      sha256 = "1fsxldjp1bcdw36wl5dsimjm4yd7cgbfy0lkdinj0jq76wpzzbwx";
     };
   };
 }
