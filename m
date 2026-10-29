From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 583.0.0 -> 591.0.0
Date: Thu, 29 Oct 2026 21:07:48 +0000
Message-ID: <580677.patch.bfa7d9ec4c8d@nixpkgs.nixlore.dev>
In-Reply-To: <580677@nixpkgs.nixlore.dev>
References: <580677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580677/commits/bfa7d9ec4c8db5af5460b0f9de9752f4c2532f0a
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-cloud-sdk/components.json       | 2504 ++++++-----------
 pkgs/by-name/go/google-cloud-sdk/data.nix     |   18 +-
 2 files changed, 885 insertions(+), 1637 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.json b/pkgs/by-name/go/google-cloud-sdk/components.json
index e570c9e98592..0937874fa0bf 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.json
+++ b/pkgs/by-name/go/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "73eeb0b0222c8c72ce1cbba3c2ca787d7d89eabc5226463fd59a404f76280138",
         "contents_checksum": "a0096c5a5f0a315397d46a44d19b63f26bca1607a833260032e1efa03d44c9a7",
         "size": 761,
-        "source": "components/google-cloud-sdk-alpha-20260831161632.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2026.08.31"
+        "build_number": 20261026202537,
+        "version_string": "2026.10.26"
       }
     },
     {
@@ -266,15 +266,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.2.61"
+        "version_string": "0.2.62"
       }
     },
     {
       "data": {
-        "checksum": "3236bead35946095928ce8b2eb382aaa0df1e8b52360b6ed8cbf15afb11b926b",
-        "contents_checksum": "1369d75299c28ca61d73b19ffeff84ca9f7da6ea0bf052aef63643601d6e18fe",
-        "size": 83838201,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20260821073916.tar.gz",
+        "checksum": "1fa3f897a75eb1ec4d5c86c1492dcab486e3a2f51e19543c44b881674a77737b",
+        "contents_checksum": "88edbb4156193e0750f870f04e4e3a975d78b7851412b463c80ed37bc3f1059e",
+        "size": 84141225,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -299,16 +299,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.2.61"
+        "build_number": 20261002073740,
+        "version_string": "0.2.62"
       }
     },
     {
       "data": {
-        "checksum": "3fdcbb80c247d7f060f6acbe8ce122e7924776d3fabc4a0dc3063ffc3edc89f2",
-        "contents_checksum": "7666002b38a591c820dec170029dbc46646f6a8d58bef94d0a126242ee6df200",
-        "size": 88893495,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20260821073916.tar.gz",
+        "checksum": "0e776f745ea9bdd7200e483b350a22c6de9e1e8a60f623eb93e4207fbeb28d0b",
+        "contents_checksum": "d518cb2277454f04ef5b8cb1641effdec88ac6abd342e9a0d8c1357a9b3ced11",
+        "size": 89257673,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -333,16 +333,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.2.61"
+        "build_number": 20261002073740,
+        "version_string": "0.2.62"
       }
     },
     {
       "data": {
-        "checksum": "c224abfdb397bf87af4e80074ef35894e275b815b8bfa98bf667480677051d77",
-        "contents_checksum": "7666002b38a591c820dec170029dbc46646f6a8d58bef94d0a126242ee6df200",
-        "size": 88893498,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20260821073916.tar.gz",
+        "checksum": "ab3f30b7ea7c2fc1e6b006922aac2652c5b913f224318c35d769284e9a8628c9",
+        "contents_checksum": "d518cb2277454f04ef5b8cb1641effdec88ac6abd342e9a0d8c1357a9b3ced11",
+        "size": 89257676,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -367,16 +367,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.2.61"
+        "build_number": 20261002073740,
+        "version_string": "0.2.62"
       }
     },
     {
       "data": {
-        "checksum": "434bc14a9f1b50eeb6211961287a96695458e8d296c86a2cc5bb8be78b5ad204",
-        "contents_checksum": "683d016c7e33effdb67fd481bac31220b40200e04787ccd7c24bf358027231eb",
-        "size": 75240837,
-        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20260821073916.tar.gz",
+        "checksum": "3e3649ccd5e20989bf5bfef671debea9ee6e7bb52b0cdc177d3e25749cbbbfb1",
+        "contents_checksum": "15a8ce50907d4f8e27841dfad96f9bae4dea0dce009dd1052f0e3bd0624c60c4",
+        "size": 75525949,
+        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -401,16 +401,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.2.61"
+        "build_number": 20261002073740,
+        "version_string": "0.2.62"
       }
     },
     {
       "data": {
-        "checksum": "7506109dcc7033df68c2c41d70d252cf5e917b3d03d4a857c9a77efd786b0ae4",
-        "contents_checksum": "3fd8465ae13a4d99c0b149c451902b3c153ba0aa157e9769bee095b7a6a9c030",
-        "size": 76295903,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20260821073916.tar.gz",
+        "checksum": "330db40c231c29d85c3fe248dde05e5ebd57c36e298c3ffef0497b952df1483d",
+        "contents_checksum": "af346a067fe35c0c162bd1fd2653e254aab7b59ca0600c1055a49afa44eb39b7",
+        "size": 76584149,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -435,16 +435,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.2.61"
+        "build_number": 20261002073740,
+        "version_string": "0.2.62"
       }
     },
     {
       "data": {
-        "checksum": "08f24d0e94d989e606cd85f815055afbf343c5e6bd3048e30787d9f5d543e403",
-        "contents_checksum": "dbaa805d0aa64088fc434686f64d20b1661eab3de9d15dad19d9ae731eaeb5a8",
-        "size": 82002406,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20260821073916.tar.gz",
+        "checksum": "f795002467695f9f3d6bee6535f2e7565f7f1b4a329d732e7d2fb22c3ff0c8be",
+        "contents_checksum": "f14c8f81521e22a7d40fca018b1ed692fa03e6d04e70bd49189d31506bc141dd",
+        "size": 82360197,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -469,16 +469,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.2.61"
+        "build_number": 20261002073740,
+        "version_string": "0.2.62"
       }
     },
     {
       "data": {
-        "checksum": "6cbf30b746cc3795588f3e8773408b07cb05f9ee55e28ae14dd5dd9ef59ee8f6",
-        "contents_checksum": "e0c51b296ca2b9cf192986193a4c8362c0e2f905b37b203bab6b151e8c0b8765",
-        "size": 78607872,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20260821073916.tar.gz",
+        "checksum": "a1461ee19f478c5c720bc16ffcce962f55362e84e5c46f1b197e0b9c315643b4",
+        "contents_checksum": "0cf9419c8afcdde25e60995f39d52f4d5f8e6779b7557523477a578af76ccaa4",
+        "size": 78919883,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -503,16 +503,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.2.61"
+        "build_number": 20261002073740,
+        "version_string": "0.2.62"
       }
     },
     {
       "data": {
-        "checksum": "48aae3808a90d666ca2a6ea6a1f3d8a8da17aacadeefc87fb9071a044e42e176",
-        "contents_checksum": "9b7c89a688f2661f09c6a557c868069a5ff8a7b377377781b822e9468b83668a",
-        "size": 82708336,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20260821073916.tar.gz",
+        "checksum": "1301c8328c0a31500d02801d586cf6e918bec4067335f8613386f936cc9f916c",
+        "contents_checksum": "60504649699fc0098dbec6b8470bd165c13bac2f52fcf6060914754dd3c4fc46",
+        "size": 83067336,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -537,8 +537,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.2.61"
+        "build_number": 20261002073740,
+        "version_string": "0.2.62"
       }
     },
     {
@@ -832,222 +832,6 @@
         "version_string": "1.9.78"
       }
     },
-    {
-      "dependencies": [
-        "app-engine-grpc-darwin-x86_64",
-        "app-engine-grpc-linux-x86",
-        "app-engine-grpc-linux-x86_64",
-        "app-engine-grpc-windows-x86",
-        "app-engine-grpc-windows-x86_64",
-        "app-engine-python",
-        "core"
-      ],
-      "details": {
-        "description": "Provides the gRPC Python library for App Engine.",
-        "display_name": "gRPC Python library"
-      },
-      "gdu_only": false,
-      "id": "app-engine-grpc",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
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
-        "version_string": "1.70.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "967f4b5bb66156e34f9435f1a16a128e89236452d7260762816e0c4a2ecacbeb",
-        "contents_checksum": "ad7baf813f1222840ebc9906d05e28eabd9bd683a4aad10858c1a5f8011b7049",
-        "size": 260,
-        "source": "components/google-cloud-sdk-app-engine-grpc-darwin-x86_64-20250329020432.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "app-engine-grpc",
-        "app-engine-python",
-        "core"
-      ],
-      "details": {
-        "description": "Provides the gRPC Python library for App Engine.",
-        "display_name": "gRPC Python library (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "app-engine-grpc-darwin-x86_64",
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
-        "build_number": 20250329020432,
-        "version_string": "1.70.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "e208b70d5424fed71c31abbd898111d81f59bc35d6ceb884670bf100c331bcf9",
-        "contents_checksum": "0234ca0b138f35e454107b20e0c5e54567b5401b65b81db446d8ec7a3b12b8a2",
-        "size": 6237235,
-        "source": "components/google-cloud-sdk-app-engine-grpc-linux-x86-20250329020432.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "app-engine-grpc",
-        "app-engine-python",
-        "core"
-      ],
-      "details": {
-        "description": "Provides the gRPC Python library for App Engine.",
-        "display_name": "gRPC Python library (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "app-engine-grpc-linux-x86",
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
-        "build_number": 20250329020432,
-        "version_string": "1.70.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "30863d67b0e65da39b31d165e5d94196a8b14fd0a73eed04e7914e0b3773e661",
-        "contents_checksum": "e68afafc02d80034e5de3c3917acb594a3fb2c14d58bf9e804694aaaa8ccb265",
-        "size": 5850844,
-        "source": "components/google-cloud-sdk-app-engine-grpc-linux-x86_64-20250329020432.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "app-engine-grpc",
-        "app-engine-python",
-        "core"
-      ],
-      "details": {
-        "description": "Provides the gRPC Python library for App Engine.",
-        "display_name": "gRPC Python library (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "app-engine-grpc-linux-x86_64",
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
-        "build_number": 20250329020432,
-        "version_string": "1.70.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "e94ad609925a0e8765f4fef491b391abf283c135d2f8a40db8585c07a1a914dc",
-        "contents_checksum": "a0db11966fb56a70bdb50f0b4fb24193c05ca68eec0201500a27d9590bab7bbf",
-        "size": 3555803,
-        "source": "components/google-cloud-sdk-app-engine-grpc-windows-x86-20250329020432.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "app-engine-grpc",
-        "app-engine-python",
-        "core"
-      ],
-      "details": {
-        "description": "Provides the gRPC Python library for App Engine.",
-        "display_name": "gRPC Python library (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "app-engine-grpc-windows-x86",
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
-        "build_number": 20250329020432,
-        "version_string": "1.70.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "389ec799e4984da2645e593d75553066cc31489b1d935488e8f6d0f788e3a6f2",
-        "contents_checksum": "ea2b4ba3c02e8a353280175b18b7c2107260c8f62458b6e435b5fa05844b478a",
-        "size": 4245182,
-        "source": "components/google-cloud-sdk-app-engine-grpc-windows-x86_64-20250329020432.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "app-engine-grpc",
-        "app-engine-python",
-        "core"
-      ],
-      "details": {
-        "description": "Provides the gRPC Python library for App Engine.",
-        "display_name": "gRPC Python library (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "app-engine-grpc-windows-x86_64",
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
-        "build_number": 20250329020432,
-        "version_string": "1.70.0"
-      }
-    },
     {
       "data": {
         "checksum": "bf963fe2523245e8c9945baab9e133f9ee92d3ba1f9281ee3f752984f7e34b95",
@@ -1078,14 +862,13 @@
     },
     {
       "data": {
-        "checksum": "6d8724a89d15be30bc40fff4cee57dc2869de3ee4fa4624c2e7319937a20c42d",
-        "contents_checksum": "2a024a7d11c4cf9989f153928ff0977e82c46d002f09453cc6393c924d32e729",
-        "size": 4013786,
-        "source": "components/google-cloud-sdk-app-engine-python-20250822133333.tar.gz",
+        "checksum": "447df9630018ea520a530e05258da11078065439dc158399d66f369f7b21acbd",
+        "contents_checksum": "d53a523f621300a9bf9d878f334901941988a720214e0e497c072761a834cc5f",
+        "size": 4013240,
+        "source": "components/google-cloud-sdk-app-engine-python-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
-        "app-engine-grpc",
         "cloud-datastore-emulator",
         "core"
       ],
@@ -1101,8 +884,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "1.9.118"
+        "build_number": 20261022194556,
+        "version_string": "1.9.119"
       }
     },
     {
@@ -1138,7 +921,7 @@
         "checksum": "0034138f7ee8d13690dae0a1443a09ecbdae1e45497360c14dabd2c57a79c8a2",
         "contents_checksum": "eee82cd34806ce26487960b9cf1705786ccf975d34390b179f7b89307dc51044",
         "size": 758,
-        "source": "components/google-cloud-sdk-beta-20260831161632.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1156,8 +939,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2026.08.31"
+        "build_number": 20261026202537,
+        "version_string": "2026.10.26"
       }
     },
     {
@@ -1201,10 +984,10 @@
     },
     {
       "data": {
-        "checksum": "dbf7f469fcc231c5cb3b261c1b08c0c334c5a3f6d2685f62504dbec14ebe2d00",
-        "contents_checksum": "4dcffbe59a36b81519324b65179dbfad35ed6d043777eaad973378f307ebc715",
-        "size": 8717387,
-        "source": "components/google-cloud-sdk-bigtable-darwin-arm-20260831161632.tar.gz",
+        "checksum": "52fd214240997795c64c028ba9ae50de488f89a3b94a6e6926f89d6397cd1116",
+        "contents_checksum": "a956e48fdbfa2ad337e73877926de5eeca4e664e91ed5feadd3aa62b6e10ac9b",
+        "size": 8823697,
+        "source": "components/google-cloud-sdk-bigtable-darwin-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1230,7 +1013,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
+        "build_number": 20261016073856,
         "version_string": ""
       }
     },
@@ -1271,10 +1054,10 @@
     },
     {
       "data": {
-        "checksum": "c5f299cdc167bbb175d47eb7ca9eb1aed3506b98f069d92fd9c17978a58d883b",
-        "contents_checksum": "1282ee86b3e7531ebf159793f5e5e5ae97a93b607bec2418a1ee6af7ca56265c",
-        "size": 9214422,
-        "source": "components/google-cloud-sdk-bigtable-darwin-x86_64-20260831161632.tar.gz",
+        "checksum": "39f8d865f1e02704590d8b97a8db057f484f577d6a66c86709d309d07b991ce3",
+        "contents_checksum": "bd149c12b3846818eacf6d0f69f81f53da0dec5c36c55053c381eecefe974a10",
+        "size": 9330787,
+        "source": "components/google-cloud-sdk-bigtable-darwin-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1300,16 +1083,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
+        "build_number": 20261016073856,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "24630eb3a607729e0224ed7379dbc4a0fac17512a503896611312e07372163ac",
-        "contents_checksum": "4826701d1f2a63f8181ec0bb1af0a4129ba522f4c40ff3cd3455c7d824666c5d",
-        "size": 8204370,
-        "source": "components/google-cloud-sdk-bigtable-linux-arm-20260831161632.tar.gz",
+        "checksum": "1289cc50d978295f749966d41c4c6eea99f7c18a06ac9bb6dca1330d06a25058",
+        "contents_checksum": "67a859daa71c652b48ea908b6d8ad6d2fd70f7b0c76000254b60112c3f89de64",
+        "size": 8291677,
+        "source": "components/google-cloud-sdk-bigtable-linux-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1335,16 +1118,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
+        "build_number": 20261016073856,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "be96872c7c24ee8cc638f754404aa0e8ea1545a1a39f2ab5cbba21df4a3a5832",
-        "contents_checksum": "03e0659c06213c0fbe2d2588e59e88a341638a0a3c6ba98a76ae2e12a19f2f66",
-        "size": 8782606,
-        "source": "components/google-cloud-sdk-bigtable-linux-x86-20260831161632.tar.gz",
+        "checksum": "1a04d8041ffae04e2e57af18105d3c119f314a1ea0b4241b1d2849cf91dfe232",
+        "contents_checksum": "b68480b4f938596409ef354bcc46cb39a2db0b81356eabd4cf379085ca93cd27",
+        "size": 8762418,
+        "source": "components/google-cloud-sdk-bigtable-linux-x86-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1370,16 +1153,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
+        "build_number": 20261016073856,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "c323a75c852e661084baeae476f13b1684f13f2948578329d90aa5291266acf3",
-        "contents_checksum": "e6081c910796d7bf792561013f9789fc38dc666b9472ffc28a747d9b76333b55",
-        "size": 8879377,
-        "source": "components/google-cloud-sdk-bigtable-linux-x86_64-20260831161632.tar.gz",
+        "checksum": "04c551c3f54b71fd4cdb21db94ce506019f3a2fb5d0955b101ee0997d91afd69",
+        "contents_checksum": "5fe53c9b4833fbe08b236161155d1eaccdded5a9dde60dcf7334689410d39402",
+        "size": 8973274,
+        "source": "components/google-cloud-sdk-bigtable-linux-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1405,16 +1188,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
+        "build_number": 20261016073856,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "3b1b1f3cd83b37717dc137afddf272bac47598dc6ecbfa2bfe8fdd317c42817c",
-        "contents_checksum": "38b448e8877d12d4a0daad00cf735f643259d6c7a514625bd4f340db2c801240",
-        "size": 9006022,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86-20260831161632.tar.gz",
+        "checksum": "f2088f701af1d439c5f2bc81d357dc6c737359055d15a3b67b663a2ddff8da13",
+        "contents_checksum": "059fbdf05a8fea64294598cb9b7b98fc3747a94e5880fd3bc80328165505ca74",
+        "size": 8989929,
+        "source": "components/google-cloud-sdk-bigtable-windows-x86-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1440,16 +1223,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
+        "build_number": 20261016073856,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "3c943556dc457422b56bc150b0e5c23a933d227982694fbeb1dded51ae51e52d",
-        "contents_checksum": "8d365e454a26a0db62ec720c0e2d982506f8efbfa9888ba25c8edee41e083888",
-        "size": 9046464,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20260831161632.tar.gz",
+        "checksum": "96720c530380a608d911efc018b62ab2aa87bb2795630fa7571b642046d37c2b",
+        "contents_checksum": "68201141f5d7e8c2515fe0815ce3e5227345dd7f98ce59c5e19706ca158dd56b",
+        "size": 9135786,
+        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1475,16 +1258,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
+        "build_number": 20261016073856,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "5bbb4a3adc8d71a6a22fbcfba526a023cd3b52965fb2eb9d01be4338f5cdc773",
-        "contents_checksum": "15f8eab839d2241d8cd7bae1ec442e7ef7136dc5c728605490f157899134be9b",
-        "size": 2289917,
-        "source": "components/google-cloud-sdk-bq-20260831161632.tar.gz",
+        "checksum": "d5ccc1f3ae4173b02c043e901985b734e08bd86b8a639f77f7ddc6c043208539",
+        "contents_checksum": "82c275e7ee25ff15eeaa0722fc5e789606b7d51ea35b3cea8b639bb080be2763",
+        "size": 2267702,
+        "source": "components/google-cloud-sdk-bq-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1504,16 +1287,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2.1.38"
+        "build_number": 20261022194556,
+        "version_string": "2.1.41"
       }
     },
     {
       "data": {
-        "checksum": "486dab3213a61a8c8d2f8c0586149c4afc8c2cb9f89cf6f49877137437ca3456",
-        "contents_checksum": "104a67274ddf74e2bec15a1f0b863fa176107e1d2f094b1172146b5a0c24c736",
-        "size": 1948,
-        "source": "components/google-cloud-sdk-bq-nix-20260605120704.tar.gz",
+        "checksum": "dec862fd8652d2a15d454df818635cafc80aeb4fe8fb423c8ca7b0560b3d0a35",
+        "contents_checksum": "3dbab724a7738e9da530712fa2a53e340361285de4e02cef4766616d25e4f62d",
+        "size": 2071,
+        "source": "components/google-cloud-sdk-bq-nix-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1539,16 +1322,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260605120704,
-        "version_string": "2.1.32"
+        "build_number": 20261022194556,
+        "version_string": "2.1.41"
       }
     },
     {
       "data": {
-        "checksum": "d419933ade22893704ffbc068bc733e6b1b58181413bca9737f4227b25683a30",
-        "contents_checksum": "749db1f35502de7449ee1fd41693177f71769c89c396f9b7932045bd4274597c",
-        "size": 4030,
-        "source": "components/google-cloud-sdk-bq-win-20260605120704.tar.gz",
+        "checksum": "16320bad202fb313a2f14b6e6c51b2e83fa63c1a2adad6401dd08c9c0709b559",
+        "contents_checksum": "55a27980a8e64ca368fd1423e9f6b2a7fb99d3e2a8f500bf815497744ebebd9d",
+        "size": 4209,
+        "source": "components/google-cloud-sdk-bq-win-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1571,8 +1354,104 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260605120704,
-        "version_string": "2.1.32"
+        "build_number": 20261022194556,
+        "version_string": "2.1.41"
+      }
+    },
+    {
+      "data": {
+        "checksum": "4be4c5e75dc95730a0e262a7e9db36c9b1eedf178e2ad146b7e2345642b6cb79",
+        "contents_checksum": "a7d12bad5a2bd8bea58de1bf69691c021b4bbd86146d51179817f704be396139",
+        "size": 251195945,
+        "source": "components/google-cloud-sdk-bqms-20261026202537.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "bqms-nix",
+        "bqms-win",
+        "core"
+      ],
+      "details": {
+        "description": "Provides the bqms tool for BigQuery Migration Service extraction and validation.",
+        "display_name": "BigQuery Migration Service CLI"
+      },
+      "gdu_only": false,
+      "id": "bqms",
+      "is_configuration": false,
+      "is_hidden": false,
+      "is_required": false,
+      "platform": {},
+      "platform_required": false,
+      "version": {
+        "build_number": 20261026202537,
+        "version_string": "0.2.10"
+      }
+    },
+    {
+      "data": {
+        "checksum": "aeb7e4a4a0b5324b74c38a30b76cd610bffe3175dc91e96ef821092b8363a553",
+        "contents_checksum": "e6c2e05e7124bc2fbcf9dea4b732b5828d6e1391202dc6c93637a7bb2e980e97",
+        "size": 2066,
+        "source": "components/google-cloud-sdk-bqms-nix-20261026202537.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "bqms",
+        "core"
+      ],
+      "details": {
+        "description": "Provides the bqms tool for BigQuery Migration Service extraction and validation.",
+        "display_name": "BigQuery Migration Service CLI (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "bqms-nix",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "operating_systems": [
+          "CYGWIN",
+          "LINUX",
+          "MACOSX",
+          "MSYS"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20261026202537,
+        "version_string": "0.2.10"
+      }
+    },
+    {
+      "data": {
+        "checksum": "3d61c518910b64cd729f2e2a309cdef8104e51a807ba99d4ce3a9834cf0bd0d0",
+        "contents_checksum": "288d6064a2968881461620a66a8747a16bf8281a88b4f37c2b0ea4fe7c79c154",
+        "size": 3080,
+        "source": "components/google-cloud-sdk-bqms-win-20261026202537.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "bqms",
+        "core"
+      ],
+      "details": {
+        "description": "Provides the bqms tool for BigQuery Migration Service extraction and validation.",
+        "display_name": "BigQuery Migration Service CLI (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "bqms-win",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "operating_systems": [
+          "WINDOWS"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20261026202537,
+        "version_string": "0.2.10"
       }
     },
     {
@@ -1610,15 +1489,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.25.4"
+        "version_string": "1.25.7"
       }
     },
     {
       "data": {
-        "checksum": "d6b7eee546c9f44de0c02018144539ebb7b739934bd477efe4ce14061a6d1fb6",
-        "contents_checksum": "105a55d37d626676b5b1351d9432d41dbc2c13327b44a2e965d4dd9a093cd389",
-        "size": 22101844,
-        "source": "components/google-cloud-sdk-cbt-darwin-arm-20260814074256.tar.gz",
+        "checksum": "8cb40cdfa32164df0f28be2ed426b1b6b28c76c0aa57267f84ca22b28ac2d10a",
+        "contents_checksum": "9ef8b43a8f3a6cf016ac2b3e870ac0146cb029b7c35a2e6d62d2407188792d0a",
+        "size": 22935219,
+        "source": "components/google-cloud-sdk-cbt-darwin-arm-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1643,8 +1522,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "1.25.4"
+        "build_number": 20261026202537,
+        "version_string": "1.25.7"
       }
     },
     {
@@ -1683,10 +1562,10 @@
     },
     {
       "data": {
-        "checksum": "23ae91edc498b4e407ab529e1efa942870f32dac3923c1f830a41005b4fabfa9",
-        "contents_checksum": "dac40b2a5f61ce95a93fddc7495a483731c82e8c3e015854440f16aafc41f182",
-        "size": 23354874,
-        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20260814074256.tar.gz",
+        "checksum": "80ec77ae140c34b0f91e3ed4c0d5bf769259b9e154b1f3545552d9a962647514",
+        "contents_checksum": "d07c2df40519e5a00bd6da1cd03f99c80e9689eed25bf6b62428a093cfe9ac0c",
+        "size": 24190337,
+        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1711,16 +1590,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "1.25.4"
+        "build_number": 20261026202537,
+        "version_string": "1.25.7"
       }
     },
     {
       "data": {
-        "checksum": "e4ba5ebc32e9c3eff8de39374a7ed4f85138eca034a2fdc4ea662fc3383e32ec",
-        "contents_checksum": "db962cb6a3b04fe90c5552204c4db88f97c1ea13d8fd4bbbe610b453d8a32164",
-        "size": 20420640,
-        "source": "components/google-cloud-sdk-cbt-linux-arm-20260814074256.tar.gz",
+        "checksum": "5bc370b1f65fcccf9ae4e0e85095abc1f0c778cff99d77e1426d7b765d3bafd0",
+        "contents_checksum": "8088c4c5cab8628ce0522ff7b0b07598540ee66e866b119a81917c09ddef2fee",
+        "size": 21252063,
+        "source": "components/google-cloud-sdk-cbt-linux-arm-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1745,16 +1624,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "1.25.4"
+        "build_number": 20261026202537,
+        "version_string": "1.25.7"
       }
     },
     {
       "data": {
-        "checksum": "79d91403cb2018a35a017a9258faec0377336ce1248d04673b365f73ce8bcf47",
-        "contents_checksum": "bef43c1e95fb7b881037c853822efc198bccaee65bdbcaee9a27516b744c896c",
-        "size": 21141620,
-        "source": "components/google-cloud-sdk-cbt-linux-x86-20260814074256.tar.gz",
+        "checksum": "b479f94320eb2fb66185ccc830f1ac043ec343e7098ad659479643e81b49819d",
+        "contents_checksum": "9526c4e17e70345fefb719ded2c255a6590e0ac636c81bc8d7e25fd2201f3b68",
+        "size": 21956701,
+        "source": "components/google-cloud-sdk-cbt-linux-x86-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1779,16 +1658,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "1.25.4"
+        "build_number": 20261026202537,
+        "version_string": "1.25.7"
       }
     },
     {
       "data": {
-        "checksum": "bf72f5f6f2c8649594e45ea3c0a8578934e1b937d36a8ff89c1677169b4b3f22",
-        "contents_checksum": "c616e30c3986cce5e434a317bef33f2d4acf83328e1b04663fa09562ec0fffea",
-        "size": 22132663,
-        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20260814074256.tar.gz",
+        "checksum": "11ddae3e3c2b54a69fbce8087fb650dcf00d57722824b1aed079b93ce65ad23e",
+        "contents_checksum": "0b9c0f1ce98312a84f9f998867e62fdba119165d6b53a375a2c6ea2e1a3c6c1d",
+        "size": 23000244,
+        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1813,16 +1692,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "1.25.4"
+        "build_number": 20261026202537,
+        "version_string": "1.25.7"
       }
     },
     {
       "data": {
-        "checksum": "11f15c7b7f13b51cb1505451eae37215e40caad709c248f3eed7771d15b2b99a",
-        "contents_checksum": "839b6d9391827353c2469f0f12a38cc777bfd9a6c7661acfba1d1c66823e78c0",
-        "size": 21644226,
-        "source": "components/google-cloud-sdk-cbt-windows-x86-20260814074256.tar.gz",
+        "checksum": "52a4229da1dc42b5e9fcee193cde72571e5d4d411ae0f03b41e0bf7b779df8d0",
+        "contents_checksum": "987fdf74b94c7b7a9edfa12157399fe5c98467e34aa54f2e325e88f6986ddec4",
+        "size": 22488814,
+        "source": "components/google-cloud-sdk-cbt-windows-x86-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1847,16 +1726,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "1.25.4"
+        "build_number": 20261026202537,
+        "version_string": "1.25.7"
       }
     },
     {
       "data": {
-        "checksum": "1e682e75f4f4fe9c3f7ca1831ed63b24db8f29db26cff0a987bbceea22e2d373",
-        "contents_checksum": "61c764c9feec805d679d1c8d56abc36b9bdd6c9b90ea958ef0d4a167e73a5c0f",
-        "size": 22388510,
-        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20260814074256.tar.gz",
+        "checksum": "44574f7dfbaee93d723c77b6e41209e039c45e5dedc1a5e62571c2ee69f78c9a",
+        "contents_checksum": "0d208bab88eb75c4e070123a578eac448a3fb64f851808abc667477379137161",
+        "size": 23263637,
+        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1881,164 +1760,31 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "1.25.4"
+        "build_number": 20261026202537,
+        "version_string": "1.25.7"
       }
     },
     {
+      "data": {
+        "checksum": "8a04a91169264f831ef8ab01507b505579f9216c223d16f33429c39be5a16ce2",
+        "contents_checksum": "81f9bd9d6d2794a75ae60c33b0d74788608f9335d61c47caa5d4688cedadc9fa",
+        "size": 37925014,
+        "source": "components/google-cloud-sdk-cloud-datastore-emulator-20230707144938.tar.gz",
+        "type": "tar"
+      },
       "dependencies": [
-        "cloud-build-local-darwin-x86_64",
-        "cloud-build-local-linux-x86",
-        "cloud-build-local-linux-x86_64"
+        "core"
       ],
       "details": {
-        "description": "Provides cloud-build-local executable.  See https://github.com/GoogleCloudPlatform/cloud-build-local",
-        "display_name": "Google Cloud Build Local Builder"
+        "description": "Provides a local emulator of Cloud Datastore.",
+        "display_name": "Cloud Datastore Emulator"
       },
-      "gdu_only": true,
-      "id": "cloud-build-local",
+      "gdu_only": false,
+      "id": "cloud-datastore-emulator",
       "is_configuration": false,
-      "is_hidden": true,
+      "is_hidden": false,
       "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86",
-          "x86_64"
-        ],
-        "operating_systems": [
-          "LINUX",
-          "MACOSX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 0,
-        "version_string": "0.5.2"
-      }
-    },
-    {
-      "data": {
-        "checksum": "d96d493deac9ee5e6153072a3e8cc89e752be3b00aa3d23deded8656b0a46298",
-        "contents_checksum": "1f75c89816240cd2be9a6be6485f339e855c414aa329d9c263a10eb252371718",
-        "size": 6461890,
-        "source": "components/google-cloud-sdk-cloud-build-local-darwin-x86_64-20201023143012.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud-build-local"
-      ],
-      "details": {
-        "description": "Provides cloud-build-local executable.  See https://github.com/GoogleCloudPlatform/cloud-build-local",
-        "display_name": "Google Cloud Build Local Builder (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "cloud-build-local-darwin-x86_64",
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
-        "build_number": 20201023143012,
-        "version_string": "0.5.2"
-      }
-    },
-    {
-      "data": {
-        "checksum": "c61eb8ad5125db4f22c8eab4b76b92432e872842ca0df19ef7f38174cc964c14",
-        "contents_checksum": "e2a36220cdfb3043d711657e22228d597f8f937e7da0ab56cce168676ba9fa8f",
-        "size": 6346956,
-        "source": "components/google-cloud-sdk-cloud-build-local-linux-x86-20201023143012.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud-build-local"
-      ],
-      "details": {
-        "description": "Provides cloud-build-local executable.  See https://github.com/GoogleCloudPlatform/cloud-build-local",
-        "display_name": "Google Cloud Build Local Builder (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "cloud-build-local-linux-x86",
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
-        "build_number": 20201023143012,
-        "version_string": "0.5.2"
-      }
-    },
-    {
-      "data": {
-        "checksum": "3916fed470f06ee12e123781f1e11979d35e363556e64ec601a013f0973683e1",
-        "contents_checksum": "c6a30f889ddb1c00a78a68127b9c9b9d5196f345b5558389da1ab85f019e2503",
-        "size": 6591757,
-        "source": "components/google-cloud-sdk-cloud-build-local-linux-x86_64-20201023143012.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud-build-local"
-      ],
-      "details": {
-        "description": "Provides cloud-build-local executable.  See https://github.com/GoogleCloudPlatform/cloud-build-local",
-        "display_name": "Google Cloud Build Local Builder (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "cloud-build-local-linux-x86_64",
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
-        "build_number": 20201023143012,
-        "version_string": "0.5.2"
-      }
-    },
-    {
-      "data": {
-        "checksum": "8a04a91169264f831ef8ab01507b505579f9216c223d16f33429c39be5a16ce2",
-        "contents_checksum": "81f9bd9d6d2794a75ae60c33b0d74788608f9335d61c47caa5d4688cedadc9fa",
-        "size": 37925014,
-        "source": "components/google-cloud-sdk-cloud-datastore-emulator-20230707144938.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "core"
-      ],
-      "details": {
-        "description": "Provides a local emulator of Cloud Datastore.",
-        "display_name": "Cloud Datastore Emulator"
-      },
-      "gdu_only": false,
-      "id": "cloud-datastore-emulator",
-      "is_configuration": false,
-      "is_hidden": false,
-      "is_required": false,
-      "platform": {},
+      "platform": {},
       "platform_required": false,
       "version": {
         "build_number": 20230707144938,
@@ -2103,15 +1849,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.5.1"
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "0f763e2b027134a8419173bf732bf6cf5dcee06ad4c2dfe8670fc72df62ec14f",
-        "contents_checksum": "6cc474991b3a06a3cd50509530602df94f561a72862986d334799f7c17f55a8d",
-        "size": 11700100,
-        "source": "components/google-cloud-sdk-cloud-run-proxy-darwin-arm-20260109121340.tar.gz",
+        "checksum": "b759417c44f46f9231ddb31bc30f37f2b5a9e095ed3af9a86900db5dc565ad74",
+        "contents_checksum": "9f7d46d8d9854bda59472767a1b83fa4f2f68e08f940083522ad0940bff3485e",
+        "size": 12491253,
+        "source": "components/google-cloud-sdk-cloud-run-proxy-darwin-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2136,16 +1882,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260109121340,
-        "version_string": "0.5.1"
+        "build_number": 20261016073856,
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "7c352f7ec7d49ad455b4f4c787ab5457a8dd6f87f0d090ddfd075c4e52e3863e",
-        "contents_checksum": "44f70698742523002d2b987daa72df61222520e6379fcb3e58e4681dcfe8cfd2",
-        "size": 12268997,
-        "source": "components/google-cloud-sdk-cloud-run-proxy-darwin-x86_64-20260109121340.tar.gz",
+        "checksum": "9fbcf6d0505172b35fa24c88683186f6f85241c58be11b8e1611b3bbd293a863",
+        "contents_checksum": "56756c3efe2bcedb51b8235ef2f33823f6c3ea754476f5d7395c631400ce43c1",
+        "size": 13130075,
+        "source": "components/google-cloud-sdk-cloud-run-proxy-darwin-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2170,16 +1916,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260109121340,
-        "version_string": "0.5.1"
+        "build_number": 20261016073856,
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "2320f4ebd08f5941bd68a093b8734aca9c10ccf80aa5b871b9ede51a1ead20e2",
-        "contents_checksum": "f560ae97dd05ac1fc9c97722f0ebfdb18394831c1927296c91568e27cb77186c",
-        "size": 11024024,
-        "source": "components/google-cloud-sdk-cloud-run-proxy-linux-arm-20260109121340.tar.gz",
+        "checksum": "2ef2f56d468faa62b0708c12396ec01cc790b471bc2cdd91315a163c9e77ed61",
+        "contents_checksum": "b78a16643afe74b4b4d06cb7c69a2083f2cc21a50bf2f3b10f4679886610b692",
+        "size": 11886451,
+        "source": "components/google-cloud-sdk-cloud-run-proxy-linux-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2204,16 +1950,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260109121340,
-        "version_string": "0.5.1"
+        "build_number": 20261016073856,
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "ccd6b0e5c97b15c2eb6694589cf30b833beb021a5da20133512634b5f6f795a9",
-        "contents_checksum": "99d6154d2b12b79e43ec39f5cfcc2435c5a6ba1854e418c7c5240e5cda5bf8bb",
-        "size": 13392762,
-        "source": "components/google-cloud-sdk-cloud-run-proxy-linux-x86_64-20260109121340.tar.gz",
+        "checksum": "d04959f26b2da6d04d5bc37c15cc78d66874ec0bfdd5358a979d99a37d0ef1e6",
+        "contents_checksum": "a0233e8911854fe3cd69bba09fa1714991f14eafba0265320c6f1740fddbdd07",
+        "size": 14389149,
+        "source": "components/google-cloud-sdk-cloud-run-proxy-linux-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2238,16 +1984,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260109121340,
-        "version_string": "0.5.1"
+        "build_number": 20261016073856,
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "dffaee967e3064b8ebd6332f8f3597a0c4c99702b731907d0adff50236a18838",
-        "contents_checksum": "3b49e56dce1c71822c340bcc428c0ca1a3a99409558a05870b9521c427678f49",
-        "size": 12177446,
-        "source": "components/google-cloud-sdk-cloud-run-proxy-windows-x86_64-20260109121340.tar.gz",
+        "checksum": "0c179d8810a4cc57a1d1fa5ca7519e86eab3ba2713157b7da178f62df84b7d0d",
+        "contents_checksum": "7678f3004fb0c3e8d419798b87292cb62b0fbc1f420a76cb0995cdfc6e5ba288",
+        "size": 13156445,
+        "source": "components/google-cloud-sdk-cloud-run-proxy-windows-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2272,8 +2018,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260109121340,
-        "version_string": "0.5.1"
+        "build_number": 20261016073856,
+        "version_string": "0.5.2"
       }
     },
     {
@@ -2301,15 +2047,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.5.56"
+        "version_string": "1.5.59"
       }
     },
     {
       "data": {
-        "checksum": "2249fc658438d2434c1cf7f0e444107cfc24ce1b894bcdad3e8a7dc947fe62dd",
-        "contents_checksum": "517267de89b3f20d3fda91b1385f7b3b9a76d3920d9ad597edfb4d76749264ff",
-        "size": 52345394,
-        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20260807154943.tar.gz",
+        "checksum": "a6ab7bc309847794fbb466a06494dfaf75dae8077619ce7ae3aebda7ad2248bf",
+        "contents_checksum": "4a71d47d20612bb7cdb7722c21470aa91d4e64e42eff03406b6cf7cb641b0ab1",
+        "size": 52998137,
+        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2335,8 +2081,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260807154943,
-        "version_string": "1.5.56"
+        "build_number": 20261026202537,
+        "version_string": "1.5.59"
       }
     },
     {
@@ -2373,15 +2119,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.25.3"
+        "version_string": "2.26.3"
       }
     },
     {
       "data": {
-        "checksum": "5b7372c2ca981c55c83b948b35ac2872d31cc042f78516e8c922289d7b7535e9",
-        "contents_checksum": "f61e42009455af497ec31136fe5ca78f63feb6836614165d7e7e8b8f5c9e4ecd",
-        "size": 16375212,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20260831161632.tar.gz",
+        "checksum": "3c2ad94fadd80162c06b24eec73096dbd3e7c4e6260fbccfcc57af40b54081d9",
+        "contents_checksum": "c39875b98007d6966050e3dfb34d5c0317b8ad356d0b2d470a1cf2991623f0b8",
+        "size": 16483502,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2406,16 +2152,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2.25.3"
+        "build_number": 20261022194556,
+        "version_string": "2.26.3"
       }
     },
     {
       "data": {
-        "checksum": "75992afd2dfb821b0c83d4c23a70859f4c6da9dce3e9b73f45d2bc0107bc300f",
-        "contents_checksum": "cf99e99a2d9d29e481b83c9de960d1dbc2216f1c55657e4c8a9d8bc6a0a988c1",
-        "size": 17342758,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20260831161632.tar.gz",
+        "checksum": "3ad6eccfb573d141b3d7ee459c9102902938f5cdcf3d9bdd51d3c52f5dbbb8bd",
+        "contents_checksum": "9a2d51736705daee73ad3720521a4132c0db21b27b8e7fa378b2f83fc4de1dbb",
+        "size": 17436450,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2440,16 +2186,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2.25.3"
+        "build_number": 20261022194556,
+        "version_string": "2.26.3"
       }
     },
     {
       "data": {
-        "checksum": "bac8402871a0410640d3e0240b48660dd19d9bb17b8e6a4b2f51c162890b20eb",
-        "contents_checksum": "ea93198f892f987cb6064d1c6eb056113a595b1e709caafd5a832729bd7cf664",
-        "size": 15385243,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20260831161632.tar.gz",
+        "checksum": "8a1a9634a8ca9b3baa741e2b62214b31604868a1660809c6442acd7f634922ad",
+        "contents_checksum": "0289559e59b50c45b063d853663a4ae1eed1a264af9e2345ad752977b682553f",
+        "size": 15503579,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2474,16 +2220,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2.25.3"
+        "build_number": 20261022194556,
+        "version_string": "2.26.3"
       }
     },
     {
       "data": {
-        "checksum": "195ffb91fea718052fc2ccc220af9677077c894ac48b62484ecc5c37c7799d51",
-        "contents_checksum": "02bf2054cb997134cde4247330f657db5ed70d6392e1ca65b7fd7389c1cd8622",
-        "size": 16136676,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20260831161632.tar.gz",
+        "checksum": "a0428deb7a892742d720690e447ac2f3f463f6a7cf1a0c520a15960a9c782c7e",
+        "contents_checksum": "9f96d2c0a3c6b14dc2957768e584ca1970537c90bc297f2bbeccde4d901389bf",
+        "size": 16154844,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2508,16 +2254,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2.25.3"
+        "build_number": 20261022194556,
+        "version_string": "2.26.3"
       }
     },
     {
       "data": {
-        "checksum": "810be0c7b055416f8602bd2a074685b796a08b5e781991b44346ca0644473edd",
-        "contents_checksum": "b6f23c247f93c7f740f1c9ccc50af7a1d8e6867b528b39bc79dd6b33ef9468e2",
-        "size": 16725689,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20260831161632.tar.gz",
+        "checksum": "f8260ea0d1af5ee1f797322dd0b5ca45847c679cee3c4da99af9ec2953b88ee8",
+        "contents_checksum": "f5329c9084c60286731228626e4861a9c9ae4e436f45adc58690f1af772c7d0b",
+        "size": 16800214,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2542,16 +2288,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2.25.3"
+        "build_number": 20261022194556,
+        "version_string": "2.26.3"
       }
     },
     {
       "data": {
-        "checksum": "87b5e24e8b71708937c74953a32dd54f8b5a13d01716cf19fb6997616a41f5df",
-        "contents_checksum": "7d0f7c3a907612ca64b3319a272aadd9dd1f78c468952ddfbcf8870c79b6625b",
-        "size": 16190103,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20260831161632.tar.gz",
+        "checksum": "75ba529ace8a8224a450ebe1a4d8ffca5b95f9e566e11ee077af08d158c0b8fb",
+        "contents_checksum": "085573b85cbbfac3e0310c1cb9df94e64c664b329e63d7a26dee60e9904f744c",
+        "size": 16202988,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2576,16 +2322,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2.25.3"
+        "build_number": 20261022194556,
+        "version_string": "2.26.3"
       }
     },
     {
       "data": {
-        "checksum": "bac3d771f65d79ea68df50971c725972ebef774769c8e790847b4bfcf9967e37",
-        "contents_checksum": "76c1a78e68fd905b8c9a1b39be676dbba9fcff76c0a5f2b412b13ee9dfb55f61",
-        "size": 16589914,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20260831161632.tar.gz",
+        "checksum": "c2dddee6049e715bb7fea216f5585040362f4479b18a65bf9dc92c9d275ce212",
+        "contents_checksum": "f5cb1385340b128bf9ee1d8c6946a883452a2be270340667c9b96e5ebf1f5529",
+        "size": 16667343,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2610,8 +2356,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2.25.3"
+        "build_number": 20261022194556,
+        "version_string": "2.26.3"
       }
     },
     {
@@ -2820,10 +2566,10 @@
     },
     {
       "data": {
-        "checksum": "cecc5d244c10e3bc8ef7449937569c40339b90686b902fd48b4afc6f47ebfeb3",
-        "contents_checksum": "59d359b40a48baa6cca2a73bf8b559fedc0bea5f1225176e240116e49012a6aa",
-        "size": 28301390,
-        "source": "components/google-cloud-sdk-core-20260831161632.tar.gz",
+        "checksum": "0485899fd0e2897d5eea2e868e4fc3babc3b8440f0435cd5d202cfe1a5b672a3",
+        "contents_checksum": "e5c634ef7547f14a0e7d5b2e736b89158b895b26d91e7b9fd8eb195dffc8d674",
+        "size": 30300472,
+        "source": "components/google-cloud-sdk-core-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2844,16 +2590,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2026.08.31"
+        "build_number": 20261026202537,
+        "version_string": "2026.10.26"
       }
     },
     {
       "data": {
-        "checksum": "f67c8ec7e65f9b90025376da7b6a7ab4350d3b6425d5f8e5bbeb566ab518c807",
-        "contents_checksum": "f686accbc02cd4c3d05f8935ed1c691544ed6f4ab7b87250123776a3148130fe",
-        "size": 2342,
-        "source": "components/google-cloud-sdk-core-nix-20260605120704.tar.gz",
+        "checksum": "0e7d184def218336a3850e51d64b3f4d680fcbd8e075e63205ae78296d6884cc",
+        "contents_checksum": "7149ff1e5c3042ed6e9ae8c88c277143ab351f1b91ec3ea2e799ab40a614f2a7",
+        "size": 2472,
+        "source": "components/google-cloud-sdk-core-nix-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2880,8 +2626,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260605120704,
-        "version_string": "2026.06.05"
+        "build_number": 20261022194556,
+        "version_string": "2026.10.22"
       }
     },
     {
@@ -2919,12 +2665,10 @@
     },
     {
       "dependencies": [
-        "docker-credential-gcr-darwin-x86",
         "docker-credential-gcr-darwin-x86_64",
         "docker-credential-gcr-linux-arm",
         "docker-credential-gcr-linux-x86",
         "docker-credential-gcr-linux-x86_64",
-        "docker-credential-gcr-windows-x86",
         "docker-credential-gcr-windows-x86_64"
       ],
       "details": {
@@ -2954,40 +2698,6 @@
         "version_string": "1.5.0"
       }
     },
-    {
-      "data": {
-        "checksum": "42563a3d7d05e960b1fe05708b7923e01cc99ec2f9577041a4290e213c2c6c4c",
-        "contents_checksum": "19ab65926272397722708696135651d1f8f0b384d5f1f921b5936c8ab06da764",
-        "size": 1790467,
-        "source": "components/google-cloud-sdk-docker-credential-gcr-darwin-x86-20180618122334.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "docker-credential-gcr"
-      ],
-      "details": {
-        "description": "Provides docker-credential-gcr executable. See https://github.com/GoogleCloudPlatform/docker-credential-gcr",
-        "display_name": "Google Container Registry's Docker credential helper (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "docker-credential-gcr-darwin-x86",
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
-        "build_number": 20180618122334,
-        "version_string": "1.5.0"
-      }
-    },
     {
       "data": {
         "checksum": "ac6df1b36972a1160d93c493978e7ad3e061722300808ec10104d703a2dbf66f",
@@ -3124,40 +2834,6 @@
         "version_string": "1.5.0"
       }
     },
-    {
-      "data": {
-        "checksum": "234f4b1028ce46c205b6794f33542d51501645628959aef8739020ba63de913d",
-        "contents_checksum": "72c0ccc5ecd3191f0117633d15f9de18363a597d4f618d6feb1420356efeb3b0",
-        "size": 1748011,
-        "source": "components/google-cloud-sdk-docker-credential-gcr-windows-x86-20180618122334.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "docker-credential-gcr"
-      ],
-      "details": {
-        "description": "Provides docker-credential-gcr executable. See https://github.com/GoogleCloudPlatform/docker-credential-gcr",
-        "display_name": "Google Container Registry's Docker credential helper (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "docker-credential-gcr-windows-x86",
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
-        "build_number": 20180618122334,
-        "version_string": "1.5.0"
-      }
-    },
     {
       "data": {
         "checksum": "ee6e6b15ff38dd6b32bb55ea7d014715bb361ea3eba4efcaa0fb9db52d6d851b",
@@ -3222,15 +2898,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.3.20"
+        "version_string": "0.3.24"
       }
     },
     {
       "data": {
-        "checksum": "2f9947d3be36a47d3f690140111ca79c15391dbc670b120715693e0d5bcea0ed",
-        "contents_checksum": "1e67b289d8f07d3ff5ff3c90babc5ef72e6b3ccf3a18fac4a2d48c485d8b9500",
-        "size": 15337430,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-arm-20260807154943.tar.gz",
+        "checksum": "a7e0f504257d4cd29610d182aea385e4f7cbeacc67c7d678b6b0c53c560f6031",
+        "contents_checksum": "f71c29e40ff6c63b110752caa5016c5e0fa18fbd30cff8a6f27f4849a6ba00e7",
+        "size": 12812835,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-arm-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3255,16 +2931,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260807154943,
-        "version_string": "0.3.20"
+        "build_number": 20261022194556,
+        "version_string": "0.3.24"
       }
     },
     {
       "data": {
-        "checksum": "fa41da2478182e5b9f8f3b2679a3c65f8952eaaa8626b27d0727996b0f54dab0",
-        "contents_checksum": "f6d226c963d112a3e5a186d3fa2377cf9274c510cc1b9ec19393e841ea0fa13d",
-        "size": 16296666,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-x86_64-20260807154943.tar.gz",
+        "checksum": "59122d499ac1e2c0e341415848d9c5047fee106a74c94d420f3ad02d7a0d5ce8",
+        "contents_checksum": "36b87393f42ecb28b016f5557168e147af4ce8784d337c21870578aa0d5fc1c0",
+        "size": 14010157,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-x86_64-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3289,16 +2965,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260807154943,
-        "version_string": "0.3.20"
+        "build_number": 20261022194556,
+        "version_string": "0.3.24"
       }
     },
     {
       "data": {
-        "checksum": "e346f92235ea867e1e1a2f7ef8ef2b9907f0e7e2a35dbcfc87b7eba6c908c5b0",
-        "contents_checksum": "68e57165e4453f13810109a554115feee1ab925b4481ce383fd5f85dac31a9ce",
-        "size": 18436193,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-linux-x86_64-20260807154943.tar.gz",
+        "checksum": "187c3c05e1dfc4a8f560dde086cde876d0483529fec791452886bebb021bc75e",
+        "contents_checksum": "6869a0bc4df5251fbfea3a0d8758fcbe8e6478d6f3a21d853769deacb8432c5d",
+        "size": 15028419,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-linux-x86_64-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3323,16 +2999,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260807154943,
-        "version_string": "0.3.20"
+        "build_number": 20261022194556,
+        "version_string": "0.3.24"
       }
     },
     {
       "data": {
-        "checksum": "b267dff0f17e28deffd96db80a6e844533c296f41092e45409e5192814ea000e",
-        "contents_checksum": "14bcdfa9a15b2fad5ee3d70439c5ff6b528f3f1fd5f1f2288f9373d3fc1103eb",
-        "size": 13416970,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-windows-x86_64-20260807154943.tar.gz",
+        "checksum": "8a6c3df44924cc02b15c78a801020b134d2c6bd6328189d5e6694cd487d64052",
+        "contents_checksum": "70a4f9570b6f03b6714b89b9a51c633fc9b7f7f8a220bb010a6e9a496a039e53",
+        "size": 13395390,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-windows-x86_64-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3357,8 +3033,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260807154943,
-        "version_string": "0.3.20"
+        "build_number": 20261022194556,
+        "version_string": "0.3.24"
       }
     },
     {
@@ -3434,10 +3110,10 @@
     },
     {
       "data": {
-        "checksum": "fb8009bf21d4d6899976b2dd00b2044dff4e12189b0db8b322069bb06532e443",
-        "contents_checksum": "652df4604de3e03a9ccde3b6c898e4d9dfdd872e9db188a1320d444c45a8706a",
-        "size": 1560315,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20260821073916.tar.gz",
+        "checksum": "e26abbb067a73858fd55d2d04fd961663118ddf07d849cd86aefea9a0844025a",
+        "contents_checksum": "e35ddb10ffdec4b287b5e5179a2c453adfe765981db96d3b4177adbd764adf6e",
+        "size": 1549730,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3462,16 +3138,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
+        "build_number": 20261016073856,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "87995681c3848455dd98c4fc3356874e5e57dbe7ee7cbcdbbb6abc44c7361334",
-        "contents_checksum": "f9d07dde64edac972070a8284aa3fcec601b03949b416dd8d9d1299b29fea94c",
-        "size": 1652388,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20260821073916.tar.gz",
+        "checksum": "38866019839f6318915196403563db8450c76544188a33cacd81c31ede2bdd03",
+        "contents_checksum": "fd1de5f409c29a5fd73348dea6a3462a1f3068ec968ec17d3feaa44d63dcb3c8",
+        "size": 1644781,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3496,16 +3172,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
+        "build_number": 20261016073856,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "bdd1353cb1f1571321b331586b5ad6abae21be0cd1955b6b70a62f2d090eaded",
-        "contents_checksum": "1bc4f85d086fb1b59a91bdfe233a2f3eba0bb56c26b26a01c57b225881d0f988",
-        "size": 1489387,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20260821073916.tar.gz",
+        "checksum": "9fe0d1fe2ca0e8f04a73421faadbe6b5b890d4b6584660d73660f9448caf033e",
+        "contents_checksum": "6a8eafe65ba1c85fafb34b8399043db74bc096613a8571da35832c809e6b6cca",
+        "size": 1488265,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3530,16 +3206,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
+        "build_number": 20261016073856,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "b7a9e5c1a70c8b6ee84d657ec163f41138488f42aaf7c3cd846caf7ebc62e924",
-        "contents_checksum": "70df5c9abc6fa4acc812dbdf4d316d63ec0a8ee7cb7f979527cceaab8cc4320f",
-        "size": 1533945,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20260821073916.tar.gz",
+        "checksum": "0ed416948851714c80d8e4d22c829df6b3eedeaf0e916fb9f55852be61fa0475",
+        "contents_checksum": "3a363914e9f5360071b0da4c56c2e9f7771eeea48390371bb000b14f5a2e5c08",
+        "size": 1523798,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3564,16 +3240,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
+        "build_number": 20261016073856,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "bbc5a0a1f93eec8996f166c7b014f63cf192ea17bd0fc55aa325e52d543a6a81",
-        "contents_checksum": "6c5c0f220944d4fea32eda27e9a836b7d6074b13ae40607cf380500744a3189d",
-        "size": 1610557,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20260821073916.tar.gz",
+        "checksum": "09ff51e9c02740f21b0b3d0943a83d007e46273e0c6a4590cdb0aa874cd55018",
+        "contents_checksum": "cb6adda3388f3fa109d1b4170484cb37fef030cb74df84f330bbe9a6b7d1845b",
+        "size": 1612670,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3598,16 +3274,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
+        "build_number": 20261016073856,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "397d5aa18f494a72e0be971688fa9447a1741a85789272fbc1bd6540838ad7c3",
-        "contents_checksum": "f146d50af703994e90a45f3f54f1d1e8d2a6b853599025e86772dbdf7676a57e",
-        "size": 1552025,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20260821073916.tar.gz",
+        "checksum": "ad82e6df654f28dd6d3ed882c0262f144e2433794727447715a5f11176869ed9",
+        "contents_checksum": "98fcc84910b69ded81dff2b5a929d7083918895c3aba9b013aec6f526b44dcc1",
+        "size": 1600529,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3632,16 +3308,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
+        "build_number": 20261016073856,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "e0d4b76006b3447e2a8df74ed3ecb927a190e36fd11b0bb3d8e302fbf1ebd6b8",
-        "contents_checksum": "3aebe4429ce131033fd2f626101e377e01e8aee6e8ce4a2f68a522866d53ad95",
-        "size": 1618955,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20260821073916.tar.gz",
+        "checksum": "2a466679321595b7479c29cf67ff74c6beabf918dbce11a927d01ab5290439fb",
+        "contents_checksum": "bee3b526ff51d068d3a89e29c6153b6ade45914ccd3b0586578aa0d74e4d7ef4",
+        "size": 1667293,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3666,7 +3342,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
+        "build_number": 20261016073856,
         "version_string": "1.0.0"
       }
     },
@@ -3742,10 +3418,10 @@
     },
     {
       "data": {
-        "checksum": "70ffbfc9fe7744afb02bf7f133643e99fdf152bdfe9e7bef4338423cebbde885",
-        "contents_checksum": "cf73948612660f4ecf269ac56eac32645ef17bc40abbbb250c168ca20c43badc",
-        "size": 7099617,
-        "source": "components/google-cloud-sdk-gcloud-deps-20260821073916.tar.gz",
+        "checksum": "35639336bb7c63c6e97ddd508916893fb64d5c4ed44dc6e497a6269cdc08e4f0",
+        "contents_checksum": "8194e568717a5b9ef4aeb4f7cdd0444a5b64e1d5fe20776d2ae4d156999612b3",
+        "size": 7388934,
+        "source": "components/google-cloud-sdk-gcloud-deps-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3770,8 +3446,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "2026.08.21"
+        "build_number": 20261022194556,
+        "version_string": "2026.10.22"
       }
     },
     {
@@ -4054,69 +3730,6 @@
         "version_string": "2026.07.10"
       }
     },
-    {
-      "dependencies": [
-        "core",
-        "gcloud-man-pages-nix"
-      ],
-      "details": {
-        "description": "Man pages for gcloud commands.",
-        "display_name": "Man pages"
-      },
-      "gdu_only": false,
-      "id": "gcloud-man-pages",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "operating_systems": [
-          "CYGWIN",
-          "LINUX",
-          "MACOSX",
-          "MSYS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 0,
-        "version_string": ""
-      }
-    },
-    {
-      "data": {
-        "checksum": "fc8394e7621d77cda1be7027f9074a223386f860e7460cfde4414dc280e59827",
-        "contents_checksum": "47a8e084e087ed6200dd3ed2e3c16ea359a66125f0628c2df4ec05e11bf5d83b",
-        "size": 10651138,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20260831161632.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "core",
-        "gcloud-man-pages"
-      ],
-      "details": {
-        "description": "Man pages for gcloud commands.",
-        "display_name": "Man pages (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "gcloud-man-pages-nix",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "operating_systems": [
-          "CYGWIN",
-          "LINUX",
-          "MACOSX",
-          "MSYS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20260831161632,
-        "version_string": ""
-      }
-    },
     {
       "data": {
         "checksum": "2fa42522e8fea44bc7461acaa9238e8982e9e93fb490ec25d48028e3b3f4a0de",
@@ -4186,15 +3799,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.5.19"
+        "version_string": "0.5.20"
       }
     },
     {
       "data": {
-        "checksum": "9ac30d463366586eaa3abd717d0af36fc3347975dfd2eddd314563ff716c8100",
-        "contents_checksum": "34d569d21d8d58767f36d91666de5a0b679880471459b26cd8e6b57fa32ade71",
-        "size": 3634961,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20260821073916.tar.gz",
+        "checksum": "beb9e6ce595ca4cec5504d7f6cf85ea5863cec3d89a618c6e5249ebe70f295cc",
+        "contents_checksum": "79179b02b45375e11e9fa8905bfaa7a130044eea320bc2f2bbf029a6fe4cfb1a",
+        "size": 3839192,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4219,16 +3832,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.5.19"
+        "build_number": 20261016073856,
+        "version_string": "0.5.20"
       }
     },
     {
       "data": {
-        "checksum": "b171a01f4c3b11fb0dc38346233ae2eb06bd97e8e11196389355911b9b2daef5",
-        "contents_checksum": "984d3f432fb2d6015562736230be3f1c4f82e75956aefe236606cb71fc708135",
-        "size": 3967383,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20260821073916.tar.gz",
+        "checksum": "8f6f6a5d67717e018cd352374ea89bf0c29e7812403ee2ec15df3000fc366f29",
+        "contents_checksum": "c479186c37dcc386bb6f180daa8d97e6d9c6ef8919eb562ccd16db45da463b4f",
+        "size": 4203400,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4253,16 +3866,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.5.19"
+        "build_number": 20261016073856,
+        "version_string": "0.5.20"
       }
     },
     {
       "data": {
-        "checksum": "711271844e29bb4522a72e937c34e22848267cb536899a2c54ab6c8d18a4c5f5",
-        "contents_checksum": "a1a502f8beb485aa8cda1951f3957befbfdb5087d03714873772ccb4c5224d27",
-        "size": 3509379,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20260821073916.tar.gz",
+        "checksum": "9f53cf95d4bebfe313cd61741d75971b4cd34194fdf00780d754611d22a03528",
+        "contents_checksum": "c509600f37477652eb429632610d6e752e49176a5272632c47cdccebfe7bc745",
+        "size": 3701537,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4287,16 +3900,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.5.19"
+        "build_number": 20261016073856,
+        "version_string": "0.5.20"
       }
     },
     {
       "data": {
-        "checksum": "0689ca3a1ef507fc63a845dd51e6e888b2140e0f51ca51d350380f8b5326d9c2",
-        "contents_checksum": "882621f20acbe008f8873ca4ce173064c11397d223fe4068f2f59ef828dddf7a",
-        "size": 3772780,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20260821073916.tar.gz",
+        "checksum": "489b5576d599a8c1800878207eef96c25120b70346c205067c41bc53d15f8480",
+        "contents_checksum": "cc9673daf2b3af8ff8c8e45f051384318fdaece3f03aa77a8e52b46333dedae2",
+        "size": 4005837,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4321,16 +3934,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.5.19"
+        "build_number": 20261016073856,
+        "version_string": "0.5.20"
       }
     },
     {
       "data": {
-        "checksum": "60e95ae569f22ff18266ce011541e97fee6c091450e131e9655a63876d9feee0",
-        "contents_checksum": "3f48f9ccb41e912f7f7778868de92d22c31e48d58eff1db865a62c0a94d60eb0",
-        "size": 3919544,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20260821073916.tar.gz",
+        "checksum": "7ca2be31d6faa232b733cd3e91b98e182771516732d7230c19196b51cde7f823",
+        "contents_checksum": "1f67d1b3da03fb50d13d73f4f484e012475c05e2bb5ff5837ae2c2bda5ddd0cb",
+        "size": 4142085,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4355,16 +3968,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.5.19"
+        "build_number": 20261016073856,
+        "version_string": "0.5.20"
       }
     },
     {
       "data": {
-        "checksum": "68e9c11389e49664c7cc897a2565ae80cfd586093de579d401abb55b9e61ba03",
-        "contents_checksum": "517e5cf41a4f113208881cecd986e0a8e8bcd8029b52721ac3e9c8c3b0718054",
-        "size": 3928633,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20260821073916.tar.gz",
+        "checksum": "36d28d35128851030272bb35520d4ed9d3c359bc0541f396b2c41c7f33e07f3d",
+        "contents_checksum": "d040e86e3fe4901210c34e264c40c1fdfa259e265e45035b6edba1e24528afdd",
+        "size": 4191995,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4389,321 +4002,153 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "0.5.19"
-      }
-    },
-    {
-      "data": {
-        "checksum": "7e5c9f59a3ba6c73bb60301546c03c7a2b4ce72c628d1b139e1eef67fa07f7fd",
-        "contents_checksum": "4ef6efe772e9674444d85faef69e58ebd56da2e62adcb61c45fbc5b231cff149",
-        "size": 4006229,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20260821073916.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "gke-gcloud-auth-plugin"
-      ],
-      "details": {
-        "description": "The auth plugin for Kubectl on GKE.",
-        "display_name": "gke-gcloud-auth-plugin (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "gke-gcloud-auth-plugin-windows-x86_64",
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
-        "build_number": 20260821073916,
-        "version_string": "0.5.19"
-      }
-    },
-    {
-      "data": {
-        "checksum": "7547324a1843fa88f7ac9f21692bc489e3c3390fd77d875bb225745111ae5cc9",
-        "contents_checksum": "0758ee8a4e3cf55fd39183f4f367252ded3685d2133d9a2b1bb9b7b5d6378e6e",
-        "size": 12967034,
-        "source": "components/google-cloud-sdk-gsutil-20260501041631.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "core",
-        "gsutil-nix",
-        "gsutil-win"
-      ],
-      "details": {
-        "description": "Provides the gsutil tool for interacting with Google Cloud Storage.",
-        "display_name": "Cloud Storage Command Line Tool"
-      },
-      "gdu_only": false,
-      "id": "gsutil",
-      "is_configuration": false,
-      "is_hidden": false,
-      "is_required": false,
-      "platform": {},
-      "platform_required": false,
-      "version": {
-        "build_number": 20260501041631,
-        "version_string": "5.37"
-      }
-    },
-    {
-      "data": {
-        "checksum": "769b910b3ca06ae2341e09fd6d45c386c56d36ce12ccf4daceac2ec23a5d430f",
-        "contents_checksum": "45f311d8e0b9394d3b55fc3b2b79537f2bb6264a42cc6874fc3952351e3c772e",
-        "size": 1963,
-        "source": "components/google-cloud-sdk-gsutil-nix-20260605120704.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "core",
-        "gsutil"
-      ],
-      "details": {
-        "description": "Provides the gsutil tool for interacting with Google Cloud Storage.",
-        "display_name": "Cloud Storage Command Line Tool (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "gsutil-nix",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "operating_systems": [
-          "CYGWIN",
-          "LINUX",
-          "MACOSX",
-          "MSYS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20260605120704,
-        "version_string": "5.37"
-      }
-    },
-    {
-      "data": {
-        "checksum": "669e1f5757438e12431b95135fd130fcfa328c89713961ed069ef4870df75862",
-        "contents_checksum": "9f2b92d57fe3314d11e4ecabbaf05f989444e1d2e633ff78af578432ff51fa47",
-        "size": 4085,
-        "source": "components/google-cloud-sdk-gsutil-win-20260605120704.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "core",
-        "gsutil"
-      ],
-      "details": {
-        "description": "Provides the gsutil tool for interacting with Google Cloud Storage.",
-        "display_name": "Cloud Storage Command Line Tool (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "gsutil-win",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20260605120704,
-        "version_string": "5.37"
-      }
-    },
-    {
-      "dependencies": [
-        "istioctl-darwin-arm",
-        "istioctl-darwin-x86_64",
-        "istioctl-linux-arm",
-        "istioctl-linux-x86_64"
-      ],
-      "details": {
-        "description": "Support tool for Cloud Service Mesh.",
-        "display_name": "istioctl"
-      },
-      "gdu_only": true,
-      "id": "istioctl",
-      "is_configuration": false,
-      "is_hidden": false,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "arm",
-          "x86_64"
-        ],
-        "operating_systems": [
-          "LINUX",
-          "MACOSX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 0,
-        "version_string": "1.20.8113"
+        "build_number": 20261016073856,
+        "version_string": "0.5.20"
       }
     },
     {
       "data": {
-        "checksum": "229e80de3a3f25f20a2109cf3d0292af585e427facc0d7c02c8a7cb994b85df8",
-        "contents_checksum": "730de44bcb691875b4f38d97873c6c99c3a2fdbcc5b8998ae25d0b30ad07c3ba",
-        "size": 27791218,
-        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20260821073916.tar.gz",
+        "checksum": "acf9f4dae916d08f271305e38c106e74150eb090c5b3754a4775f738ab817f81",
+        "contents_checksum": "e98bb2e14cc8cb8fd65013113d5c030261fc4ba76268be64160b98327e64bad5",
+        "size": 4245265,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
-        "istioctl"
+        "gke-gcloud-auth-plugin"
       ],
       "details": {
-        "description": "Support tool for Cloud Service Mesh.",
-        "display_name": "istioctl (Platform Specific)"
+        "description": "The auth plugin for Kubectl on GKE.",
+        "display_name": "gke-gcloud-auth-plugin (Platform Specific)"
       },
-      "gdu_only": true,
-      "id": "istioctl-darwin-arm",
+      "gdu_only": false,
+      "id": "gke-gcloud-auth-plugin-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
       "platform": {
         "architectures": [
-          "arm"
+          "x86_64"
         ],
         "operating_systems": [
-          "MACOSX"
+          "WINDOWS"
         ]
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "1.20.8113"
+        "build_number": 20261016073856,
+        "version_string": "0.5.20"
       }
     },
     {
       "data": {
-        "checksum": "57e4bebb6156cab3e85e32eba04d1fc3480f52ded69130f2fe7759b007606daf",
-        "contents_checksum": "f7b03950102f72800e53d228ae0d873ff9c1723ab9f5eb421825b05e169fdbdb",
-        "size": 29847786,
-        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20260821073916.tar.gz",
+        "checksum": "281eb9ad6a74eae1266ddfabede10317d9d31015c49ca6632361268f72238a3d",
+        "contents_checksum": "07059becebb71a80da669e7a74d21c7989c89dce3b920a541e6bf233f1407a15",
+        "size": 12818389,
+        "source": "components/google-cloud-sdk-gsutil-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
-        "istioctl"
+        "core",
+        "gsutil-nix",
+        "gsutil-win"
       ],
       "details": {
-        "description": "Support tool for Cloud Service Mesh.",
-        "display_name": "istioctl (Platform Specific)"
+        "description": "Provides the gsutil tool for interacting with Google Cloud Storage.",
+        "display_name": "Cloud Storage Command Line Tool"
       },
-      "gdu_only": true,
-      "id": "istioctl-darwin-x86_64",
+      "gdu_only": false,
+      "id": "gsutil",
       "is_configuration": false,
-      "is_hidden": true,
+      "is_hidden": false,
       "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86_64"
-        ],
-        "operating_systems": [
-          "MACOSX"
-        ]
-      },
+      "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "1.20.8113"
+        "build_number": 20261022194556,
+        "version_string": "5.38"
       }
     },
     {
       "data": {
-        "checksum": "30b7be00ea4e73a0e8579e29d676e62764b5b49a606a1c8d8089c98c4adbc5e4",
-        "contents_checksum": "f60c21d5597c116a0bcd75b1c531860c59c66bb201b2e372367f65bebe349428",
-        "size": 25947962,
-        "source": "components/google-cloud-sdk-istioctl-linux-arm-20260821073916.tar.gz",
+        "checksum": "2e0a37e34f8347c64443b3da9efdc6e66ae5de391efde4ae263d0687284fc597",
+        "contents_checksum": "bcd4cdf646ab7b30c9ed51cf2635ede515130915ed677627cea9527d70a8d8a0",
+        "size": 2084,
+        "source": "components/google-cloud-sdk-gsutil-nix-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
-        "istioctl"
+        "core",
+        "gsutil"
       ],
       "details": {
-        "description": "Support tool for Cloud Service Mesh.",
-        "display_name": "istioctl (Platform Specific)"
+        "description": "Provides the gsutil tool for interacting with Google Cloud Storage.",
+        "display_name": "Cloud Storage Command Line Tool (Platform Specific)"
       },
-      "gdu_only": true,
-      "id": "istioctl-linux-arm",
+      "gdu_only": false,
+      "id": "gsutil-nix",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
       "platform": {
-        "architectures": [
-          "arm"
-        ],
         "operating_systems": [
-          "LINUX"
+          "CYGWIN",
+          "LINUX",
+          "MACOSX",
+          "MSYS"
         ]
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "1.20.8113"
+        "build_number": 20261022194556,
+        "version_string": "5.38"
       }
     },
     {
       "data": {
-        "checksum": "852a1cdc7a50b2c5c75c6951cbbb282da34a3cd56bfbad085d7f35c9f60bffa7",
-        "contents_checksum": "04ec7fac6583187bc77e9eb68e0c02f6ccb920e9d1fcc58e3c40e9c7dd89bcfd",
-        "size": 28793645,
-        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20260821073916.tar.gz",
+        "checksum": "b7ea963ed35733979953e49d512d1eb90338b99241a42e6f5f23124d251e0692",
+        "contents_checksum": "871185920b6823733ae3e8bade0de690886d755b50629e8a707d0357d415575d",
+        "size": 4264,
+        "source": "components/google-cloud-sdk-gsutil-win-20261022194556.tar.gz",
         "type": "tar"
       },
       "dependencies": [
-        "istioctl"
+        "core",
+        "gsutil"
       ],
       "details": {
-        "description": "Support tool for Cloud Service Mesh.",
-        "display_name": "istioctl (Platform Specific)"
+        "description": "Provides the gsutil tool for interacting with Google Cloud Storage.",
+        "display_name": "Cloud Storage Command Line Tool (Platform Specific)"
       },
-      "gdu_only": true,
-      "id": "istioctl-linux-x86_64",
+      "gdu_only": false,
+      "id": "gsutil-win",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
       "platform": {
-        "architectures": [
-          "x86_64"
-        ],
         "operating_systems": [
-          "LINUX"
+          "WINDOWS"
         ]
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "1.20.8113"
+        "build_number": 20261022194556,
+        "version_string": "5.38"
       }
     },
     {
       "dependencies": [
-        "kpt-darwin-arm",
-        "kpt-darwin-x86_64",
-        "kpt-linux-arm",
-        "kpt-linux-x86_64"
+        "istioctl-darwin-arm",
+        "istioctl-darwin-x86_64",
+        "istioctl-linux-arm",
+        "istioctl-linux-x86_64"
       ],
       "details": {
-        "description": "Kubernetes Platform Toolkit for packaging, customizing and applying Resource configuration.",
-        "display_name": "kpt"
+        "description": "Support tool for Cloud Service Mesh.",
+        "display_name": "istioctl"
       },
-      "gdu_only": false,
-      "id": "kpt",
+      "gdu_only": true,
+      "id": "istioctl",
       "is_configuration": false,
       "is_hidden": false,
       "is_required": false,
@@ -4720,26 +4165,26 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.0-beta.67"
+        "version_string": "1.20.8143"
       }
     },
     {
       "data": {
-        "checksum": "53d52a97d2e015641d0d8cd4342c91a55e4cf1375a71118bfd52e539766b297b",
-        "contents_checksum": "8cb7918d172a6bd8fae6327ab7bd39ff2f3c5e9d0d07fbf61447993a22343481",
-        "size": 16989201,
-        "source": "components/google-cloud-sdk-kpt-darwin-arm-20260731054104.tar.gz",
+        "checksum": "f949db4e5383932fe9dab6e6edea9763952d2473b7ea39795e0fdf08835bc906",
+        "contents_checksum": "c4d244f8ecc7ea3288292be690c5b8418e70744d7accf20eb853897fb1ab45ad",
+        "size": 28501766,
+        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
-        "kpt"
+        "istioctl"
       ],
       "details": {
-        "description": "Kubernetes Platform Toolkit for packaging, customizing and applying Resource configuration.",
-        "display_name": "kpt (Platform Specific)"
+        "description": "Support tool for Cloud Service Mesh.",
+        "display_name": "istioctl (Platform Specific)"
       },
-      "gdu_only": false,
-      "id": "kpt-darwin-arm",
+      "gdu_only": true,
+      "id": "istioctl-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
@@ -4753,27 +4198,27 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.0.0-beta.67"
+        "build_number": 20261016073856,
+        "version_string": "1.20.8143"
       }
     },
     {
       "data": {
-        "checksum": "d069bfe82f0d039677a8786aab00aee6e0291a63ad60f57dbd967ff97f64fed5",
-        "contents_checksum": "34e7f26f0d64f67bcd0a1e3674dda4b7179ed0c78860fd51cafa4f51a6f4b5d4",
-        "size": 18586737,
-        "source": "components/google-cloud-sdk-kpt-darwin-x86_64-20260731054104.tar.gz",
+        "checksum": "ac17dfaae8039e0d9ca0e157c6e3ef9d50a6de359f7aebddd3ba48410a55cfef",
+        "contents_checksum": "d9cd218eb74d1d69e69293edb8bb5e48dea1f90b79272ca47669e367cccf6963",
+        "size": 30660887,
+        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
-        "kpt"
+        "istioctl"
       ],
       "details": {
-        "description": "Kubernetes Platform Toolkit for packaging, customizing and applying Resource configuration.",
-        "display_name": "kpt (Platform Specific)"
+        "description": "Support tool for Cloud Service Mesh.",
+        "display_name": "istioctl (Platform Specific)"
       },
-      "gdu_only": false,
-      "id": "kpt-darwin-x86_64",
+      "gdu_only": true,
+      "id": "istioctl-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
@@ -4787,27 +4232,27 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.0.0-beta.67"
+        "build_number": 20261016073856,
+        "version_string": "1.20.8143"
       }
     },
     {
       "data": {
-        "checksum": "0ad88b6a1facd02e09e876e7af86f28eb0636c1a670359896af4c8be43b48d5c",
-        "contents_checksum": "426e640260653cfe9762fe60c8e8a82c24e465e469efe2ff74bd69ba3d47fa74",
-        "size": 16208345,
-        "source": "components/google-cloud-sdk-kpt-linux-arm-20260731054104.tar.gz",
+        "checksum": "6d8b4286e348f0ea0512d9f037a8cc4e953e8df185c91b93a480dcae98e412f1",
+        "contents_checksum": "dba6d375cf55ac3c70582c2cba455a9c296dcfb29f9d88e002c55f3eca0c071b",
+        "size": 26614070,
+        "source": "components/google-cloud-sdk-istioctl-linux-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
-        "kpt"
+        "istioctl"
       ],
       "details": {
-        "description": "Kubernetes Platform Toolkit for packaging, customizing and applying Resource configuration.",
-        "display_name": "kpt (Platform Specific)"
+        "description": "Support tool for Cloud Service Mesh.",
+        "display_name": "istioctl (Platform Specific)"
       },
-      "gdu_only": false,
-      "id": "kpt-linux-arm",
+      "gdu_only": true,
+      "id": "istioctl-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
@@ -4821,27 +4266,27 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.0.0-beta.67"
+        "build_number": 20261016073856,
+        "version_string": "1.20.8143"
       }
     },
     {
       "data": {
-        "checksum": "dc0e5f94ec5d5e92e9db52b8ca139a0ca2e49e88171ee07f1f697bd20e926977",
-        "contents_checksum": "3cadf0e86f2b8af3e086b8c78cec8dbc019a2af18aae82fc0f51e79be8f6b031",
-        "size": 18266725,
-        "source": "components/google-cloud-sdk-kpt-linux-x86_64-20260731054104.tar.gz",
+        "checksum": "6520a9f8b2e7cd1e6d323bf859552f3ebdb2ac79be7f0b7682835bd45e092699",
+        "contents_checksum": "be43e494c1f175a54e616a660e2aecda9fb48d94b9955ea116042c0b610ae7d3",
+        "size": 29573225,
+        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
-        "kpt"
+        "istioctl"
       ],
       "details": {
-        "description": "Kubernetes Platform Toolkit for packaging, customizing and applying Resource configuration.",
-        "display_name": "kpt (Platform Specific)"
+        "description": "Support tool for Cloud Service Mesh.",
+        "display_name": "istioctl (Platform Specific)"
       },
-      "gdu_only": false,
-      "id": "kpt-linux-x86_64",
+      "gdu_only": true,
+      "id": "istioctl-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
@@ -4855,8 +4300,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "1.0.0-beta.67"
+        "build_number": 20261016073856,
+        "version_string": "1.20.8143"
       }
     },
     {
@@ -4895,10 +4340,10 @@
     },
     {
       "data": {
-        "checksum": "18e8fd3d3f5f601fdc935053635b041a65e8b46760f31c750366f95d664cba4f",
-        "contents_checksum": "e8d7ec3b112110a3eda7ed6d6da1da6b3a5758e521f1c9cb9b2be910d1178f9a",
-        "size": 114779325,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20260831161632.tar.gz",
+        "checksum": "e05bb8be693f350d66e37de854427f95bd719a2e722903f8e90978fade6b30d8",
+        "contents_checksum": "c5e0e2dba14c4636d7956cae86606e81a27e54f5722f26dd851b9da7bc7587b3",
+        "size": 131721572,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4924,16 +4369,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "1.35.7"
+        "build_number": 20261016073856,
+        "version_string": "1.35.9"
       }
     },
     {
       "data": {
-        "checksum": "048f24ee401999e5c2e6b04ecf07b469ab9cc7387936803c436e7f7824c55b5e",
-        "contents_checksum": "b3f21831e4c781e0898091b8360e55a2fdf5aabf2620ba172fce5c69d677ba3c",
-        "size": 125394742,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20260831161632.tar.gz",
+        "checksum": "2b63cbc5b986f13b3b1e935213db5b8d2cbc593398d57762186c0e52de9c43c7",
+        "contents_checksum": "a69d30969dc9f4c30081d1bcc582cb56a0d71503b3085c343a1c5c6ec1575531",
+        "size": 143927903,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4959,16 +4404,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "1.35.7"
+        "build_number": 20261016073856,
+        "version_string": "1.35.9"
       }
     },
     {
       "data": {
-        "checksum": "3b413f6b93778380430e24c36952303096ec0ccc45c7266e889106fcf7ffd441",
-        "contents_checksum": "0649f124cb14d2e8aa386edf878c735c347d1963a428019cfe19ee1aee96c3e1",
-        "size": 109223696,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20260831161632.tar.gz",
+        "checksum": "9cc359b10ab5dc1e82805e5674bafc63121df23ef27f396686101db8969c8950",
+        "contents_checksum": "72c4d75a3a6ee1b47a9496029530f1b5ef299bce6fd2486d7262c08a08826fb3",
+        "size": 125348998,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4994,16 +4439,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "1.35.7"
+        "build_number": 20261016073856,
+        "version_string": "1.35.9"
       }
     },
     {
       "data": {
-        "checksum": "b6fcb1ad869f67f814d6bf5e203f0a02ba81299ee646c283cfd5243b0365773c",
-        "contents_checksum": "eaaff7ab95cb32e3f99e4dbd70df0b1a98380802df8062254f9d01fd56c6fe90",
-        "size": 114702439,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20260831161632.tar.gz",
+        "checksum": "9c94226a84ce20105f19baa2994421d189c17b3ed4a2a74054ed2a23ebb3a322",
+        "contents_checksum": "2b78ac40bb442335d99c5ea43e26d90ecdea080b897f38df11a86c5ad42c3f5c",
+        "size": 131657055,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5029,16 +4474,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "1.35.7"
+        "build_number": 20261016073856,
+        "version_string": "1.35.9"
       }
     },
     {
       "data": {
-        "checksum": "8ea8c7827e9bacb1edf1627a7eab49fdb5c233db0ca9c04adf2b878824f21727",
-        "contents_checksum": "9af7c2a5d66d355dcd8c762334fc11d178d48b5eb06515754b00c655c025c9d1",
-        "size": 122990630,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20260831161632.tar.gz",
+        "checksum": "f4b90a395e6652a36fe8e24dc4e53445d578afbcee110e4aaa215f04f83b9c88",
+        "contents_checksum": "d201f8e964e49c2d1c6bbfc43d2cd0f575f4cd53b078c7c29a857650838050bf",
+        "size": 141164341,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5064,8 +4509,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "1.35.7"
+        "build_number": 20261016073856,
+        "version_string": "1.35.9"
       }
     },
     {
@@ -5274,10 +4719,10 @@
     },
     {
       "data": {
-        "checksum": "09e4f4f73d0720cbc5c21cbaab888a086dd19e73651671a4039aaf6687afd549",
-        "contents_checksum": "39bed62df7dadfe69d342352df23ee5fb65161bcbcdbc6a6783ce0d0effeb1d9",
-        "size": 120605224,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20260831161632.tar.gz",
+        "checksum": "f7bd4579fc408a69cad0aa378c4586207a7e09be95af8baec201407924c5391c",
+        "contents_checksum": "adf27ca9988e0b6391b15f2ef448a05487c77f4ed1b334a35103f09bb392eda7",
+        "size": 138454407,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5305,16 +4750,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "1.35.7"
+        "build_number": 20261016073856,
+        "version_string": "1.35.9"
       }
     },
     {
       "data": {
-        "checksum": "0670a72674f4d906ae5b4cfcf3eb0abd33612f695e6e1d60e953b1d0714b0de2",
-        "contents_checksum": "3d7324d57728424e08a3e258b26e188648cb417446562eb76b8c8ee687b1b411",
-        "size": 126249555,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20260831161632.tar.gz",
+        "checksum": "1960cc7b68e1497758c511409762f2633e05802ac714e7ce4cbd1e6513a90476",
+        "contents_checksum": "739977b9980295fb8ca59fe4cdecaecc798448de53d9cc1971b7307312fac66e",
+        "size": 144908998,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5342,176 +4787,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "1.35.7"
-      }
-    },
-    {
-      "dependencies": [
-        "kustomize-darwin-arm",
-        "kustomize-darwin-x86_64",
-        "kustomize-linux-arm",
-        "kustomize-linux-x86_64"
-      ],
-      "details": {
-        "description": "Provides kustomize executable.",
-        "display_name": "Kustomize"
-      },
-      "gdu_only": true,
-      "id": "kustomize",
-      "is_configuration": false,
-      "is_hidden": false,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "arm",
-          "x86_64"
-        ],
-        "operating_systems": [
-          "LINUX",
-          "MACOSX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 0,
-        "version_string": "5.7.1"
-      }
-    },
-    {
-      "data": {
-        "checksum": "1e9ad095d067780fea98f158b980d4b64bdc43dfdee87ac6fc1e4da85ddc3ebf",
-        "contents_checksum": "eae9f178e44c36e658c25c8f9438c89307d0d10f1f0a0d2696f741aa2f25dcc4",
-        "size": 5479468,
-        "source": "components/google-cloud-sdk-kustomize-darwin-arm-20260220152956.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "kustomize"
-      ],
-      "details": {
-        "description": "Provides kustomize executable.",
-        "display_name": "Kustomize (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "kustomize-darwin-arm",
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
-        "build_number": 20260220152956,
-        "version_string": "5.7.1"
-      }
-    },
-    {
-      "data": {
-        "checksum": "7ef0f3a2b446e330000f5bce60548be0d74d6412871000a58ed521e538e795e7",
-        "contents_checksum": "178b2185ba41496372b420b42e87cb794f343a0cc2b69120c60c9517edb4c526",
-        "size": 5857304,
-        "source": "components/google-cloud-sdk-kustomize-darwin-x86_64-20260220152956.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "kustomize"
-      ],
-      "details": {
-        "description": "Provides kustomize executable.",
-        "display_name": "Kustomize (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "kustomize-darwin-x86_64",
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
-        "build_number": 20260220152956,
-        "version_string": "5.7.1"
-      }
-    },
-    {
-      "data": {
-        "checksum": "e228d02a4f53966db47d53ddb0fd2217867a8a7b266ff04459860466883becc7",
-        "contents_checksum": "15de3788241898c37e1a6ab72504aad857fba04965f0f61389afdb669670a40f",
-        "size": 5269082,
-        "source": "components/google-cloud-sdk-kustomize-linux-arm-20260220152956.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "kustomize"
-      ],
-      "details": {
-        "description": "Provides kustomize executable.",
-        "display_name": "Kustomize (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "kustomize-linux-arm",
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
-        "build_number": 20260220152956,
-        "version_string": "5.7.1"
-      }
-    },
-    {
-      "data": {
-        "checksum": "160d019ff77201b7fb380bfb75286f896ba870f2e90d35b6d354623afb9c2efd",
-        "contents_checksum": "96909f1042c4c25a1aacea0b83952e0375779b9348233577730f8cb6c743b814",
-        "size": 5758288,
-        "source": "components/google-cloud-sdk-kustomize-linux-x86_64-20260220152956.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "kustomize"
-      ],
-      "details": {
-        "description": "Provides kustomize executable.",
-        "display_name": "Kustomize (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "kustomize-linux-x86_64",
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
-        "build_number": 20260220152956,
-        "version_string": "5.7.1"
+        "build_number": 20261016073856,
+        "version_string": "1.35.9"
       }
     },
     {
@@ -5543,15 +4820,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.6.3"
+        "version_string": "1.6.4"
       }
     },
     {
       "data": {
-        "checksum": "6d442c09341363e420964a19bff667a2c39a2c072ac0e7f840396eded7931b37",
-        "contents_checksum": "c8cbc203b4760a4dce9bddcc38d3829240b036bf53a01bfe7c6cd1ef141c854e",
-        "size": 38281209,
-        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20251107144733.tar.gz",
+        "checksum": "f0f4363d93c216124bc33d4e97db45cc58002cf0a834e4293721daa64727f988",
+        "contents_checksum": "547220d0d8d6d53c2f99d4034a25245b4f2bf1e7d2e45372840c7a340b644804",
+        "size": 37509669,
+        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5576,16 +4853,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20251107144733,
-        "version_string": "1.6.3"
+        "build_number": 20261002073740,
+        "version_string": "1.6.4"
       }
     },
     {
       "data": {
-        "checksum": "de3a771357298c0bc307e84bdf4f1f1a7ec79b6e5ea234de9c285230d317b3b5",
-        "contents_checksum": "eb469a5b04842829b377f31b8fff67d9897f5e6d54016c82311f2ac89be728f6",
-        "size": 41131680,
-        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20251107144733.tar.gz",
+        "checksum": "5530b5b8c0329530f4c7187ffe5b88646d01cb8446c25799935fe49d5c8de924",
+        "contents_checksum": "b5550819f00e2612c23c1be70b132684e6053c1d246b47c6afa469030422b5ac",
+        "size": 39137897,
+        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5610,16 +4887,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20251107144733,
-        "version_string": "1.6.3"
+        "build_number": 20261002073740,
+        "version_string": "1.6.4"
       }
     },
     {
       "data": {
-        "checksum": "10803632b465d6a4b25b28e6ef24870173a7e59ab86eaa5a1e9b5a296bebe91a",
-        "contents_checksum": "dae1b6cde7a74c352a625de77f4cef1e9480572a63b2c505ae85fd53aa04a83a",
-        "size": 42088076,
-        "source": "components/google-cloud-sdk-local-extract-linux-arm-20251107144733.tar.gz",
+        "checksum": "0be6772b88acb1e6d0889c5e2fc56e2b105a8f860886e482b8a890f84a240bde",
+        "contents_checksum": "896314e4525fd75ce2712a5ccd70007c079de29fb1e1f60d7366013d4033c767",
+        "size": 35859356,
+        "source": "components/google-cloud-sdk-local-extract-linux-arm-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5644,16 +4921,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20251107144733,
-        "version_string": "1.6.3"
+        "build_number": 20261002073740,
+        "version_string": "1.6.4"
       }
     },
     {
       "data": {
-        "checksum": "a5d128c952245f81423370bf208b9a843de880ebe528156aa39bb2395c80fb81",
-        "contents_checksum": "f0633b2e07eea792d0887871fe2d3aec521a7766b9cc24664e32a1bd268b0e98",
-        "size": 46020439,
-        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20251107144733.tar.gz",
+        "checksum": "3b17c100b1a2bc5335a43f74818b36db35e98148074047ddf6769a8f79e9c0b7",
+        "contents_checksum": "e8c3bec10b4c7836422bcca84ea3d65a67e68d334c114292a394d2e990d01b9b",
+        "size": 38741918,
+        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5678,8 +4955,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20251107144733,
-        "version_string": "1.6.3"
+        "build_number": 20261002073740,
+        "version_string": "1.6.4"
       }
     },
     {
@@ -5713,15 +4990,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.3.2"
+        "version_string": "0.3.3"
       }
     },
     {
       "data": {
-        "checksum": "34b8e2a9025d595687bf93612db49874c07c7a11f3e5de7130eab5ec69149d18",
-        "contents_checksum": "0311d2023385095d56513138ebc62651bd6c50fae0f03bff283b18991a424507",
-        "size": 17718439,
-        "source": "components/google-cloud-sdk-log-streaming-darwin-arm-20260123145558.tar.gz",
+        "checksum": "101289e73e001a8a7fe10bf0695b2182136d54297e676e5f7eebd18b6721a242",
+        "contents_checksum": "f8d4855eb8689d0162335219b414c84a8068db4e4e0f157698ec247f6278fd74",
+        "size": 18676846,
+        "source": "components/google-cloud-sdk-log-streaming-darwin-arm-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5746,16 +5023,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260123145558,
-        "version_string": "0.3.2"
+        "build_number": 20261026202537,
+        "version_string": "0.3.3"
       }
     },
     {
       "data": {
-        "checksum": "af3dedd3579c2f75788649de54468438484a593b1af5a61de98ffb2bf8f06014",
-        "contents_checksum": "86990eb27e6f0410891716343b004864d0654a3dee78ae0bd666a16cdb8de202",
-        "size": 18348977,
-        "source": "components/google-cloud-sdk-log-streaming-darwin-x86_64-20260123145558.tar.gz",
+        "checksum": "fb2549c948c0afb27c65f491464555e6265eb437d09e259ef45e57c667534faf",
+        "contents_checksum": "cfac4739ce14250aafbe6f557513725c0fe762e0d8b0c1db95b738e4fd838d38",
+        "size": 19375696,
+        "source": "components/google-cloud-sdk-log-streaming-darwin-x86_64-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5780,16 +5057,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260123145558,
-        "version_string": "0.3.2"
+        "build_number": 20261026202537,
+        "version_string": "0.3.3"
       }
     },
     {
       "data": {
-        "checksum": "7ec0c8e190c0adbc8dbed3594ebe1a9b21527de4258ed28ae101936b7058dfb1",
-        "contents_checksum": "bb9028fe0ee28165482d8c4d90b21aea73db080513c82427f2095728a8152295",
-        "size": 16730369,
-        "source": "components/google-cloud-sdk-log-streaming-linux-arm-20260123145558.tar.gz",
+        "checksum": "bd4e5122a3d8a45353efe7c31417fb4a25b645e21589a3e789709a0f8e1f1a6c",
+        "contents_checksum": "d219acb111cc2f437dd6db495e140165b67c4c9a5239373e07cea68516777b85",
+        "size": 17791959,
+        "source": "components/google-cloud-sdk-log-streaming-linux-arm-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5814,16 +5091,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260123145558,
-        "version_string": "0.3.2"
+        "build_number": 20261026202537,
+        "version_string": "0.3.3"
       }
     },
     {
       "data": {
-        "checksum": "ef7b5c28cdf250a7f19434e3ccb36d78ff03a8d45db666570440ac888cccba73",
-        "contents_checksum": "0c6f0268c809cde268da73a4f81767e1729560da371d0714d3f7770751b89634",
-        "size": 19640553,
-        "source": "components/google-cloud-sdk-log-streaming-linux-x86_64-20260123145558.tar.gz",
+        "checksum": "4c39005667e77fc060865f99246ae28b08e9d411a71de68c3f2cf4b8d1832add",
+        "contents_checksum": "684ab77bef118f6a8d9f9fe986562186194b5fc28ee5f13885271298d24a533c",
+        "size": 20834627,
+        "source": "components/google-cloud-sdk-log-streaming-linux-x86_64-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5848,16 +5125,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260123145558,
-        "version_string": "0.3.2"
+        "build_number": 20261026202537,
+        "version_string": "0.3.3"
       }
     },
     {
       "data": {
-        "checksum": "d94f824c8aa3ff17b55c9d136f03f31c83fdc10d4d8095d8bcb0e45300525d39",
-        "contents_checksum": "37093fa51ae1027dca94a18f2dd25856bf68f672fb5ab2637b0da316994ce4d4",
-        "size": 18840645,
-        "source": "components/google-cloud-sdk-log-streaming-windows-x86_64-20260123145558.tar.gz",
+        "checksum": "6f1d50b6e72d73f010ca1429ec264f089ab167556106205027fe03d93acc692a",
+        "contents_checksum": "b8b38895c0964bdebf5bbd085ca59f783b12ee2bbc3ccbaebaa7fbe24e88d4b2",
+        "size": 20222489,
+        "source": "components/google-cloud-sdk-log-streaming-windows-x86_64-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5882,35 +5159,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260123145558,
-        "version_string": "0.3.2"
-      }
-    },
-    {
-      "data": {
-        "checksum": "0c7d88c9fa9842b7f4cec0b040a7a17abeafb45821dffa99bbf2d6b93170a9c6",
-        "contents_checksum": "f2a2859d238b3ea7ed9656a063c598e3b5d00c87e996c92a6bdd9d8728828d5c",
-        "size": 401980356,
-        "source": "components/google-cloud-sdk-managed-flink-client-20241115154308.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "core"
-      ],
-      "details": {
-        "description": "Provides the Managed Flink Client.",
-        "display_name": "Managed Flink Client"
-      },
-      "gdu_only": false,
-      "id": "managed-flink-client",
-      "is_configuration": false,
-      "is_hidden": false,
-      "is_required": false,
-      "platform": {},
-      "platform_required": false,
-      "version": {
-        "build_number": 20241115154308,
-        "version_string": "0.5.2"
+        "build_number": 20261026202537,
+        "version_string": "0.3.3"
       }
     },
     {
@@ -5922,13 +5172,13 @@
         "minikube-windows-x86_64"
       ],
       "details": {
-        "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
-        "display_name": "Minikube"
+        "description": "(DEPRECATED) Provides minikube executable. See https://minikube.sigs.k8s.io/docs/start/",
+        "display_name": "Minikube (DEPRECATED)"
       },
       "gdu_only": false,
       "id": "minikube",
       "is_configuration": false,
-      "is_hidden": false,
+      "is_hidden": true,
       "is_required": false,
       "platform": {
         "architectures": [
@@ -5959,8 +5209,8 @@
         "minikube"
       ],
       "details": {
-        "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
-        "display_name": "Minikube (Platform Specific)"
+        "description": "(DEPRECATED) Provides minikube executable. See https://minikube.sigs.k8s.io/docs/start/",
+        "display_name": "Minikube (DEPRECATED) (Platform Specific)"
       },
       "gdu_only": false,
       "id": "minikube-darwin-arm",
@@ -5993,8 +5243,8 @@
         "minikube"
       ],
       "details": {
-        "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
-        "display_name": "Minikube (Platform Specific)"
+        "description": "(DEPRECATED) Provides minikube executable. See https://minikube.sigs.k8s.io/docs/start/",
+        "display_name": "Minikube (DEPRECATED) (Platform Specific)"
       },
       "gdu_only": false,
       "id": "minikube-darwin-x86_64",
@@ -6027,8 +5277,8 @@
         "minikube"
       ],
       "details": {
-        "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
-        "display_name": "Minikube (Platform Specific)"
+        "description": "(DEPRECATED) Provides minikube executable. See https://minikube.sigs.k8s.io/docs/start/",
+        "display_name": "Minikube (DEPRECATED) (Platform Specific)"
       },
       "gdu_only": false,
       "id": "minikube-linux-arm",
@@ -6061,8 +5311,8 @@
         "minikube"
       ],
       "details": {
-        "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
-        "display_name": "Minikube (Platform Specific)"
+        "description": "(DEPRECATED) Provides minikube executable. See https://minikube.sigs.k8s.io/docs/start/",
+        "display_name": "Minikube (DEPRECATED) (Platform Specific)"
       },
       "gdu_only": false,
       "id": "minikube-linux-x86_64",
@@ -6095,8 +5345,8 @@
         "minikube"
       ],
       "details": {
-        "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
-        "display_name": "Minikube (Platform Specific)"
+        "description": "(DEPRECATED) Provides minikube executable. See https://minikube.sigs.k8s.io/docs/start/",
+        "display_name": "Minikube (DEPRECATED) (Platform Specific)"
       },
       "gdu_only": false,
       "id": "minikube-windows-x86_64",
@@ -6143,15 +5393,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.25.0-rc.1"
+        "version_string": "1.25.1-rc.2"
       }
     },
     {
       "data": {
-        "checksum": "4968126be4f75366d7f38f68f2233db224fc61d98371ea7b056469d9193b25e2",
-        "contents_checksum": "3d30b140f2cf83f01ba9f189b030b7b43175384b795b6bf1cf6af4e963555589",
-        "size": 41221082,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20260831161632.tar.gz",
+        "checksum": "86ae6990e28d6bff95d5cdc4bf6b37fbcaa3f6be2bd58d54554b34184cb0658d",
+        "contents_checksum": "b4585a7ff35db0ce18c8ee143ab9a2ad8278a285cfebfdccf0cb099b08d96175",
+        "size": 37366728,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20261009074343.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6176,16 +5426,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "1.25.0-rc.1"
+        "build_number": 20261009074343,
+        "version_string": "1.25.1-rc.2"
       }
     },
     {
       "data": {
-        "checksum": "a3cdae37e42bb82b015535354b18520c055a32b53dcaa1fa7404737f182553b1",
-        "contents_checksum": "94280faec34701dc5629601f0729815e93b056ee0f48a83d183c11f5896470af",
-        "size": 39060268,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20260831161632.tar.gz",
+        "checksum": "c2fab66f9ee53223da66f44fcc055b9789804af7c8502939d002ef973a0d0f8f",
+        "contents_checksum": "9548fb9e1e24524c39397f61a2640083032e4076c5fa17a4d132384adea4d4ec",
+        "size": 35238591,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20261009074343.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6210,8 +5460,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "1.25.0-rc.1"
+        "build_number": 20261009074343,
+        "version_string": "1.25.1-rc.2"
       }
     },
     {
@@ -6420,8 +5670,6 @@
     },
     {
       "dependencies": [
-        "kpt",
-        "kustomize",
         "nomos"
       ],
       "details": {
@@ -6445,7 +5693,7 @@
         "checksum": "f135e5f6dd331d28f3ebf299208dbe1993838ad4f2d9d87cbde365a6b760c66c",
         "contents_checksum": "c4caf1dd1ca46b5fb9d759606c18619ffaafff9315db4037ade8b3b628f6312b",
         "size": 782,
-        "source": "components/google-cloud-sdk-preview-20260831161632.tar.gz",
+        "source": "components/google-cloud-sdk-preview-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6463,16 +5711,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2026.08.31"
+        "build_number": 20261026202537,
+        "version_string": "2026.10.26"
       }
     },
     {
       "data": {
-        "checksum": "4d88c9a67c3f34f2669e9461db0ca067d406f6240881e04d00840f2da3e1fe4e",
-        "contents_checksum": "cfe5515690b9e0638c597a6f1476f6b27a8095c9f6f2c887384420dd9b16d116",
-        "size": 53008490,
-        "source": "components/google-cloud-sdk-pubsub-emulator-20260814074256.tar.gz",
+        "checksum": "28f872a91407ff2a41e29fcf79567f9238322451ad4eb18fa541086ee9982fcf",
+        "contents_checksum": "915d8fc3c49be8562b018a7b9e7c9f11d932dac6b8e2eb729b9f4c230132c5a1",
+        "size": 53022061,
+        "source": "components/google-cloud-sdk-pubsub-emulator-20261009074343.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6490,8 +5738,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260814074256,
-        "version_string": "0.8.35"
+        "build_number": 20261009074343,
+        "version_string": "0.8.37"
       }
     },
     {
@@ -6528,15 +5776,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.1.15"
+        "version_string": "0.1.16"
       }
     },
     {
       "data": {
-        "checksum": "234eb2d67e5cf32f6162440598d4e3f6afc088004fbae4dbbd929e6cab28f41f",
-        "contents_checksum": "9089053ba5fc8006655204ada52fd2e0468f49740248c3fbae5dce5ef17f428b",
-        "size": 5426415,
-        "source": "components/google-cloud-sdk-run-compose-darwin-arm-20260403133411.tar.gz",
+        "checksum": "76b4e00f17f8b0ca8e201dd08d5c35e7cde3033e4d75adaf3d10628634826c2d",
+        "contents_checksum": "cfb22f13619660987fa627c995a57b876d4e7aed6c6c9a7e9486fb8b459a8e03",
+        "size": 6180268,
+        "source": "components/google-cloud-sdk-run-compose-darwin-arm-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6561,16 +5809,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260403133411,
-        "version_string": "0.1.15"
+        "build_number": 20261002073740,
+        "version_string": "0.1.16"
       }
     },
     {
       "data": {
-        "checksum": "dcb4d8ccb93747c36b09ab7dc47e9a9e7d8580f4c9b1a948b26345cb8785beaf",
-        "contents_checksum": "a1e26a64bfe7347d79fc11e6c3e28e1a41d13919e0778df39f8e4df9845de282",
-        "size": 5735121,
-        "source": "components/google-cloud-sdk-run-compose-darwin-x86_64-20260403133411.tar.gz",
+        "checksum": "87107ceaea15f22d92cffd4b7e9587cb566bdff74fadd7bc21bedb11e127494a",
+        "contents_checksum": "e5977e74777515c181d320c176df82828ec58ca24163da7ad5ec1f61ca9a1701",
+        "size": 6592183,
+        "source": "components/google-cloud-sdk-run-compose-darwin-x86_64-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6595,16 +5843,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260403133411,
-        "version_string": "0.1.15"
+        "build_number": 20261002073740,
+        "version_string": "0.1.16"
       }
     },
     {
       "data": {
-        "checksum": "082134bc4d5ee9479ebb9801075e10dfd5dd084f274bd7a0658843d7e645e79f",
-        "contents_checksum": "86f4f26a4af179e2690f68edbd0a30fcb4866a3bf349e2d50aa628d99a915cc9",
-        "size": 5191157,
-        "source": "components/google-cloud-sdk-run-compose-linux-arm-20260403133411.tar.gz",
+        "checksum": "79cecfe750733f45ff3d438b8ac9a7d8e3cb0aaefdc069a56ed08905f2f916e4",
+        "contents_checksum": "521b2c7600643ef53f55cbd2f4dc81eca5f96373a84ee15fd8d396c961c6c399",
+        "size": 5961489,
+        "source": "components/google-cloud-sdk-run-compose-linux-arm-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6629,16 +5877,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260403133411,
-        "version_string": "0.1.15"
+        "build_number": 20261002073740,
+        "version_string": "0.1.16"
       }
     },
     {
       "data": {
-        "checksum": "d75d5b20c4293bae42c795496d5fb7eee388938ecd13a568c845783be156882b",
-        "contents_checksum": "a9bacfd09bed5dc1568c6891f7da6f6676647cb2df35a3256e43d07cb6f8ee18",
-        "size": 5665132,
-        "source": "components/google-cloud-sdk-run-compose-linux-x86-20260403133411.tar.gz",
+        "checksum": "e5c59e9f904e2050f4757e9200f4c6990236ad143367bafba44bbc36fe855b42",
+        "contents_checksum": "cf9212bf8052e9db1e62d23db5abc03d7dcefdf24ab836794d956f3a8f45f7c8",
+        "size": 6565629,
+        "source": "components/google-cloud-sdk-run-compose-linux-x86-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6663,16 +5911,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260403133411,
-        "version_string": "0.1.15"
+        "build_number": 20261002073740,
+        "version_string": "0.1.16"
       }
     },
     {
       "data": {
-        "checksum": "8696e9fc6ddcd297e22616a592c2eb33cda2e016b49429a92e6216c0928524ab",
-        "contents_checksum": "a9bacfd09bed5dc1568c6891f7da6f6676647cb2df35a3256e43d07cb6f8ee18",
-        "size": 5665135,
-        "source": "components/google-cloud-sdk-run-compose-linux-x86_64-20260403133411.tar.gz",
+        "checksum": "586808118152cf280e07eec7227288aa9609d0115c3cb457be3843b34ff68a6d",
+        "contents_checksum": "cf9212bf8052e9db1e62d23db5abc03d7dcefdf24ab836794d956f3a8f45f7c8",
+        "size": 6565632,
+        "source": "components/google-cloud-sdk-run-compose-linux-x86_64-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6697,16 +5945,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260403133411,
-        "version_string": "0.1.15"
+        "build_number": 20261002073740,
+        "version_string": "0.1.16"
       }
     },
     {
       "data": {
-        "checksum": "48742e820e5e3aeb128a666236caf6085acde90c450a6615cfd06aa735ff3811",
-        "contents_checksum": "42571239b239d89d14fa7b87b40ee15ef25a72f414c24aac6a82ed420755ece8",
-        "size": 5809871,
-        "source": "components/google-cloud-sdk-run-compose-windows-x86-20260403133411.tar.gz",
+        "checksum": "dbd064166cf7848ab4a308cea3bb0b3a3f48d51e15e492da6a2933fd1c9aa13f",
+        "contents_checksum": "ab85d9ac18ca3626c44033dda9192e337f71ddfee09341ba53702d09999ce734",
+        "size": 6689381,
+        "source": "components/google-cloud-sdk-run-compose-windows-x86-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6731,16 +5979,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260403133411,
-        "version_string": "0.1.15"
+        "build_number": 20261002073740,
+        "version_string": "0.1.16"
       }
     },
     {
       "data": {
-        "checksum": "d6148357ff1a10b7816eafa189b419c980e1848c29a86751d940402e0d975307",
-        "contents_checksum": "42571239b239d89d14fa7b87b40ee15ef25a72f414c24aac6a82ed420755ece8",
-        "size": 5809874,
-        "source": "components/google-cloud-sdk-run-compose-windows-x86_64-20260403133411.tar.gz",
+        "checksum": "b31450fcf275fff76af0790b8348ce0efcf0639cacb8d67da2ec86f8a48c6f53",
+        "contents_checksum": "ab85d9ac18ca3626c44033dda9192e337f71ddfee09341ba53702d09999ce734",
+        "size": 6689384,
+        "source": "components/google-cloud-sdk-run-compose-windows-x86_64-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6765,8 +6013,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260403133411,
-        "version_string": "0.1.15"
+        "build_number": 20261002073740,
+        "version_string": "0.1.16"
       }
     },
     {
@@ -6876,13 +6124,13 @@
         "skaffold-windows-x86_64"
       ],
       "details": {
-        "description": "Provides skaffold executable.  See https://skaffold.dev/",
-        "display_name": "Skaffold"
+        "description": "(DEPRECATED) Provides skaffold executable. See https://skaffold.dev/docs/install/",
+        "display_name": "Skaffold (DEPRECATED)"
       },
       "gdu_only": true,
       "id": "skaffold",
       "is_configuration": false,
-      "is_hidden": false,
+      "is_hidden": true,
       "is_required": false,
       "platform": {
         "architectures": [
@@ -6898,15 +6146,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.24.0"
+        "version_string": "2.25.0"
       }
     },
     {
       "data": {
-        "checksum": "68dc53a548b07a35c63b4addec5ce7feaae2f7148851a29a75ac177a99bc234b",
-        "contents_checksum": "706ece030329178b82943306da24d442fd7206b65719a995bc07ac5df11a86b4",
-        "size": 36449008,
-        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20260731054104.tar.gz",
+        "checksum": "d8284fa5638993c263135768f17875a25e60ec8c21235aef7708fdfe1413096e",
+        "contents_checksum": "e8b3e907a4efd0c515a47f6420156297c6f6fb9c8eb0287a9fd8d7fdcc6a69f4",
+        "size": 36304515,
+        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20260925073854.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6914,8 +6162,8 @@
         "skaffold"
       ],
       "details": {
-        "description": "Provides skaffold executable.  See https://skaffold.dev/",
-        "display_name": "Skaffold (Platform Specific)"
+        "description": "(DEPRECATED) Provides skaffold executable. See https://skaffold.dev/docs/install/",
+        "display_name": "Skaffold (DEPRECATED) (Platform Specific)"
       },
       "gdu_only": true,
       "id": "skaffold-darwin-arm",
@@ -6932,16 +6180,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "2.24.0"
+        "build_number": 20260925073854,
+        "version_string": "2.25.0"
       }
     },
     {
       "data": {
-        "checksum": "5b8fd07a41db47b89c3575a0705d07d9c58b1cf9cd30db297f7584e4bdb5e878",
-        "contents_checksum": "b0aeb0bcda14e39940cf667b8d3257ab0b6ed1874e7962564b62b5dd3e6e675d",
-        "size": 40207617,
-        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20260731054104.tar.gz",
+        "checksum": "80c4d24111c05318c642767ccac039ca32a2f6792f4f314ea6334a2871175a7a",
+        "contents_checksum": "5a324321ece344012dd1c1c1fa19ce6bd46d80fa72dc6ec6ea609fca6f557a26",
+        "size": 40102206,
+        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20260925073854.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6949,8 +6197,8 @@
         "skaffold"
       ],
       "details": {
-        "description": "Provides skaffold executable.  See https://skaffold.dev/",
-        "display_name": "Skaffold (Platform Specific)"
+        "description": "(DEPRECATED) Provides skaffold executable. See https://skaffold.dev/docs/install/",
+        "display_name": "Skaffold (DEPRECATED) (Platform Specific)"
       },
       "gdu_only": true,
       "id": "skaffold-darwin-x86_64",
@@ -6967,16 +6215,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "2.24.0"
+        "build_number": 20260925073854,
+        "version_string": "2.25.0"
       }
     },
     {
       "data": {
-        "checksum": "3addb3e20c55d111ab99c9fbc83b928bfadb6f54ac5e85aeffc8b78730664237",
-        "contents_checksum": "cc4bf292d260d3e8085baf45278b27cf5de2052bb28b8016fa34972d127e7ad7",
-        "size": 32950100,
-        "source": "components/google-cloud-sdk-skaffold-linux-arm-20260731054104.tar.gz",
+        "checksum": "1dfefe6d947efe004d5061d652137182636f163f89c009d0b9bb7fc9aa4f7b4a",
+        "contents_checksum": "c2bb9d670e1742fd6611d8c2731295a382f63f3fa2be5ffa1ba4cbc52a5b891a",
+        "size": 32747586,
+        "source": "components/google-cloud-sdk-skaffold-linux-arm-20260925073854.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6984,8 +6232,8 @@
         "skaffold"
       ],
       "details": {
-        "description": "Provides skaffold executable.  See https://skaffold.dev/",
-        "display_name": "Skaffold (Platform Specific)"
+        "description": "(DEPRECATED) Provides skaffold executable. See https://skaffold.dev/docs/install/",
+        "display_name": "Skaffold (DEPRECATED) (Platform Specific)"
       },
       "gdu_only": true,
       "id": "skaffold-linux-arm",
@@ -7002,16 +6250,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "2.24.0"
+        "build_number": 20260925073854,
+        "version_string": "2.25.0"
       }
     },
     {
       "data": {
-        "checksum": "c2792275906eb46ce1754aaa86d232deb188f9d12d2d1eb791c4f0dd3454bf95",
-        "contents_checksum": "83b6001e770e03906a92f95770b25d08359026a9f99e364d3dae2f1fe7b1f8f7",
-        "size": 36743190,
-        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20260731054104.tar.gz",
+        "checksum": "6019cb22be041f9d775ba8ca5810db2e226a1c72dbdd8377e1b8b41c576c1e4d",
+        "contents_checksum": "32548347b7f4aef222ff255fcb4f7a930c4152ecb8ef765febc4d0759503368e",
+        "size": 36594923,
+        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20260925073854.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7019,8 +6267,8 @@
         "skaffold"
       ],
       "details": {
-        "description": "Provides skaffold executable.  See https://skaffold.dev/",
-        "display_name": "Skaffold (Platform Specific)"
+        "description": "(DEPRECATED) Provides skaffold executable. See https://skaffold.dev/docs/install/",
+        "display_name": "Skaffold (DEPRECATED) (Platform Specific)"
       },
       "gdu_only": true,
       "id": "skaffold-linux-x86_64",
@@ -7037,16 +6285,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "2.24.0"
+        "build_number": 20260925073854,
+        "version_string": "2.25.0"
       }
     },
     {
       "data": {
-        "checksum": "7b4bf37f0587aac7a0bae11ce8c09c941fc963bc5f0cc7e2cbec9288707e7321",
-        "contents_checksum": "52af32473a887aef4d04391beb323f2f682e802a640519796b45069ed5d701ca",
-        "size": 34211130,
-        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20260731054104.tar.gz",
+        "checksum": "0c9ca1230a3aff52fd20e2cc6ce18114b533ac45da5279da18b80c2783345d3e",
+        "contents_checksum": "a6a3b066fd3415cd42962c51e9438690c96d2a327e981df66c3e4974fc9e4a94",
+        "size": 34109676,
+        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20260925073854.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7054,8 +6302,8 @@
         "skaffold"
       ],
       "details": {
-        "description": "Provides skaffold executable.  See https://skaffold.dev/",
-        "display_name": "Skaffold (Platform Specific)"
+        "description": "(DEPRECATED) Provides skaffold executable. See https://skaffold.dev/docs/install/",
+        "display_name": "Skaffold (DEPRECATED) (Platform Specific)"
       },
       "gdu_only": true,
       "id": "skaffold-windows-x86_64",
@@ -7072,8 +6320,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260731054104,
-        "version_string": "2.24.0"
+        "build_number": 20260925073854,
+        "version_string": "2.25.0"
       }
     },
     {
@@ -7107,15 +6355,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.4"
+        "version_string": "1.0.6"
       }
     },
     {
       "data": {
-        "checksum": "1098edc7ac6a3a80805c49bb7abb39fa7da855ce26ec6a265bb8cbedab28d923",
-        "contents_checksum": "34142357fcb9f826d31c12a45244551285edbd457c0846ad1b3154f5712f7108",
-        "size": 13181780,
-        "source": "components/google-cloud-sdk-spanner-cli-darwin-arm-20251212160114.tar.gz",
+        "checksum": "a8b590396029bf4580c6667f8e52d1d6f4d73c7bfe3f3b5e03df5bed05ec29f0",
+        "contents_checksum": "bc31da37a9c61778f4db316af62ce21a6193f120d5b9c760ac4d2a4bc625bb68",
+        "size": 14033248,
+        "source": "components/google-cloud-sdk-spanner-cli-darwin-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7140,16 +6388,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20251212160114,
-        "version_string": "1.0.4"
+        "build_number": 20261016073856,
+        "version_string": "1.0.6"
       }
     },
     {
       "data": {
-        "checksum": "2576c1bc6ccb7fd25a61ba543edb22e5655c390d601360afeebe74edff34d3c6",
-        "contents_checksum": "281d88902f2952692612eb738e327934bb0ccc4efe887df1d26f91d11cdb0d4a",
-        "size": 13511776,
-        "source": "components/google-cloud-sdk-spanner-cli-darwin-x86_64-20251212160114.tar.gz",
+        "checksum": "317404b90eb9c6705263c563bb2a3f90362d0f54802dbfc5c2a31627a5b45470",
+        "contents_checksum": "7c4e3412a84d100b16f5135b2ece148ff530fdbe14e7fd9a658cc1eb8e0721ee",
+        "size": 14374189,
+        "source": "components/google-cloud-sdk-spanner-cli-darwin-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7174,16 +6422,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20251212160114,
-        "version_string": "1.0.4"
+        "build_number": 20261016073856,
+        "version_string": "1.0.6"
       }
     },
     {
       "data": {
-        "checksum": "7a21026fa198418513f1f45712c8f049586a766129a6d10a42fe69f8e6e3ed93",
-        "contents_checksum": "e226f944067fe4ff2bd78edfc4d8f9c66af46947e400ad906415177371dd7dfb",
-        "size": 12456229,
-        "source": "components/google-cloud-sdk-spanner-cli-linux-arm-20251212160114.tar.gz",
+        "checksum": "17f692cb275863ad987f4530e702e13cad14250b50feb441d5f893ad515f5fcd",
+        "contents_checksum": "8cabcd8c2d9871cf697d80412521c4038e45aaf14e744c389e47a067313074b5",
+        "size": 13242438,
+        "source": "components/google-cloud-sdk-spanner-cli-linux-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7208,16 +6456,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20251212160114,
-        "version_string": "1.0.4"
+        "build_number": 20261016073856,
+        "version_string": "1.0.6"
       }
     },
     {
       "data": {
-        "checksum": "b06e9bd6a466e3c77229bf5b19770d96bec3c2a40d5e6abfc6bcc72cb24d6668",
-        "contents_checksum": "d498668470449f10f8bb1bde387326ffd181f89b503eaebf933eadfd069eb466",
-        "size": 13490338,
-        "source": "components/google-cloud-sdk-spanner-cli-linux-x86_64-20251212160114.tar.gz",
+        "checksum": "5c404976eecc087795ecfdfce9c55725bafbfef96d5fc97399dc5e583c112e01",
+        "contents_checksum": "a09929b01c91c0b806feed724ac57da8617e13574e0143110d20355660146ff9",
+        "size": 14359478,
+        "source": "components/google-cloud-sdk-spanner-cli-linux-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7242,16 +6490,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20251212160114,
-        "version_string": "1.0.4"
+        "build_number": 20261016073856,
+        "version_string": "1.0.6"
       }
     },
     {
       "data": {
-        "checksum": "7a34cf40e2ee818530b58baf8027f3fd2569b589b4e71e173a644c0b699a014c",
-        "contents_checksum": "5ec67dbf21d54d6d3d006db15b7362250b61e9b1ed00b213c234ba85d29b54bf",
-        "size": 14246906,
-        "source": "components/google-cloud-sdk-spanner-cli-windows-x86_64-20251212160114.tar.gz",
+        "checksum": "e30a126dff23b00820eb448250eee2377e389423c6aa1b99ecbe937f8c192741",
+        "contents_checksum": "dd240a4c9fa29f6f4d4355e52243511a26ea449e238baebab4c03a7776007ac4",
+        "size": 15237718,
+        "source": "components/google-cloud-sdk-spanner-cli-windows-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7276,8 +6524,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20251212160114,
-        "version_string": "1.0.4"
+        "build_number": 20261016073856,
+        "version_string": "1.0.6"
       }
     },
     {
@@ -7310,15 +6558,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "4.0.4"
+        "version_string": "4.0.7"
       }
     },
     {
       "data": {
-        "checksum": "1b0442037c0d195ff795b19e7daf4b91e1d82bc704c111681e0047198ca1c65a",
-        "contents_checksum": "379d2070522512dee19a90cc440f9bf43aa430786cd7d6ed6666e9c19b26c782",
-        "size": 49383451,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-arm-20260821073916.tar.gz",
+        "checksum": "e51d267f62d04e69e27b3e41f16e8c2619423bc8444c7846105aee86649d2f36",
+        "contents_checksum": "4cc931842291144a1c833045b694654b9f4643e75799be0ff5ed4f4dd8a5828c",
+        "size": 50781557,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-arm-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7343,16 +6591,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "4.0.4"
+        "build_number": 20261016073856,
+        "version_string": "4.0.7"
       }
     },
     {
       "data": {
-        "checksum": "0a43f1c5d5888a90dfd3cdaa294bacafe6d74c75750352d87d7496f899b253ca",
-        "contents_checksum": "de49ce3c13f624f7c188a9850dc16fa8ce82b0e12a72c633a3934871f2ce39ee",
-        "size": 52929899,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-x86_64-20260821073916.tar.gz",
+        "checksum": "154456e26f19eb74d510d7469d066136a4324f384d7c2d1284968012ed495d87",
+        "contents_checksum": "e12edc88213c6210eefd3dc970afe695d0d2bddd2ea2cb54c37922d22f6410aa",
+        "size": 54505513,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7377,16 +6625,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "4.0.4"
+        "build_number": 20261016073856,
+        "version_string": "4.0.7"
       }
     },
     {
       "data": {
-        "checksum": "396f14c39e3f3d6684da2075bdb9639087bf5a78a0df264f1d25420982573a45",
-        "contents_checksum": "78b8b735491c667abf235d42f0a2450017c4223f87b5f692bbeb36d126cfdb2b",
-        "size": 30816088,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20260821073916.tar.gz",
+        "checksum": "90f2547868755da703fb9cff0694d4fac361a5af54a6c51ecfc4c7983c87dc50",
+        "contents_checksum": "751bb15d0e325c730bc059f52169d1a8d5f0d9afd2c2b90083e31832b3828daa",
+        "size": 29039809,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7411,16 +6659,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "4.0.4"
+        "build_number": 20261016073856,
+        "version_string": "4.0.7"
       }
     },
     {
       "data": {
-        "checksum": "d447b4a66146e75c9a17ba5aeed2b845585433a69bd4781d0eea5d7300e8afba",
-        "contents_checksum": "d07db290bf8bb34fd257bf3f1588d80f0971255bde053bdf76d545ec0cabec99",
-        "size": 47892533,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20260821073916.tar.gz",
+        "checksum": "f58a2158b582a73504cdd93563b72dff73860085b781a8e2e37b4409a999c898",
+        "contents_checksum": "f3c4f64216a6504ff2e3e3f8043507ab20a7be09dae18c87c39d07f2c6baed0d",
+        "size": 49335768,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20261016073856.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7445,8 +6693,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260821073916,
-        "version_string": "4.0.4"
+        "build_number": 20261016073856,
+        "version_string": "4.0.7"
       }
     },
     {
@@ -7710,10 +6958,10 @@
     },
     {
       "data": {
-        "checksum": "3574bd4cf19e35420ad8604c440e6dbc18022bd05e6c9f07a2313cdb36501a33",
-        "contents_checksum": "029827c72ea90775d577044a5de4570ad8392668f9dbd3f6e3c42539781b1d34",
-        "size": 68779504,
-        "source": "components/google-cloud-sdk-tests-20260831161632.tar.gz",
+        "checksum": "6d95493736a6724a2a50db205354c07fc2ee9572fc42c989870fa565a7f4127a",
+        "contents_checksum": "d39da449b3a84ff32b1736365ca598bf38daff166d0bb368b6a9368a6b76cd9e",
+        "size": 136397047,
+        "source": "components/google-cloud-sdk-tests-20261026202537.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7731,8 +6979,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "2026.08.31"
+        "build_number": 20261026202537,
+        "version_string": "2026.10.26"
       }
     },
     {
@@ -7764,15 +7012,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.3"
+        "version_string": "1.0.5"
       }
     },
     {
       "data": {
-        "checksum": "9b6a23774dc7d9d94ff52eecee05677e50a854f8469b6b20e80ef8a59f4dc521",
-        "contents_checksum": "bc7698feaac2e66e7d3b120b97525d2f3a268c45d680f3231d5f5931cac280d0",
-        "size": 9524475,
-        "source": "components/google-cloud-sdk-universal-maker-darwin-arm-20260831161632.tar.gz",
+        "checksum": "c98d15e41aeb92669fd43129ac4819c0e278954f09211e784ee5c9dabc1471f4",
+        "contents_checksum": "ac01c9bc9df872c77d744d96d1054eb5bb85d428d9b5e8da1c0277b8540220fa",
+        "size": 9583693,
+        "source": "components/google-cloud-sdk-universal-maker-darwin-arm-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7797,16 +7045,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "1.0.3"
+        "build_number": 20261002073740,
+        "version_string": "1.0.5"
       }
     },
     {
       "data": {
-        "checksum": "34dbefe8706bafbe628a15abb3afc2c1e1d4534d8b996aa89fa0d962c2e3c78a",
-        "contents_checksum": "2a2123e0976abfeb2cb982155df589ed1630d7ef6976822b2487aebf861748f1",
-        "size": 10061854,
-        "source": "components/google-cloud-sdk-universal-maker-linux-x86_64-20260831161632.tar.gz",
+        "checksum": "4a534c9aafdbc6f1f7a1b3c82d4ac120451445ed532bd71315671a777e74ab64",
+        "contents_checksum": "e1bb1be92dda57a46e02fa5812832a8cea7e48f61bb860e4e395a0fdc0127ed7",
+        "size": 10126501,
+        "source": "components/google-cloud-sdk-universal-maker-linux-x86_64-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7831,16 +7079,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "1.0.3"
+        "build_number": 20261002073740,
+        "version_string": "1.0.5"
       }
     },
     {
       "data": {
-        "checksum": "b60fb8d10986ea81f3cb0f3d9304dd3e3e73796c082dc95210027c19cbb1ba66",
-        "contents_checksum": "fbd317af50940b6872ecae44d8758fc075979da0e10863697c1a909d01ba76ef",
-        "size": 10200322,
-        "source": "components/google-cloud-sdk-universal-maker-windows-x86_64-20260831161632.tar.gz",
+        "checksum": "d41e9a5693139f55134273319d820d6a00c8e6134da68320cfbe39bcc33b4a42",
+        "contents_checksum": "f75fab8127108a59fa770223f0b4d6a081eeadf3c584ce0bdf75b9db5dec7a1d",
+        "size": 10271944,
+        "source": "components/google-cloud-sdk-universal-maker-windows-x86_64-20261002073740.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7865,8 +7113,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260831161632,
-        "version_string": "1.0.3"
+        "build_number": 20261002073740,
+        "version_string": "1.0.5"
       }
     }
   ],
@@ -7885,11 +7133,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20260831161632,
+  "revision": 20261026202537,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "583.0.0"
+  "version": "591.0.0"
 }
diff --git a/pkgs/by-name/go/google-cloud-sdk/data.nix b/pkgs/by-name/go/google-cloud-sdk/data.nix
index f0d1d3c9d78e..c17236de77fc 100644
--- a/pkgs/by-name/go/google-cloud-sdk/data.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/data.nix
@@ -1,23 +1,23 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "583.0.0";
+  version = "591.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-583.0.0-linux-x86_64.tar.gz";
-      sha256 = "0xxi4vs6cld358iqgcj44pm667f13vp0j5y7fhcmv6qsar1q4aqb";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-591.0.0-linux-x86_64.tar.gz";
+      sha256 = "09drh6yg5lwsc44bj4mf1hihi83vwnbkgxra0cigyscanq3na9im";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-583.0.0-linux-arm.tar.gz";
-      sha256 = "0clqkah2s2k62i628wc6zmqpns43r01clvfww5bdzibmzy6csgxp";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-591.0.0-linux-arm.tar.gz";
+      sha256 = "1jchgi1cyxnqvbmv7bjlxb7qa4i9fv195r2lrga8gvfwxz6sqj3d";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-583.0.0-darwin-arm.tar.gz";
-      sha256 = "17z79g05zs5afcjzapj1kzn43c7asrjlf65qwb7vx7nm186y1z6j";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-591.0.0-darwin-arm.tar.gz";
+      sha256 = "09jwi19dn39p9mh17r4zqiskqi97cw8jgdx3ka910a7301x2fljm";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-583.0.0-linux-x86.tar.gz";
-      sha256 = "1x5avi90wq21h6sy38xpwv6nwfhxwxicwsngv2la5y94ym4rdvfr";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-591.0.0-linux-x86.tar.gz";
+      sha256 = "15wv63p9rxyzrkjn11b0a0gx1g8kxki5rih0hpjms1mm36fk2fjx";
     };
   };
 }
