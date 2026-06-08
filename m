From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] google-cloud-sdk: reduce components.json file size
Date: Mon, 08 Jun 2026 17:02:34 +0000
Message-ID: <529599.patch.3855011056d9@nixpkgs.nixlore.dev>
In-Reply-To: <529599@nixpkgs.nixlore.dev>
References: <529599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529599/commits/3855011056d9f73d4a3dff5bbc64297cc534fa7c
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-cloud-sdk/components.json       | 1773 ++---------------
 pkgs/by-name/go/google-cloud-sdk/update.sh    |   31 +-
 2 files changed, 145 insertions(+), 1659 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.json b/pkgs/by-name/go/google-cloud-sdk/components.json
index 3b9e9a7fe1a7..a4d120770af4 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.json
+++ b/pkgs/by-name/go/google-cloud-sdk/components.json
@@ -32,8 +32,7 @@
         "anthos-auth-darwin-arm",
         "anthos-auth-darwin-x86_64",
         "anthos-auth-linux-arm",
-        "anthos-auth-linux-x86_64",
-        "anthos-auth-windows-x86_64"
+        "anthos-auth-linux-x86_64"
       ],
       "details": {
         "description": "Configure kubectl with OIDC credentials for Anthos clusters.",
@@ -51,8 +50,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -197,40 +195,6 @@
         "version_string": "1.5.2"
       }
     },
-    {
-      "data": {
-        "checksum": "254e801ab855cd408852801cdc722ec9ad55d406fe737843b149173d4b572f22",
-        "contents_checksum": "6008ce92cd1c29c0724936ce1d60a50e8c81203e3c1da816318109da28e28038",
-        "size": 28645413,
-        "source": "components/google-cloud-sdk-anthos-auth-windows-x86_64-20260130130055.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "anthos-auth"
-      ],
-      "details": {
-        "description": "Configure kubectl with OIDC credentials for Anthos clusters.",
-        "display_name": "anthos-auth (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "anthos-auth-windows-x86_64",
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
-        "build_number": 20260130130055,
-        "version_string": "1.5.2"
-      }
-    },
     {
       "dependencies": [
         "anthoscli-darwin-arm",
@@ -238,9 +202,7 @@
         "anthoscli-darwin-x86_64",
         "anthoscli-linux-arm",
         "anthoscli-linux-x86",
-        "anthoscli-linux-x86_64",
-        "anthoscli-windows-x86",
-        "anthoscli-windows-x86_64"
+        "anthoscli-linux-x86_64"
       ],
       "details": {
         "description": "The cli for Anthos infrastructure.",
@@ -259,8 +221,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -473,74 +434,6 @@
         "version_string": "0.2.60"
       }
     },
-    {
-      "data": {
-        "checksum": "112568aa8f217244d9ee6d7005808a980dfbec829f402f98e666e562b29f1767",
-        "contents_checksum": "192606608c4e25892446d1c3c9107616d7791a719660502e58404cfd8bb9b3e8",
-        "size": 65436990,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20260515041400.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "anthoscli"
-      ],
-      "details": {
-        "description": "The cli for Anthos infrastructure.",
-        "display_name": "anthoscli (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "anthoscli-windows-x86",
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
-        "build_number": 20260515041400,
-        "version_string": "0.2.60"
-      }
-    },
-    {
-      "data": {
-        "checksum": "ddaecebdafdd96b5a3bfe85c3d3546673e432572aeb8855e61250df87db8fd42",
-        "contents_checksum": "7994a6c0da7e92a8abddc3fc38a5ce7e42e56829e38f923ad1ccb024dd394ac7",
-        "size": 68812425,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20260515041400.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "anthoscli"
-      ],
-      "details": {
-        "description": "The cli for Anthos infrastructure.",
-        "display_name": "anthoscli (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "anthoscli-windows-x86_64",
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
-        "build_number": 20260515041400,
-        "version_string": "0.2.60"
-      }
-    },
     {
       "dependencies": [
         "app-engine-go-darwin-arm",
@@ -548,8 +441,6 @@
         "app-engine-go-linux-arm",
         "app-engine-go-linux-x86",
         "app-engine-go-linux-x86_64",
-        "app-engine-go-windows-x86",
-        "app-engine-go-windows-x86_64",
         "app-engine-python",
         "core"
       ],
@@ -570,8 +461,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -760,85 +650,11 @@
         "version_string": "1.9.78"
       }
     },
-    {
-      "data": {
-        "checksum": "62000b9e2abbe8c9a6519b0b17bc821a0a29ae6d2394ccc22851e8a8f304183d",
-        "contents_checksum": "87849518ae930ae4c7bf32b4c8d8ec8ca682a6d92564026031a2cdce63f9b109",
-        "size": 5610451,
-        "source": "components/google-cloud-sdk-app-engine-go-windows-x86-20260501041631.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "app-engine-go",
-        "app-engine-python",
-        "core"
-      ],
-      "details": {
-        "description": "Provides the tools to develop Go applications on App Engine.",
-        "display_name": "App Engine Go Extensions (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "app-engine-go-windows-x86",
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
-        "build_number": 20260501041631,
-        "version_string": "1.9.78"
-      }
-    },
-    {
-      "data": {
-        "checksum": "af8857030e1df692a61a3b0ee840717448f328111250a4f7c050c306d0627f67",
-        "contents_checksum": "fccbd14d5878f3f3b00f639f824109fa9ba78f32ad19ff53c7133272fc6ae965",
-        "size": 5691463,
-        "source": "components/google-cloud-sdk-app-engine-go-windows-x86_64-20260501041631.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "app-engine-go",
-        "app-engine-python",
-        "core"
-      ],
-      "details": {
-        "description": "Provides the tools to develop Go applications on App Engine.",
-        "display_name": "App Engine Go Extensions (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "app-engine-go-windows-x86_64",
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
-        "build_number": 20260501041631,
-        "version_string": "1.9.78"
-      }
-    },
     {
       "dependencies": [
         "app-engine-grpc-darwin-x86_64",
         "app-engine-grpc-linux-x86",
         "app-engine-grpc-linux-x86_64",
-        "app-engine-grpc-windows-x86",
-        "app-engine-grpc-windows-x86_64",
         "app-engine-python",
         "core"
       ],
@@ -858,8 +674,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -976,78 +791,6 @@
         "version_string": "1.70.0"
       }
     },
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
         "checksum": "3db5cc5c80c171b9cbc739b66195f42348c9e9206a3d15fb6d3205a139b26364",
@@ -1168,8 +911,6 @@
         "bigtable-linux-arm",
         "bigtable-linux-x86",
         "bigtable-linux-x86_64",
-        "bigtable-windows-x86",
-        "bigtable-windows-x86_64",
         "core"
       ],
       "details": {
@@ -1189,8 +930,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -1411,162 +1151,57 @@
     },
     {
       "data": {
-        "checksum": "b990c787c32357b9e364a1f38dc7d6eea581552da77967e711f03d71bd570b6b",
-        "contents_checksum": "5530accc756c663d98e8f58db088bd09df4cb134708cd035aa357834a13c83cb",
-        "size": 8888964,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86-20250530172306.tar.gz",
+        "checksum": "36dc0169d6d96c354014efe4b23496b1577d4c376aa962df37e546cde0a0701f",
+        "contents_checksum": "1ceb90c12a731219fed64ba6e5afee62e3f1b38cc041f111515fde99865990c3",
+        "size": 1961600,
+        "source": "components/google-cloud-sdk-bq-20260522195849.tar.gz",
         "type": "tar"
       },
       "dependencies": [
-        "bigtable",
+        "bq-nix",
         "core"
       ],
       "details": {
-        "description": "Provides a tool for local Cloud Bigtable emulation.",
-        "display_name": "Cloud Bigtable Emulator (Platform Specific)"
+        "description": "Provides the bq tool for interacting with the BigQuery service.",
+        "display_name": "BigQuery Command Line Tool"
       },
-      "gdu_only": true,
-      "id": "bigtable-windows-x86",
+      "gdu_only": false,
+      "id": "bq",
       "is_configuration": false,
-      "is_hidden": true,
+      "is_hidden": false,
       "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86"
-        ],
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
+      "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": ""
+        "build_number": 20260522195849,
+        "version_string": "2.1.32"
       }
     },
     {
       "data": {
-        "checksum": "26f462653ef979c24934a3a8c69982ab65b075051ccc9981a318870c5128d375",
-        "contents_checksum": "0d86cea84c2fce4e181697ccd388f6fbbb29e9b8c2037b39658e5a399914665c",
-        "size": 9119392,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20250530172306.tar.gz",
+        "checksum": "fb69283850a53d12ff842dc50359565dd2e970609f649938d056676fa179f976",
+        "contents_checksum": "f3ba61ab364ab78f073dc3cee56d36a0466793f9ac17678124b8f2c18fe43739",
+        "size": 1948,
+        "source": "components/google-cloud-sdk-bq-nix-20260424041539.tar.gz",
         "type": "tar"
       },
       "dependencies": [
-        "bigtable",
+        "bq",
         "core"
       ],
       "details": {
-        "description": "Provides a tool for local Cloud Bigtable emulation.",
-        "display_name": "Cloud Bigtable Emulator (Platform Specific)"
+        "description": "Provides the bq tool for interacting with the BigQuery service.",
+        "display_name": "BigQuery Command Line Tool (Platform Specific)"
       },
-      "gdu_only": true,
-      "id": "bigtable-windows-x86_64",
+      "gdu_only": false,
+      "id": "bq-nix",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
       "platform": {
-        "architectures": [
-          "x86_64"
-        ],
         "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20250530172306,
-        "version_string": ""
-      }
-    },
-    {
-      "data": {
-        "checksum": "36dc0169d6d96c354014efe4b23496b1577d4c376aa962df37e546cde0a0701f",
-        "contents_checksum": "1ceb90c12a731219fed64ba6e5afee62e3f1b38cc041f111515fde99865990c3",
-        "size": 1961600,
-        "source": "components/google-cloud-sdk-bq-20260522195849.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "bq-nix",
-        "bq-win",
-        "core"
-      ],
-      "details": {
-        "description": "Provides the bq tool for interacting with the BigQuery service.",
-        "display_name": "BigQuery Command Line Tool"
-      },
-      "gdu_only": false,
-      "id": "bq",
-      "is_configuration": false,
-      "is_hidden": false,
-      "is_required": false,
-      "platform": {},
-      "platform_required": false,
-      "version": {
-        "build_number": 20260522195849,
-        "version_string": "2.1.32"
-      }
-    },
-    {
-      "data": {
-        "checksum": "fb69283850a53d12ff842dc50359565dd2e970609f649938d056676fa179f976",
-        "contents_checksum": "f3ba61ab364ab78f073dc3cee56d36a0466793f9ac17678124b8f2c18fe43739",
-        "size": 1948,
-        "source": "components/google-cloud-sdk-bq-nix-20260424041539.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "bq",
-        "core"
-      ],
-      "details": {
-        "description": "Provides the bq tool for interacting with the BigQuery service.",
-        "display_name": "BigQuery Command Line Tool (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "bq-nix",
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
-        "build_number": 20260424041539,
-        "version_string": "2.1.31"
-      }
-    },
-    {
-      "data": {
-        "checksum": "ed1dd7352dd6fd0aed06970e312b82831b5ec21c60b9fb535f701cb8cd757c14",
-        "contents_checksum": "73de3428c9002e1e1643d9aca7db72d7a406f489fb3532eba427488efa59d023",
-        "size": 4030,
-        "source": "components/google-cloud-sdk-bq-win-20260424041539.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "bq",
-        "core"
-      ],
-      "details": {
-        "description": "Provides the bq tool for interacting with the BigQuery service.",
-        "display_name": "BigQuery Command Line Tool (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "bq-win",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "operating_systems": [
-          "WINDOWS"
+          "LINUX",
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -1582,9 +1217,7 @@
         "cbt-darwin-x86_64",
         "cbt-linux-arm",
         "cbt-linux-x86",
-        "cbt-linux-x86_64",
-        "cbt-windows-x86",
-        "cbt-windows-x86_64"
+        "cbt-linux-x86_64"
       ],
       "details": {
         "description": "Provides the cbt tool for interacting with the Cloud Bigtable service.",
@@ -1603,8 +1236,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -1817,74 +1449,6 @@
         "version_string": "1.25.2"
       }
     },
-    {
-      "data": {
-        "checksum": "b470ee082147eab2eac52135ef2f4549fdd90a9804f3975a3eb155cd98dee45f",
-        "contents_checksum": "7f7bc98850231ee8e07e8d1a4794e1603edd21bd6a207a718dd6dda760c4e14c",
-        "size": 20877576,
-        "source": "components/google-cloud-sdk-cbt-windows-x86-20260424041539.tar.gz",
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
-      "id": "cbt-windows-x86",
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
-        "build_number": 20260424041539,
-        "version_string": "1.25.2"
-      }
-    },
-    {
-      "data": {
-        "checksum": "1db39eaafb94c19001cd2b71533e6f712b622bf6e98f100cab943ae0242b241a",
-        "contents_checksum": "0fc24f91c86cd59d8afecd5f1464accadc27c30b2594486e6b6353a15437c0b1",
-        "size": 21689995,
-        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20260424041539.tar.gz",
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
-      "id": "cbt-windows-x86_64",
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
-        "build_number": 20260424041539,
-        "version_string": "1.25.2"
-      }
-    },
     {
       "dependencies": [
         "cloud-build-local-darwin-x86_64",
@@ -2077,8 +1641,7 @@
         "cloud-run-proxy-darwin-arm",
         "cloud-run-proxy-darwin-x86_64",
         "cloud-run-proxy-linux-arm",
-        "cloud-run-proxy-linux-x86_64",
-        "cloud-run-proxy-windows-x86_64"
+        "cloud-run-proxy-linux-x86_64"
       ],
       "details": {
         "description": "Provides cloud-run-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-run-proxy",
@@ -2096,8 +1659,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -2242,40 +1804,6 @@
         "version_string": "0.5.1"
       }
     },
-    {
-      "data": {
-        "checksum": "dffaee967e3064b8ebd6332f8f3597a0c4c99702b731907d0adff50236a18838",
-        "contents_checksum": "3b49e56dce1c71822c340bcc428c0ca1a3a99409558a05870b9521c427678f49",
-        "size": 12177446,
-        "source": "components/google-cloud-sdk-cloud-run-proxy-windows-x86_64-20260109121340.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud-run-proxy"
-      ],
-      "details": {
-        "description": "Provides cloud-run-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-run-proxy",
-        "display_name": "Cloud Run Proxy (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "cloud-run-proxy-windows-x86_64",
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
-        "build_number": 20260109121340,
-        "version_string": "0.5.1"
-      }
-    },
     {
       "dependencies": [
         "cloud-spanner-emulator-linux-x86_64",
@@ -2345,9 +1873,7 @@
         "cloud-sql-proxy-darwin-x86_64",
         "cloud-sql-proxy-linux-arm",
         "cloud-sql-proxy-linux-x86",
-        "cloud-sql-proxy-linux-x86_64",
-        "cloud-sql-proxy-windows-x86",
-        "cloud-sql-proxy-windows-x86_64"
+        "cloud-sql-proxy-linux-x86_64"
       ],
       "details": {
         "description": "Provides cloud-sql-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-sql-proxy",
@@ -2366,8 +1892,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -2546,83 +2071,13 @@
         "version_string": "2.21.3"
       }
     },
-    {
-      "data": {
-        "checksum": "1d10fece3a49e9001e069f3149375840ae4e865cd4f3f006e5565e391f523a06",
-        "contents_checksum": "5382ac1b593a9fd5b6b9c6832e8265d4707780bb899db170d1681d7042256ee9",
-        "size": 15369544,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20260424041539.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud-sql-proxy"
-      ],
-      "details": {
-        "description": "Provides cloud-sql-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-sql-proxy",
-        "display_name": "Cloud SQL Proxy v2 (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "cloud-sql-proxy-windows-x86",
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
-        "build_number": 20260424041539,
-        "version_string": "2.21.3"
-      }
-    },
-    {
-      "data": {
-        "checksum": "7566065d0fac9e6c5e60bc6d34cb12c1f09af2cb58c1e58ffd9c36e13eb5f2b8",
-        "contents_checksum": "dc9942f92f3d4dae8637d80a862edd7079d2cd6eb74340a41fb2ee7de545d9c0",
-        "size": 15767602,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20260424041539.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "cloud-sql-proxy"
-      ],
-      "details": {
-        "description": "Provides cloud-sql-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-sql-proxy",
-        "display_name": "Cloud SQL Proxy v2 (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "cloud-sql-proxy-windows-x86_64",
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
-        "build_number": 20260424041539,
-        "version_string": "2.21.3"
-      }
-    },
     {
       "dependencies": [
         "cloud_sql_proxy-darwin-arm",
         "cloud_sql_proxy-darwin-x86_64",
         "cloud_sql_proxy-linux-arm",
         "cloud_sql_proxy-linux-x86",
-        "cloud_sql_proxy-linux-x86_64",
-        "cloud_sql_proxy-windows-x86",
-        "cloud_sql_proxy-windows-x86_64"
+        "cloud_sql_proxy-linux-x86_64"
       ],
       "details": {
         "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
@@ -2641,8 +2096,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -2822,113 +2276,43 @@
       }
     },
     {
-      "data": {
-        "checksum": "22746a14a7687df9a4f681c2b8df1215e89446bb16dcd390c0cb6c30a2698ae4",
-        "contents_checksum": "83569a21f534b605f9dc3a41a07a230ea3b161ff8aec1beee91a528a9235e292",
-        "size": 7381389,
-        "source": "components/google-cloud-sdk-cloud_sql_proxy-windows-x86-20211210155428.tar.gz",
-        "type": "tar"
-      },
       "dependencies": [
-        "cloud_sql_proxy"
+        "config-connector-darwin-arm",
+        "config-connector-darwin-x86_64",
+        "config-connector-linux-arm",
+        "config-connector-linux-x86_64"
       ],
       "details": {
-        "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
-        "display_name": "Cloud SQL Proxy (Platform Specific)"
+        "description": "Google Cloud Config Connector. See https://cloud.google.com/config-connector/docs/overview",
+        "display_name": "config-connector"
       },
       "gdu_only": true,
-      "id": "cloud_sql_proxy-windows-x86",
+      "id": "config-connector",
       "is_configuration": false,
-      "is_hidden": true,
+      "is_hidden": false,
       "is_required": false,
       "platform": {
         "architectures": [
-          "x86"
+          "arm",
+          "x86_64"
         ],
         "operating_systems": [
-          "WINDOWS"
+          "LINUX",
+          "MACOSX"
         ]
       },
       "platform_required": false,
       "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.27.0"
+        "build_number": 0,
+        "version_string": "145.0"
       }
     },
     {
       "data": {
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
-      }
-    },
-    {
-      "dependencies": [
-        "config-connector-darwin-arm",
-        "config-connector-darwin-x86_64",
-        "config-connector-linux-arm",
-        "config-connector-linux-x86_64",
-        "config-connector-windows-x86_64"
-      ],
-      "details": {
-        "description": "Google Cloud Config Connector. See https://cloud.google.com/config-connector/docs/overview",
-        "display_name": "config-connector"
-      },
-      "gdu_only": true,
-      "id": "config-connector",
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
-          "MACOSX",
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 0,
-        "version_string": "145.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "8801dc14282d51a91d73d74d0b4113cc3ac2ac88a361ba3919d54f1f00372ab0",
-        "contents_checksum": "b03b48feb144018f4e6da74bba916acd97b9a199dc0ade3f0637af8ca2b6dc86",
-        "size": 147047036,
-        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20260309182415.tar.gz",
+        "checksum": "8801dc14282d51a91d73d74d0b4113cc3ac2ac88a361ba3919d54f1f00372ab0",
+        "contents_checksum": "b03b48feb144018f4e6da74bba916acd97b9a199dc0ade3f0637af8ca2b6dc86",
+        "size": 147047036,
+        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20260309182415.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3059,40 +2443,6 @@
         "version_string": "145.0"
       }
     },
-    {
-      "data": {
-        "checksum": "2b535ca533cd729b9eab3efc6655a0cdf9d71a86cfd2cda4d4732a7105d93c1d",
-        "contents_checksum": "f81535c1882d637a5900c5367da18129a21c5a3f5f1bce16bd81cd1e46b36e6c",
-        "size": 150743379,
-        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20260309182415.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "config-connector"
-      ],
-      "details": {
-        "description": "Google Cloud Config Connector. See https://cloud.google.com/config-connector/docs/overview",
-        "display_name": "config-connector (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "config-connector-windows-x86_64",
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
-        "build_number": 20260309182415,
-        "version_string": "145.0"
-      }
-    },
     {
       "data": {
         "checksum": "f50fd231823ec731cd34e038479a1f1670622be678ad2ef2efbc41cd387dd66a",
@@ -3103,9 +2453,7 @@
       },
       "dependencies": [
         "core-nix",
-        "core-win",
-        "gcloud-deps",
-        "ssh-tools"
+        "gcloud-deps"
       ],
       "details": {
         "description": "Handles all core functionality for the Google Cloud CLI.",
@@ -3133,8 +2481,7 @@
       },
       "dependencies": [
         "core",
-        "gcloud-deps",
-        "ssh-tools"
+        "gcloud-deps"
       ],
       "details": {
         "description": "Handles all core functionality for the Google Cloud CLI.",
@@ -3147,10 +2494,8 @@
       "is_required": true,
       "platform": {
         "operating_systems": [
-          "CYGWIN",
           "LINUX",
-          "MACOSX",
-          "MSYS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -3159,48 +2504,13 @@
         "version_string": "2026.04.24"
       }
     },
-    {
-      "data": {
-        "checksum": "75e34fa5b9f7524861796258e8140d9e9bab9921ace5e9bcd6f0bdd03c718ceb",
-        "contents_checksum": "5770aeb4c914a1193d8f6311d16eab708f76a1c78eb143d0215a8999a82630ca",
-        "size": 3549,
-        "source": "components/google-cloud-sdk-core-win-20240226203415.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "core",
-        "gcloud-deps",
-        "ssh-tools"
-      ],
-      "details": {
-        "description": "Handles all core functionality for the Google Cloud CLI.",
-        "display_name": "Google Cloud CLI Core Libraries (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "core-win",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": true,
-      "platform": {
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20240226203415,
-        "version_string": "2024.02.26"
-      }
-    },
     {
       "dependencies": [
         "docker-credential-gcr-darwin-x86",
         "docker-credential-gcr-darwin-x86_64",
         "docker-credential-gcr-linux-arm",
         "docker-credential-gcr-linux-x86",
-        "docker-credential-gcr-linux-x86_64",
-        "docker-credential-gcr-windows-x86",
-        "docker-credential-gcr-windows-x86_64"
+        "docker-credential-gcr-linux-x86_64"
       ],
       "details": {
         "description": "Provides docker-credential-gcr executable. See https://github.com/GoogleCloudPlatform/docker-credential-gcr",
@@ -3219,8 +2529,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -3399,80 +2708,11 @@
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
-    {
-      "data": {
-        "checksum": "ee6e6b15ff38dd6b32bb55ea7d014715bb361ea3eba4efcaa0fb9db52d6d851b",
-        "contents_checksum": "dfb8381b7d79460caa07f1cf27e1511bb56b7e04dfdabac8f6e8d76b1dc715ac",
-        "size": 1849342,
-        "source": "components/google-cloud-sdk-docker-credential-gcr-windows-x86_64-20180618122334.tar.gz",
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
-      "id": "docker-credential-gcr-windows-x86_64",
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
-        "build_number": 20180618122334,
-        "version_string": "1.5.0"
-      }
-    },
     {
       "dependencies": [
         "enterprise-certificate-proxy-darwin-arm",
         "enterprise-certificate-proxy-darwin-x86_64",
-        "enterprise-certificate-proxy-linux-x86_64",
-        "enterprise-certificate-proxy-windows-x86_64"
+        "enterprise-certificate-proxy-linux-x86_64"
       ],
       "details": {
         "description": "The enterprise-certificate-proxy component is used for certificate based access to Google Cloud resources. See https://github.com/googleapis/enterprise-certificate-proxy for more information.",
@@ -3490,8 +2730,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -3602,40 +2841,6 @@
         "version_string": "0.3.14"
       }
     },
-    {
-      "data": {
-        "checksum": "276b71545b819312b33a27aaf50db665df2bfb305fb961e52b10eadc78e011d3",
-        "contents_checksum": "64d499938545522399198f1b316ed144ad2dd7d845df102018ccd5e629b98709",
-        "size": 14491485,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-windows-x86_64-20260309182415.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "enterprise-certificate-proxy"
-      ],
-      "details": {
-        "description": "The enterprise-certificate-proxy component is used for certificate based access to Google Cloud resources. See https://github.com/googleapis/enterprise-certificate-proxy for more information.",
-        "display_name": "enterprise-certificate-proxy (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "enterprise-certificate-proxy-windows-x86_64",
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
-        "build_number": 20260309182415,
-        "version_string": "0.3.14"
-      }
-    },
     {
       "dependencies": [
         "core"
@@ -3662,9 +2867,7 @@
         "gcloud-crc32c-darwin-x86_64",
         "gcloud-crc32c-linux-arm",
         "gcloud-crc32c-linux-x86",
-        "gcloud-crc32c-linux-x86_64",
-        "gcloud-crc32c-windows-x86",
-        "gcloud-crc32c-windows-x86_64"
+        "gcloud-crc32c-linux-x86_64"
       ],
       "details": {
         "description": "Command line tool that calculates CRC32C hashes on local files.",
@@ -3683,8 +2886,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -3863,74 +3065,6 @@
         "version_string": "1.0.0"
       }
     },
-    {
-      "data": {
-        "checksum": "1b4f1fe769807106e5dac8f684a20587d5c28c9615c90db31284660e329edc43",
-        "contents_checksum": "880ceb265b3c04cacafbb22c2abf8e7b188af4a3352d8310faed6419cd79993b",
-        "size": 1550255,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20260424041539.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "gcloud-crc32c"
-      ],
-      "details": {
-        "description": "Command line tool that calculates CRC32C hashes on local files.",
-        "display_name": "Google Cloud CRC32C Hash Tool (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "gcloud-crc32c-windows-x86",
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
-        "build_number": 20260424041539,
-        "version_string": "1.0.0"
-      }
-    },
-    {
-      "data": {
-        "checksum": "f6d498b68a667e5e0ce8849f4d72230ae84d1b8c6d61ea70bb1333596b67f229",
-        "contents_checksum": "293b57b50e20dce38e73028f556dd86fafa194cc3d49bee255702418a553a115",
-        "size": 1617351,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20260424041539.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "gcloud-crc32c"
-      ],
-      "details": {
-        "description": "Command line tool that calculates CRC32C hashes on local files.",
-        "display_name": "Google Cloud CRC32C Hash Tool (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "gcloud-crc32c-windows-x86_64",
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
-        "build_number": 20260424041539,
-        "version_string": "1.0.0"
-      }
-    },
     {
       "data": {
         "checksum": "48ab2f1108df52ef8f9fdfe1243dc33cccad3268aab4bcb29541b90b30e92bb7",
@@ -3944,9 +3078,7 @@
         "gcloud-deps-darwin-x86",
         "gcloud-deps-darwin-x86_64",
         "gcloud-deps-linux-x86",
-        "gcloud-deps-linux-x86_64",
-        "gcloud-deps-windows-x86",
-        "gcloud-deps-windows-x86_64"
+        "gcloud-deps-linux-x86_64"
       ],
       "details": {
         "description": "Set of third_party gcloud cli dependencies.",
@@ -4002,79 +3134,9 @@
     {
       "data": {
         "checksum": "6935f9a74112a8e4b1479d5d0016e4ab311324d3143fc03c9c5309595b22792f",
-        "contents_checksum": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
-        "size": 105,
-        "source": "components/google-cloud-sdk-gcloud-deps-darwin-x86_64-20210416153011.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "core",
-        "gcloud-deps"
-      ],
-      "details": {
-        "description": "Set of third_party gcloud cli dependencies.",
-        "display_name": "gcloud cli dependencies (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "gcloud-deps-darwin-x86_64",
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
-        "build_number": 20210416153011,
-        "version_string": "2021.04.16"
-      }
-    },
-    {
-      "data": {
-        "checksum": "b4f579ee674cc273abb8043ada9579976b4bc46cbbe44633d91355331f5a058c",
-        "contents_checksum": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
-        "size": 101,
-        "source": "components/google-cloud-sdk-gcloud-deps-linux-x86-20210416153011.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "core",
-        "gcloud-deps"
-      ],
-      "details": {
-        "description": "Set of third_party gcloud cli dependencies.",
-        "display_name": "gcloud cli dependencies (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "gcloud-deps-linux-x86",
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
-        "build_number": 20210416153011,
-        "version_string": "2021.04.16"
-      }
-    },
-    {
-      "data": {
-        "checksum": "685b7bb8f41d7958efc2ed4d0b7f73056150b2e201663520804a4828e2b18213",
-        "contents_checksum": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
-        "size": 104,
-        "source": "components/google-cloud-sdk-gcloud-deps-linux-x86_64-20210416153011.tar.gz",
+        "contents_checksum": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
+        "size": 105,
+        "source": "components/google-cloud-sdk-gcloud-deps-darwin-x86_64-20210416153011.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4086,7 +3148,7 @@
         "display_name": "gcloud cli dependencies (Platform Specific)"
       },
       "gdu_only": false,
-      "id": "gcloud-deps-linux-x86_64",
+      "id": "gcloud-deps-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
@@ -4095,7 +3157,7 @@
           "x86_64"
         ],
         "operating_systems": [
-          "LINUX"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -4106,10 +3168,10 @@
     },
     {
       "data": {
-        "checksum": "3b1bff61b17e0d3dcde7520d9fc1cf9252d21d1c67ce44f843a0cbb5c5a30439",
+        "checksum": "b4f579ee674cc273abb8043ada9579976b4bc46cbbe44633d91355331f5a058c",
         "contents_checksum": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
-        "size": 103,
-        "source": "components/google-cloud-sdk-gcloud-deps-windows-x86-20210416153011.tar.gz",
+        "size": 101,
+        "source": "components/google-cloud-sdk-gcloud-deps-linux-x86-20210416153011.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4121,7 +3183,7 @@
         "display_name": "gcloud cli dependencies (Platform Specific)"
       },
       "gdu_only": false,
-      "id": "gcloud-deps-windows-x86",
+      "id": "gcloud-deps-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
@@ -4130,7 +3192,7 @@
           "x86"
         ],
         "operating_systems": [
-          "WINDOWS"
+          "LINUX"
         ]
       },
       "platform_required": false,
@@ -4141,10 +3203,10 @@
     },
     {
       "data": {
-        "checksum": "b3198f563ee7e6af472b1d934db648c94e805ab7561c80ca0ac569b2a65b7cba",
+        "checksum": "685b7bb8f41d7958efc2ed4d0b7f73056150b2e201663520804a4828e2b18213",
         "contents_checksum": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
-        "size": 106,
-        "source": "components/google-cloud-sdk-gcloud-deps-windows-x86_64-20210416153011.tar.gz",
+        "size": 104,
+        "source": "components/google-cloud-sdk-gcloud-deps-linux-x86_64-20210416153011.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4156,7 +3218,7 @@
         "display_name": "gcloud cli dependencies (Platform Specific)"
       },
       "gdu_only": false,
-      "id": "gcloud-deps-windows-x86_64",
+      "id": "gcloud-deps-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
@@ -4165,7 +3227,7 @@
           "x86_64"
         ],
         "operating_systems": [
-          "WINDOWS"
+          "LINUX"
         ]
       },
       "platform_required": false,
@@ -4190,10 +3252,8 @@
       "is_required": false,
       "platform": {
         "operating_systems": [
-          "CYGWIN",
           "LINUX",
-          "MACOSX",
-          "MSYS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -4225,10 +3285,8 @@
       "is_required": false,
       "platform": {
         "operating_systems": [
-          "CYGWIN",
           "LINUX",
-          "MACOSX",
-          "MSYS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -4243,9 +3301,7 @@
         "gke-gcloud-auth-plugin-darwin-x86_64",
         "gke-gcloud-auth-plugin-linux-arm",
         "gke-gcloud-auth-plugin-linux-x86",
-        "gke-gcloud-auth-plugin-linux-x86_64",
-        "gke-gcloud-auth-plugin-windows-x86",
-        "gke-gcloud-auth-plugin-windows-x86_64"
+        "gke-gcloud-auth-plugin-linux-x86_64"
       ],
       "details": {
         "description": "The auth plugin for Kubectl on GKE.",
@@ -4264,8 +3320,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -4444,74 +3499,6 @@
         "version_string": "0.5.15"
       }
     },
-    {
-      "data": {
-        "checksum": "4b510a9dd75910b08b635561245b91a8860b29336aa23f3b22a3f85f19ececec",
-        "contents_checksum": "3f3f17cfbbdee9cedd19ec92ee615f5c087395a4a72e5a4ffa1317949c9c8c22",
-        "size": 3921847,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20260522195849.tar.gz",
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
-      "id": "gke-gcloud-auth-plugin-windows-x86",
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
-        "build_number": 20260522195849,
-        "version_string": "0.5.15"
-      }
-    },
-    {
-      "data": {
-        "checksum": "790f083118d440b0aea63e7952a410e556011185f4fb1cecdea201661e24cfbd",
-        "contents_checksum": "6eb6578c4e15d8d1b2b434289f7da45922b1d714fa85e092249aaea788aa5bac",
-        "size": 4003072,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20260522195849.tar.gz",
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
-        "build_number": 20260522195849,
-        "version_string": "0.5.15"
-      }
-    },
     {
       "data": {
         "checksum": "7547324a1843fa88f7ac9f21692bc489e3c3390fd77d875bb225745111ae5cc9",
@@ -4522,8 +3509,7 @@
       },
       "dependencies": [
         "core",
-        "gsutil-nix",
-        "gsutil-win"
+        "gsutil-nix"
       ],
       "details": {
         "description": "Provides the gsutil tool for interacting with Google Cloud Storage.",
@@ -4564,42 +3550,8 @@
       "is_required": false,
       "platform": {
         "operating_systems": [
-          "CYGWIN",
           "LINUX",
-          "MACOSX",
-          "MSYS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20260424041539,
-        "version_string": "5.36"
-      }
-    },
-    {
-      "data": {
-        "checksum": "d3a447517eb87490a3321cbbf6ccc61e1dede82e0780a45ce285e27038676a5e",
-        "contents_checksum": "586bb04007ace9f46492928751bd1b5a2d89619f6432b81c4d297d13d5d5fcb4",
-        "size": 4085,
-        "source": "components/google-cloud-sdk-gsutil-win-20260424041539.tar.gz",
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
-      "gdu_only": true,
-      "id": "gsutil-win",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "operating_systems": [
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -4958,9 +3910,7 @@
         "kubectl-darwin-x86_64",
         "kubectl-linux-arm",
         "kubectl-linux-x86",
-        "kubectl-linux-x86_64",
-        "kubectl-windows-x86",
-        "kubectl-windows-x86_64"
+        "kubectl-linux-x86_64"
       ],
       "details": {
         "description": "Provides kubectl executables.",
@@ -5158,8 +4108,7 @@
         "kubectl-oidc-darwin-arm",
         "kubectl-oidc-darwin-x86_64",
         "kubectl-oidc-linux-arm",
-        "kubectl-oidc-linux-x86_64",
-        "kubectl-oidc-windows-x86_64"
+        "kubectl-oidc-linux-x86_64"
       ],
       "details": {
         "description": "Configure kubectl with OIDC credentials for GKE clusters.",
@@ -5177,8 +4126,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -5323,114 +4271,6 @@
         "version_string": "1.5.2"
       }
     },
-    {
-      "data": {
-        "checksum": "08a4227e2a4dfe5b2705ee13b373fcf60aeb4d7dadd41a0369e6f0bf74cb42e4",
-        "contents_checksum": "1ae49f76894d3e0a58928547123e2eed1bdb4e4020bb940a1af6dbcd2b7c9500",
-        "size": 28645446,
-        "source": "components/google-cloud-sdk-kubectl-oidc-windows-x86_64-20260130130055.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "kubectl-oidc"
-      ],
-      "details": {
-        "description": "Configure kubectl with OIDC credentials for GKE clusters.",
-        "display_name": "kubectl-oidc (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "kubectl-oidc-windows-x86_64",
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
-        "build_number": 20260130130055,
-        "version_string": "1.5.2"
-      }
-    },
-    {
-      "data": {
-        "checksum": "320f2edd5ecb28cc40ef918b6a654e7eeb8dcef09772f946cdcc6261a5ba9163",
-        "contents_checksum": "63ad4c48c27f009bc038bdf5dc5c717a28241d7a8c7a916cbac85c75c6ebf69b",
-        "size": 135749599,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20260515041400.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "gke-gcloud-auth-plugin",
-        "kubectl"
-      ],
-      "details": {
-        "description": "Provides kubectl executables.",
-        "display_name": "kubectl (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "kubectl-windows-x86",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86"
-        ],
-        "operating_systems": [
-          "CYGWIN",
-          "MSYS",
-          "WINDOWS"
-        ]
-      },
-      "platform_required": true,
-      "version": {
-        "build_number": 20260515041400,
-        "version_string": "1.35.3"
-      }
-    },
-    {
-      "data": {
-        "checksum": "fcf232d2d0fef2fc206c551430bd37ab6ce25674c78c8ce45a7d37d235e82d95",
-        "contents_checksum": "811c2af8bf2a8f70a06825e27a5881c9c8375946d56b1ddd4c2ca4d10e7d21a9",
-        "size": 142462897,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20260515041400.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "gke-gcloud-auth-plugin",
-        "kubectl"
-      ],
-      "details": {
-        "description": "Provides kubectl executables.",
-        "display_name": "kubectl (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "kubectl-windows-x86_64",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86_64"
-        ],
-        "operating_systems": [
-          "CYGWIN",
-          "MSYS",
-          "WINDOWS"
-        ]
-      },
-      "platform_required": true,
-      "version": {
-        "build_number": 20260515041400,
-        "version_string": "1.35.3"
-      }
-    },
     {
       "dependencies": [
         "kustomize-darwin-arm",
@@ -5772,8 +4612,7 @@
         "log-streaming-darwin-arm",
         "log-streaming-darwin-x86_64",
         "log-streaming-linux-arm",
-        "log-streaming-linux-x86_64",
-        "log-streaming-windows-x86_64"
+        "log-streaming-linux-x86_64"
       ],
       "details": {
         "description": "Provides log streaming services.",
@@ -5791,8 +4630,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -5937,40 +4775,6 @@
         "version_string": "0.3.2"
       }
     },
-    {
-      "data": {
-        "checksum": "d94f824c8aa3ff17b55c9d136f03f31c83fdc10d4d8095d8bcb0e45300525d39",
-        "contents_checksum": "37093fa51ae1027dca94a18f2dd25856bf68f672fb5ab2637b0da316994ce4d4",
-        "size": 18840645,
-        "source": "components/google-cloud-sdk-log-streaming-windows-x86_64-20260123145558.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "log-streaming"
-      ],
-      "details": {
-        "description": "Provides log streaming services.",
-        "display_name": "Log Streaming (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "log-streaming-windows-x86_64",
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
-        "build_number": 20260123145558,
-        "version_string": "0.3.2"
-      }
-    },
     {
       "data": {
         "checksum": "0c7d88c9fa9842b7f4cec0b040a7a17abeafb45821dffa99bbf2d6b93170a9c6",
@@ -6003,8 +4807,7 @@
         "minikube-darwin-arm",
         "minikube-darwin-x86_64",
         "minikube-linux-arm",
-        "minikube-linux-x86_64",
-        "minikube-windows-x86_64"
+        "minikube-linux-x86_64"
       ],
       "details": {
         "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
@@ -6022,8 +4825,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -6104,42 +4906,8 @@
       "data": {
         "checksum": "7b4a515437695b7e2fa8b8b4eb55dc0410c50af7a6077c5e130e7b054588535a",
         "contents_checksum": "c72eb7b44a552ceeb8dfbf80585591687bf31240f9ad13063f352f66feaea657",
-        "size": 46196842,
-        "source": "components/google-cloud-sdk-minikube-linux-arm-20260309182415.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "minikube"
-      ],
-      "details": {
-        "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
-        "display_name": "Minikube (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "minikube-linux-arm",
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
-        "build_number": 20260309182415,
-        "version_string": "1.38.1"
-      }
-    },
-    {
-      "data": {
-        "checksum": "0fa86242ace88377d199eb2aab158a99225f89dd663c02201e659755aaade1e8",
-        "contents_checksum": "5c23b4c858ed8e2d88eeeb878f3c2e47ef9096a68171bfa5ec7d0a3c152fc7fc",
-        "size": 48368820,
-        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20260309182415.tar.gz",
+        "size": 46196842,
+        "source": "components/google-cloud-sdk-minikube-linux-arm-20260309182415.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6150,13 +4918,13 @@
         "display_name": "Minikube (Platform Specific)"
       },
       "gdu_only": false,
-      "id": "minikube-linux-x86_64",
+      "id": "minikube-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
       "platform": {
         "architectures": [
-          "x86_64"
+          "arm"
         ],
         "operating_systems": [
           "LINUX"
@@ -6170,10 +4938,10 @@
     },
     {
       "data": {
-        "checksum": "9927aeda9b8fa5b1dffe2a39246dc59b76cd0f18dfac7cce34375a240fde2cfa",
-        "contents_checksum": "3722edeebbd262020df9c82159b2791e4f7a6bf10ba7e5e1c5d25745384b4186",
-        "size": 50286208,
-        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20260309182415.tar.gz",
+        "checksum": "0fa86242ace88377d199eb2aab158a99225f89dd663c02201e659755aaade1e8",
+        "contents_checksum": "5c23b4c858ed8e2d88eeeb878f3c2e47ef9096a68171bfa5ec7d0a3c152fc7fc",
+        "size": 48368820,
+        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20260309182415.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6184,7 +4952,7 @@
         "display_name": "Minikube (Platform Specific)"
       },
       "gdu_only": false,
-      "id": "minikube-windows-x86_64",
+      "id": "minikube-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
       "is_required": false,
@@ -6193,7 +4961,7 @@
           "x86_64"
         ],
         "operating_systems": [
-          "WINDOWS"
+          "LINUX"
         ]
       },
       "platform_required": false,
@@ -6304,8 +5072,7 @@
         "package-go-module-darwin-arm",
         "package-go-module-darwin-x86_64",
         "package-go-module-linux-arm",
-        "package-go-module-linux-x86_64",
-        "package-go-module-windows-x86_64"
+        "package-go-module-linux-x86_64"
       ],
       "details": {
         "description": "Package a Go module zip file from Go source code.",
@@ -6323,8 +5090,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -6469,40 +5235,6 @@
         "version_string": "1.0.0"
       }
     },
-    {
-      "data": {
-        "checksum": "3cb772ddebddb8a8058c8ee7232aee210dc4322e96e37d44cb2753cf58b7a0c6",
-        "contents_checksum": "a0959d41bb14452f9e5e3195e13eb3feb0e2699a44a15b407a3ab2dda6f29df1",
-        "size": 975567,
-        "source": "components/google-cloud-sdk-package-go-module-windows-x86_64-20250314151217.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "package-go-module"
-      ],
-      "details": {
-        "description": "Package a Go module zip file from Go source code.",
-        "display_name": "Artifact Registry Go Module Package Helper (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "package-go-module-windows-x86_64",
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
-        "build_number": 20250314151217,
-        "version_string": "1.0.0"
-      }
-    },
     {
       "dependencies": [
         "kpt",
@@ -6585,9 +5317,7 @@
         "run-compose-darwin-x86_64",
         "run-compose-linux-arm",
         "run-compose-linux-x86",
-        "run-compose-linux-x86_64",
-        "run-compose-windows-x86",
-        "run-compose-windows-x86_64"
+        "run-compose-linux-x86_64"
       ],
       "details": {
         "description": "Provides run-compose executable.",
@@ -6606,8 +5336,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -6786,74 +5515,6 @@
         "version_string": "0.1.15"
       }
     },
-    {
-      "data": {
-        "checksum": "48742e820e5e3aeb128a666236caf6085acde90c450a6615cfd06aa735ff3811",
-        "contents_checksum": "42571239b239d89d14fa7b87b40ee15ef25a72f414c24aac6a82ed420755ece8",
-        "size": 5809871,
-        "source": "components/google-cloud-sdk-run-compose-windows-x86-20260403133411.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "run-compose"
-      ],
-      "details": {
-        "description": "Provides run-compose executable.",
-        "display_name": "Run Compose (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "run-compose-windows-x86",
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
-        "build_number": 20260403133411,
-        "version_string": "0.1.15"
-      }
-    },
-    {
-      "data": {
-        "checksum": "d6148357ff1a10b7816eafa189b419c980e1848c29a86751d940402e0d975307",
-        "contents_checksum": "42571239b239d89d14fa7b87b40ee15ef25a72f414c24aac6a82ed420755ece8",
-        "size": 5809874,
-        "source": "components/google-cloud-sdk-run-compose-windows-x86_64-20260403133411.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "run-compose"
-      ],
-      "details": {
-        "description": "Provides run-compose executable.",
-        "display_name": "Run Compose (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "run-compose-windows-x86_64",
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
-        "build_number": 20260403133411,
-        "version_string": "0.1.15"
-      }
-    },
     {
       "dependencies": [
         "sbom-extractor-linux-arm",
@@ -6957,8 +5618,7 @@
         "skaffold-darwin-arm",
         "skaffold-darwin-x86_64",
         "skaffold-linux-arm",
-        "skaffold-linux-x86_64",
-        "skaffold-windows-x86_64"
+        "skaffold-linux-x86_64"
       ],
       "details": {
         "description": "Provides skaffold executable.  See https://skaffold.dev/",
@@ -6976,8 +5636,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -7126,48 +5785,12 @@
         "version_string": "2.21.0"
       }
     },
-    {
-      "data": {
-        "checksum": "63d026c7a7e628995ef5ab8a9290a0c2d333edfb8082c83de58b2c525b613d05",
-        "contents_checksum": "cd3fbe30a1756d171124afd8cdf6b990f967e5f2ce591ba6ff61c12945c04c67",
-        "size": 34089352,
-        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20260522195849.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "kubectl",
-        "skaffold"
-      ],
-      "details": {
-        "description": "Provides skaffold executable.  See https://skaffold.dev/",
-        "display_name": "Skaffold (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "skaffold-windows-x86_64",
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
-        "build_number": 20260522195849,
-        "version_string": "2.21.0"
-      }
-    },
     {
       "dependencies": [
         "spanner-cli-darwin-arm",
         "spanner-cli-darwin-x86_64",
         "spanner-cli-linux-arm",
-        "spanner-cli-linux-x86_64",
-        "spanner-cli-windows-x86_64"
+        "spanner-cli-linux-x86_64"
       ],
       "details": {
         "description": "An interactive shell for Spanner.",
@@ -7185,8 +5808,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -7331,46 +5953,11 @@
         "version_string": "1.0.4"
       }
     },
-    {
-      "data": {
-        "checksum": "7a34cf40e2ee818530b58baf8027f3fd2569b589b4e71e173a644c0b699a014c",
-        "contents_checksum": "5ec67dbf21d54d6d3d006db15b7362250b61e9b1ed00b213c234ba85d29b54bf",
-        "size": 14246906,
-        "source": "components/google-cloud-sdk-spanner-cli-windows-x86_64-20251212160114.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "spanner-cli"
-      ],
-      "details": {
-        "description": "An interactive shell for Spanner.",
-        "display_name": "Spanner Cli (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "spanner-cli-windows-x86_64",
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
-        "build_number": 20251212160114,
-        "version_string": "1.0.4"
-      }
-    },
     {
       "dependencies": [
         "spanner-migration-tool-darwin-arm",
         "spanner-migration-tool-darwin-x86_64",
-        "spanner-migration-tool-linux-x86_64",
-        "spanner-migration-tool-windows-x86_64"
+        "spanner-migration-tool-linux-x86_64"
       ],
       "details": {
         "description": "Performs database migrations to Cloud Spanner databases.",
@@ -7388,8 +5975,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -7500,102 +6086,12 @@
         "version_string": "4.0.0"
       }
     },
-    {
-      "data": {
-        "checksum": "ed781ca871ee8a0a9b54df41da1cc03d047590e6a74c8717cc4a365b336a0c4b",
-        "contents_checksum": "48dc3e96a825a9e5a50ce367a13f51cc77f483255831473cd515c4b815db189a",
-        "size": 47709901,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20260522195849.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "spanner-migration-tool"
-      ],
-      "details": {
-        "description": "Performs database migrations to Cloud Spanner databases.",
-        "display_name": "Spanner migration tool (Platform Specific)"
-      },
-      "gdu_only": true,
-      "id": "spanner-migration-tool-windows-x86_64",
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
-        "build_number": 20260522195849,
-        "version_string": "4.0.0"
-      }
-    },
-    {
-      "dependencies": [
-        "ssh-tools-windows"
-      ],
-      "details": {
-        "description": "Provides Windows command line ssh tools.",
-        "display_name": "Windows command line ssh tools"
-      },
-      "gdu_only": false,
-      "id": "ssh-tools",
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
-        "build_number": 0,
-        "version_string": ""
-      }
-    },
-    {
-      "data": {
-        "checksum": "616b251f0ef9daf38ac151c622403fd0563ac378cedaa20cf3132a75be05249a",
-        "contents_checksum": "a7771f6c72699f4212a02b3d53b23b20c9d223f13791e5b0988792d56fcd85d4",
-        "size": 3782047,
-        "source": "components/google-cloud-sdk-ssh-tools-windows-20260522195849.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "ssh-tools"
-      ],
-      "details": {
-        "description": "Provides Windows command line ssh tools.",
-        "display_name": "Windows command line ssh tools (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "ssh-tools-windows",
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
-        "build_number": 20260522195849,
-        "version_string": ""
-      }
-    },
     {
       "dependencies": [
         "terraform-tools-darwin-arm",
         "terraform-tools-darwin-x86_64",
         "terraform-tools-linux-arm",
-        "terraform-tools-linux-x86_64",
-        "terraform-tools-windows-x86_64"
+        "terraform-tools-linux-x86_64"
       ],
       "details": {
         "description": "Tools for working with Terraform data",
@@ -7613,8 +6109,7 @@
         ],
         "operating_systems": [
           "LINUX",
-          "MACOSX",
-          "WINDOWS"
+          "MACOSX"
         ]
       },
       "platform_required": false,
@@ -7759,40 +6254,6 @@
         "version_string": "0.12.3"
       }
     },
-    {
-      "data": {
-        "checksum": "d84f60a583b1845d4ae79f0bb942f5f20eb2668aa3fa9368b1d6a095b34a94cd",
-        "contents_checksum": "29e175392b2203d2208419510a151a1cce3d8cd16bb9d2626e287f7d2c3b2b75",
-        "size": 69845077,
-        "source": "components/google-cloud-sdk-terraform-tools-windows-x86_64-20250411141747.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "terraform-tools"
-      ],
-      "details": {
-        "description": "Tools for working with Terraform data",
-        "display_name": "Terraform Tools (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "terraform-tools-windows-x86_64",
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
-        "build_number": 20250411141747,
-        "version_string": "0.12.3"
-      }
-    },
     {
       "data": {
         "checksum": "57d3959ff5bd088846d14a555aaf51e7783d3ecfd946ef4739544d28950f2710",
diff --git a/pkgs/by-name/go/google-cloud-sdk/update.sh b/pkgs/by-name/go/google-cloud-sdk/update.sh
index e8f3caf832f8..ed0d0e233d49 100755
--- a/pkgs/by-name/go/google-cloud-sdk/update.sh
+++ b/pkgs/by-name/go/google-cloud-sdk/update.sh
@@ -47,10 +47,35 @@ EOF
 
 } > "${PACKAGE_DIR}/data.nix"
 
-# nixpkgs uses its own Python wrapper; do not generate bundled Python components.
+# nixpkgs uses its own Python and only installs Linux/Darwin components.
+# Drop unsupported component metadata to reduce the generated JSON file size.
 curl -s "${CHANNEL_URL}/components-v${VERSION}.json" | jq '
+    def is_bundled_python_component:
+      .id | startswith("bundled-python3");
+
+    def is_unsupported_os_only_component:
+      (.platform.operating_systems // []) as $oses
+      | ($oses | length > 0)
+      and ([$oses[] | select(. == "LINUX" or . == "MACOSX")] | length == 0);
+
+    def is_unsupported_component:
+      is_bundled_python_component or is_unsupported_os_only_component;
+
+    (.components | map(select(is_unsupported_component) | .id)) as $dropped
+    |
+    def drop_unsupported_dependencies:
+      .dependencies = ((.dependencies // []) | map(. as $dep | select($dropped | index($dep) | not)));
+
+    def drop_unsupported_operating_systems:
+      if .platform.operating_systems then
+        .platform.operating_systems |= map(select(. == "LINUX" or . == "MACOSX"))
+      else
+        .
+      end;
+
     .components |= map(
-      select(.id | startswith("bundled-python3") | not)
-      | .dependencies = ((.dependencies // []) | map(select(startswith("bundled-python3") | not)))
+      select(is_unsupported_component | not)
+      | drop_unsupported_dependencies
+      | drop_unsupported_operating_systems
     )
 ' > "${PACKAGE_DIR}/components.json"
