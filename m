From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv.test-suite: bf29939be4d269fd -> 7fb1f87547f5d4c6
Date: Thu, 09 Apr 2026 13:38:56 +0000
Message-ID: <508331.patch.a3fab50f8ee9@nixpkgs.nixlore.dev>
In-Reply-To: <508331@nixpkgs.nixlore.dev>
References: <508331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508331/commits/a3fab50f8ee9bf243276d055d4bd3e4cf50ce99d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/repo.json | 1678 +++++++++---------
 1 file changed, 802 insertions(+), 876 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index ce9701d123ec..58a1311e91de 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -12,7 +12,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-10",
@@ -23,8 +23,7 @@
         "type-details": {
           "api-level:0": "10",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -91,7 +90,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-11",
@@ -102,8 +101,7 @@
         "type-details": {
           "api-level:0": "11",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -156,7 +154,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-12",
@@ -167,8 +165,7 @@
         "type-details": {
           "api-level:0": "12",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -233,7 +230,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-12",
@@ -244,8 +241,7 @@
         "type-details": {
           "api-level:0": "12",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -280,7 +276,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-13",
@@ -291,8 +287,7 @@
         "type-details": {
           "api-level:0": "13",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -357,7 +352,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-13",
@@ -368,8 +363,7 @@
         "type-details": {
           "api-level:0": "13",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -404,7 +398,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-14",
@@ -415,8 +409,7 @@
         "type-details": {
           "api-level:0": "14",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -483,7 +476,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-15",
@@ -494,8 +487,7 @@
         "type-details": {
           "api-level:0": "15",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -576,7 +568,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-16",
@@ -587,8 +579,7 @@
         "type-details": {
           "api-level:0": "16",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -669,7 +660,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-17",
@@ -680,8 +671,7 @@
         "type-details": {
           "api-level:0": "17",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -762,7 +752,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-18",
@@ -773,8 +763,7 @@
         "type-details": {
           "api-level:0": "18",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -855,7 +844,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-19",
@@ -866,8 +855,7 @@
         "type-details": {
           "api-level:0": "19",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -948,7 +936,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-21",
@@ -959,8 +947,7 @@
         "type-details": {
           "api-level:0": "21",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -1041,7 +1028,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-22",
@@ -1052,8 +1039,7 @@
         "type-details": {
           "api-level:0": "22",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -1145,8 +1131,7 @@
         "type-details": {
           "api-level:0": "23",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -1227,7 +1212,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-24",
@@ -1238,8 +1223,7 @@
         "type-details": {
           "api-level:0": "24",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -1320,7 +1304,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-25",
@@ -1331,8 +1315,7 @@
         "type-details": {
           "api-level:0": "23",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -1413,7 +1396,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-3",
@@ -1424,8 +1407,7 @@
         "type-details": {
           "api-level:0": "3",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -1478,7 +1460,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-4",
@@ -1489,8 +1471,7 @@
         "type-details": {
           "api-level:0": "4",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -1543,7 +1524,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-5",
@@ -1554,8 +1535,7 @@
         "type-details": {
           "api-level:0": "5",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -1608,7 +1588,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-6",
@@ -1619,8 +1599,7 @@
         "type-details": {
           "api-level:0": "6",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -1673,7 +1652,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-7",
@@ -1684,8 +1663,7 @@
         "type-details": {
           "api-level:0": "7",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -1738,7 +1716,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-8",
@@ -1749,8 +1727,7 @@
         "type-details": {
           "api-level:0": "8",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -1803,7 +1780,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-9",
@@ -1814,8 +1791,7 @@
         "type-details": {
           "api-level:0": "9",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns8:addonDetailsType"
           },
@@ -1869,7 +1845,7 @@
         }
       ],
       "displayName": "Android Support Repository",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-android-m2repository",
       "path": "extras/android/m2repository",
@@ -1900,7 +1876,7 @@
         }
       ],
       "displayName": "Android Emulator hypervisor driver (installer)",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-Android_Emulator_Hypervisor_Driver",
       "path": "extras/google/Android_Emulator_Hypervisor_Driver",
@@ -1931,7 +1907,7 @@
         }
       ],
       "displayName": "Google AdMob Ads SDK",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-admob_ads_sdk",
       "path": "extras/google/admob_ads_sdk",
@@ -1960,7 +1936,7 @@
         }
       ],
       "displayName": "Google Analytics App Tracking SDK",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-analytics_sdk_v2",
       "path": "extras/google/analytics_sdk_v2",
@@ -2010,7 +1986,7 @@
         }
       ],
       "displayName": "Android Auto Desktop Head Unit Emulator",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-auto",
       "path": "extras/google/auto",
@@ -2036,7 +2012,7 @@
         }
       ],
       "displayName": "Google Cloud Messaging for Android Library",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-gcm",
       "path": "extras/google/gcm",
@@ -2072,7 +2048,7 @@
         }
       },
       "displayName": "Google Play services",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services",
       "path": "extras/google/google_play_services",
@@ -2101,7 +2077,7 @@
         }
       ],
       "displayName": "Google Play services for Froyo",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services_froyo",
       "path": "extras/google/google_play_services_froyo",
@@ -2130,7 +2106,7 @@
         }
       ],
       "displayName": "Google Play Instant Development SDK (Deprecated)",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-instantapps",
       "path": "extras/google/instantapps",
@@ -2168,7 +2144,7 @@
         }
       },
       "displayName": "Google Repository",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-m2repository",
       "path": "extras/google/m2repository",
@@ -2197,7 +2173,7 @@
         }
       ],
       "displayName": "Google Play APK Expansion library",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-market_apk_expansion",
       "path": "extras/google/market_apk_expansion",
@@ -2226,7 +2202,7 @@
         }
       ],
       "displayName": "Google Play Licensing Library",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-market_licensing",
       "path": "extras/google/market_licensing",
@@ -2239,8 +2215,7 @@
           "xsi:type": "ns8:extraDetailsType"
         },
         "vendor:0": {
-          "display:1": {
-          },
+          "display:1": {},
           "id:0": "google"
         }
       }
@@ -2256,7 +2231,7 @@
         }
       ],
       "displayName": "Android Auto API Simulators",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-simulators",
       "path": "extras/google/simulators",
@@ -2285,7 +2260,7 @@
         }
       ],
       "displayName": "Google USB Driver",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-usb_driver",
       "path": "extras/google/usb_driver",
@@ -2314,7 +2289,7 @@
         }
       ],
       "displayName": "Google Web Driver",
-      "last-available-day": 20549,
+      "last-available-day": 20552,
       "license": "android-sdk-license",
       "name": "extras-google-webdriver",
       "path": "extras/google/webdriver",
@@ -2984,7 +2959,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-10-default-armeabi-v7a",
           "path": "system-images/android-10/default/armeabi-v7a",
@@ -3001,13 +2976,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -3030,7 +3003,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-10-default-x86",
           "path": "system-images/android-10/default/x86",
@@ -3047,13 +3020,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -3078,7 +3049,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-armeabi-v7a",
           "path": "system-images/android-10/google_apis/armeabi-v7a",
@@ -3130,7 +3101,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-x86",
           "path": "system-images/android-10/google_apis/x86",
@@ -3179,7 +3150,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-14-default-armeabi-v7a",
           "path": "system-images/android-14/default/armeabi-v7a",
@@ -3196,13 +3167,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -3229,7 +3198,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-15-default-armeabi-v7a",
           "path": "system-images/android-15/default/armeabi-v7a",
@@ -3246,13 +3215,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -3275,7 +3242,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-15-default-x86",
           "path": "system-images/android-15/default/x86",
@@ -3292,13 +3259,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -3323,7 +3288,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-armeabi-v7a",
           "path": "system-images/android-15/google_apis/armeabi-v7a",
@@ -3375,7 +3340,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-x86",
           "path": "system-images/android-15/google_apis/x86",
@@ -3431,7 +3396,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-16-default-armeabi-v7a",
           "path": "system-images/android-16/default/armeabi-v7a",
@@ -3448,13 +3413,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -3470,7 +3433,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "mips-android-sysimage-license",
           "name": "system-image-16-default-mips",
           "path": "system-images/android-16/default/mips",
@@ -3487,13 +3450,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -3516,7 +3477,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-16-default-x86",
           "path": "system-images/android-16/default/x86",
@@ -3533,13 +3494,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -3564,7 +3523,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-armeabi-v7a",
           "path": "system-images/android-16/google_apis/armeabi-v7a",
@@ -3616,7 +3575,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-x86",
           "path": "system-images/android-16/google_apis/x86",
@@ -3672,7 +3631,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-17-default-armeabi-v7a",
           "path": "system-images/android-17/default/armeabi-v7a",
@@ -3689,13 +3648,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -3711,7 +3668,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "mips-android-sysimage-license",
           "name": "system-image-17-default-mips",
           "path": "system-images/android-17/default/mips",
@@ -3728,13 +3685,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -3757,7 +3712,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-17-default-x86",
           "path": "system-images/android-17/default/x86",
@@ -3811,7 +3766,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-armeabi-v7a",
           "path": "system-images/android-17/google_apis/armeabi-v7a",
@@ -3863,7 +3818,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-x86",
           "path": "system-images/android-17/google_apis/x86",
@@ -3919,7 +3874,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-18-default-armeabi-v7a",
           "path": "system-images/android-18/default/armeabi-v7a",
@@ -3936,13 +3891,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -3965,7 +3918,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-18-default-x86",
           "path": "system-images/android-18/default/x86",
@@ -3982,13 +3935,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -4013,7 +3964,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-armeabi-v7a",
           "path": "system-images/android-18/google_apis/armeabi-v7a",
@@ -4065,7 +4016,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-x86",
           "path": "system-images/android-18/google_apis/x86",
@@ -4121,7 +4072,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-19-default-armeabi-v7a",
           "path": "system-images/android-19/default/armeabi-v7a",
@@ -4138,13 +4089,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -4167,7 +4116,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-19-default-x86",
           "path": "system-images/android-19/default/x86",
@@ -4184,13 +4133,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -4215,7 +4162,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-armeabi-v7a",
           "path": "system-images/android-19/google_apis/armeabi-v7a",
@@ -4267,7 +4214,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-x86",
           "path": "system-images/android-19/google_apis/x86",
@@ -4316,7 +4263,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-armeabi-v7a",
           "path": "system-images/android-21/android-tv/armeabi-v7a",
@@ -4353,7 +4300,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-x86",
           "path": "system-images/android-21/android-tv/x86",
@@ -4392,7 +4339,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-21-default-arm64-v8a",
           "path": "system-images/android-21/default/arm64-v8a",
@@ -4409,13 +4356,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -4438,7 +4383,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-21-default-armeabi-v7a",
           "path": "system-images/android-21/default/armeabi-v7a",
@@ -4455,13 +4400,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -4484,7 +4427,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86",
           "path": "system-images/android-21/default/x86",
@@ -4501,13 +4444,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -4530,7 +4471,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86_64",
           "path": "system-images/android-21/default/x86_64",
@@ -4547,13 +4488,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -4571,7 +4510,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-arm64-v8a",
           "path": "system-images/android-21/google_apis/arm64-v8a",
@@ -4623,7 +4562,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-armeabi-v7a",
           "path": "system-images/android-21/google_apis/armeabi-v7a",
@@ -4675,7 +4614,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86",
           "path": "system-images/android-21/google_apis/x86",
@@ -4727,7 +4666,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86_64",
           "path": "system-images/android-21/google_apis/x86_64",
@@ -4776,7 +4715,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-22-android-tv-x86",
           "path": "system-images/android-22/android-tv/x86",
@@ -4815,7 +4754,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-22-default-arm64-v8a",
           "path": "system-images/android-22/default/arm64-v8a",
@@ -4832,13 +4771,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -4861,7 +4798,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-22-default-armeabi-v7a",
           "path": "system-images/android-22/default/armeabi-v7a",
@@ -4878,13 +4815,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -4907,7 +4842,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86",
           "path": "system-images/android-22/default/x86",
@@ -4924,13 +4859,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -4953,7 +4886,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86_64",
           "path": "system-images/android-22/default/x86_64",
@@ -4970,13 +4903,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -4994,7 +4925,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-arm64-v8a",
           "path": "system-images/android-22/google_apis/arm64-v8a",
@@ -5046,7 +4977,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-armeabi-v7a",
           "path": "system-images/android-22/google_apis/armeabi-v7a",
@@ -5098,7 +5029,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86",
           "path": "system-images/android-22/google_apis/x86",
@@ -5150,7 +5081,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86_64",
           "path": "system-images/android-22/google_apis/x86_64",
@@ -5199,7 +5130,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-armeabi-v7a",
           "path": "system-images/android-23/android-tv/armeabi-v7a",
@@ -5243,7 +5174,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-x86",
           "path": "system-images/android-23/android-tv/x86",
@@ -5282,7 +5213,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-23-default-arm64-v8a",
           "path": "system-images/android-23/default/arm64-v8a",
@@ -5299,13 +5230,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -5328,7 +5257,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-23-default-armeabi-v7a",
           "path": "system-images/android-23/default/armeabi-v7a",
@@ -5345,13 +5274,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -5374,7 +5301,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86",
           "path": "system-images/android-23/default/x86",
@@ -5391,13 +5318,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -5420,7 +5345,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86_64",
           "path": "system-images/android-23/default/x86_64",
@@ -5437,13 +5362,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -5461,7 +5384,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-arm64-v8a",
           "path": "system-images/android-23/google_apis/arm64-v8a",
@@ -5513,7 +5436,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-armeabi-v7a",
           "path": "system-images/android-23/google_apis/armeabi-v7a",
@@ -5565,7 +5488,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86",
           "path": "system-images/android-23/google_apis/x86",
@@ -5617,7 +5540,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86_64",
           "path": "system-images/android-23/google_apis/x86_64",
@@ -5673,7 +5596,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-24-android-tv-x86",
           "path": "system-images/android-24/android-tv/x86",
@@ -5712,7 +5635,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-24-default-arm64-v8a",
           "path": "system-images/android-24/default/arm64-v8a",
@@ -5729,13 +5652,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -5745,8 +5666,8 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "e22c47afd06398b35f2705ca2e7fa85323351568",
-              "size": 782997866,
+              "sha1": "3454546b4eed2d6c3dd06d47757d6da9f4176033",
+              "size": 283677512,
               "url": "https://dl.google.com/android/repository/sys-img/android/armeabi-v7a-24_r07.zip"
             }
           ],
@@ -5758,7 +5679,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-24-default-armeabi-v7a",
           "path": "system-images/android-24/default/armeabi-v7a",
@@ -5775,13 +5696,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -5804,7 +5723,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86",
           "path": "system-images/android-24/default/x86",
@@ -5821,13 +5740,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -5850,7 +5767,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86_64",
           "path": "system-images/android-24/default/x86_64",
@@ -5867,13 +5784,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -5898,7 +5813,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-arm64-v8a",
           "path": "system-images/android-24/google_apis/arm64-v8a",
@@ -5950,7 +5865,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86",
           "path": "system-images/android-24/google_apis/x86",
@@ -6002,7 +5917,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86_64",
           "path": "system-images/android-24/google_apis/x86_64",
@@ -6056,7 +5971,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis_playstore-x86",
           "path": "system-images/android-24/google_apis_playstore/x86",
@@ -6112,7 +6027,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-25-android-tv-x86",
           "path": "system-images/android-25/android-tv/x86",
@@ -6158,7 +6073,7 @@
             }
           },
           "displayName": "Android Wear ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-armeabi-v7a",
           "path": "system-images/android-25/android-wear/armeabi-v7a",
@@ -6202,7 +6117,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-x86",
           "path": "system-images/android-25/android-wear/x86",
@@ -6241,7 +6156,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-25-default-arm64-v8a",
           "path": "system-images/android-25/default/arm64-v8a",
@@ -6258,13 +6173,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -6287,7 +6200,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86",
           "path": "system-images/android-25/default/x86",
@@ -6304,13 +6217,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -6333,7 +6244,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86_64",
           "path": "system-images/android-25/default/x86_64",
@@ -6350,13 +6261,11 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             },
             "tag:2": {
-              "display:1": {
-              },
+              "display:1": {},
               "id:0": "default"
             }
           }
@@ -6374,7 +6283,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-arm64-v8a",
           "path": "system-images/android-25/google_apis/arm64-v8a",
@@ -6426,7 +6335,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-armeabi-v7a",
           "path": "system-images/android-25/google_apis/armeabi-v7a",
@@ -6478,7 +6387,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86",
           "path": "system-images/android-25/google_apis/x86",
@@ -6530,7 +6439,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86_64",
           "path": "system-images/android-25/google_apis/x86_64",
@@ -6584,7 +6493,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis_playstore-x86",
           "path": "system-images/android-25/google_apis_playstore/x86",
@@ -6655,7 +6564,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-android-tv-x86",
           "path": "system-images/android-26/android-tv/x86",
@@ -6701,7 +6610,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-26-android-wear-x86",
           "path": "system-images/android-26/android-wear/x86",
@@ -6752,7 +6661,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-26-default-arm64-v8a",
           "path": "system-images/android-26/default/arm64-v8a",
@@ -6796,7 +6705,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86",
           "path": "system-images/android-26/default/x86",
@@ -6840,7 +6749,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86_64",
           "path": "system-images/android-26/default/x86_64",
@@ -6891,7 +6800,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-arm64-v8a",
           "path": "system-images/android-26/google_apis/arm64-v8a",
@@ -6958,7 +6867,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86",
           "path": "system-images/android-26/google_apis/x86",
@@ -7025,7 +6934,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86_64",
           "path": "system-images/android-26/google_apis/x86_64",
@@ -7094,7 +7003,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-google_apis_playstore-x86",
           "path": "system-images/android-26/google_apis_playstore/x86",
@@ -7150,7 +7059,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-27-android-tv-x86",
           "path": "system-images/android-27/android-tv/x86",
@@ -7201,7 +7110,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-27-default-arm64-v8a",
           "path": "system-images/android-27/default/arm64-v8a",
@@ -7245,7 +7154,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86",
           "path": "system-images/android-27/default/x86",
@@ -7289,7 +7198,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86_64",
           "path": "system-images/android-27/default/x86_64",
@@ -7340,7 +7249,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-arm64-v8a",
           "path": "system-images/android-27/google_apis/arm64-v8a",
@@ -7407,7 +7316,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-x86",
           "path": "system-images/android-27/google_apis/x86",
@@ -7476,7 +7385,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis_playstore-x86",
           "path": "system-images/android-27/google_apis_playstore/x86",
@@ -7537,7 +7446,7 @@
             }
           },
           "displayName": "Automotive Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-28-android-automotive-playstore-x86",
           "path": "system-images/android-28/android-automotive-playstore/x86",
@@ -7582,7 +7491,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-android-tv-x86",
           "path": "system-images/android-28/android-tv/x86",
@@ -7628,7 +7537,7 @@
             }
           },
           "displayName": "Wear OS Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-28-android-wear-x86",
           "path": "system-images/android-28/android-wear/x86",
@@ -7679,7 +7588,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-28-default-arm64-v8a",
           "path": "system-images/android-28/default/arm64-v8a",
@@ -7716,7 +7625,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86",
           "path": "system-images/android-28/default/x86",
@@ -7753,7 +7662,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86_64",
           "path": "system-images/android-28/default/x86_64",
@@ -7804,7 +7713,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-arm64-v8a",
           "path": "system-images/android-28/google_apis/arm64-v8a",
@@ -7871,7 +7780,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis-x86",
           "path": "system-images/android-28/google_apis/x86",
@@ -7938,7 +7847,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-x86_64",
           "path": "system-images/android-28/google_apis/x86_64",
@@ -7997,7 +7906,7 @@
             }
           },
           "displayName": "Google ARM64-V8a Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-28/google_apis_playstore/arm64-v8a",
@@ -8064,7 +7973,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86",
           "path": "system-images/android-28/google_apis_playstore/x86",
@@ -8131,7 +8040,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86_64",
           "path": "system-images/android-28/google_apis_playstore/x86_64",
@@ -8192,7 +8101,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-29-android-automotive-playstore-x86",
           "path": "system-images/android-29/android-automotive-playstore/x86",
@@ -8252,7 +8161,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-29-android-tv-x86",
           "path": "system-images/android-29/android-tv/x86",
@@ -8291,7 +8200,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-29-default-arm64-v8a",
           "path": "system-images/android-29/default/arm64-v8a",
@@ -8354,7 +8263,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86",
           "path": "system-images/android-29/default/x86",
@@ -8417,7 +8326,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86_64",
           "path": "system-images/android-29/default/x86_64",
@@ -8468,7 +8377,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis-arm64-v8a",
           "path": "system-images/android-29/google_apis/arm64-v8a",
@@ -8525,7 +8434,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86",
           "path": "system-images/android-29/google_apis/x86",
@@ -8582,7 +8491,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86_64",
           "path": "system-images/android-29/google_apis/x86_64",
@@ -8641,7 +8550,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-29/google_apis_playstore/arm64-v8a",
@@ -8722,7 +8631,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86",
           "path": "system-images/android-29/google_apis_playstore/x86",
@@ -8803,7 +8712,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86_64",
           "path": "system-images/android-29/google_apis_playstore/x86_64",
@@ -8864,7 +8773,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-30-android-automotive-playstore-x86_64",
           "path": "system-images/android-30/android-automotive-playstore/x86_64",
@@ -8924,7 +8833,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-android-tv-x86",
           "path": "system-images/android-30/android-tv/x86",
@@ -8970,7 +8879,7 @@
             }
           },
           "displayName": "China version of Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-arm64-v8a",
           "path": "system-images/android-30/android-wear-cn/arm64-v8a",
@@ -9014,7 +8923,7 @@
             }
           },
           "displayName": "China version of Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-x86",
           "path": "system-images/android-30/android-wear-cn/x86",
@@ -9053,7 +8962,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-30-default-arm64-v8a",
           "path": "system-images/android-30/default/arm64-v8a",
@@ -9102,7 +9011,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-30-default-x86_64",
           "path": "system-images/android-30/default/x86_64",
@@ -9153,7 +9062,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis-arm64-v8a",
           "path": "system-images/android-30/google_apis/arm64-v8a",
@@ -9220,7 +9129,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86",
           "path": "system-images/android-30/google_apis/x86",
@@ -9287,7 +9196,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86_64",
           "path": "system-images/android-30/google_apis/x86_64",
@@ -9353,7 +9262,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-30/google_apis_playstore/arm64-v8a",
@@ -9434,7 +9343,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis_playstore-x86",
           "path": "system-images/android-30/google_apis_playstore/x86",
@@ -9515,7 +9424,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-x86_64",
           "path": "system-images/android-30/google_apis_playstore/x86_64",
@@ -9586,7 +9495,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-arm64-v8a",
           "path": "system-images/android-31/android-tv/arm64-v8a",
@@ -9645,7 +9554,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-x86",
           "path": "system-images/android-31/android-tv/x86",
@@ -9696,7 +9605,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-31-default-arm64-v8a",
           "path": "system-images/android-31/default/arm64-v8a",
@@ -9745,7 +9654,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-31-default-x86_64",
           "path": "system-images/android-31/default/x86_64",
@@ -9806,7 +9715,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis-arm64-v8a",
           "path": "system-images/android-31/google_apis/arm64-v8a",
@@ -9873,7 +9782,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-31-google_apis-x86_64",
           "path": "system-images/android-31/google_apis/x86_64",
@@ -9949,7 +9858,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-31/google_apis_playstore/arm64-v8a",
@@ -10016,7 +9925,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-x86_64",
           "path": "system-images/android-31/google_apis_playstore/x86_64",
@@ -10077,7 +9986,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-32/android-automotive-playstore/arm64-v8a",
@@ -10130,7 +10039,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-x86_64",
           "path": "system-images/android-32/android-automotive-playstore/x86_64",
@@ -10185,7 +10094,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-32-default-arm64-v8a",
           "path": "system-images/android-32/default/arm64-v8a",
@@ -10234,7 +10143,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-32-default-x86_64",
           "path": "system-images/android-32/default/x86_64",
@@ -10295,7 +10204,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis-arm64-v8a",
           "path": "system-images/android-32/google_apis/arm64-v8a",
@@ -10362,7 +10271,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis-x86_64",
           "path": "system-images/android-32/google_apis/x86_64",
@@ -10438,7 +10347,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-32/google_apis_playstore/arm64-v8a",
@@ -10519,7 +10428,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis_playstore-x86_64",
           "path": "system-images/android-32/google_apis_playstore/x86_64",
@@ -10580,7 +10489,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-arm64-v8a",
           "path": "system-images/android-33/android-automotive/arm64-v8a",
@@ -10633,7 +10542,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-x86_64",
           "path": "system-images/android-33/android-automotive/x86_64",
@@ -10698,7 +10607,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-arm64-v8a",
           "path": "system-images/android-33/android-tv/arm64-v8a",
@@ -10757,7 +10666,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-x86",
           "path": "system-images/android-33/android-tv/x86",
@@ -10803,7 +10712,7 @@
             }
           },
           "displayName": "Wear OS 4 ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-arm64-v8a",
           "path": "system-images/android-33/android-wear/arm64-v8a",
@@ -10847,7 +10756,7 @@
             }
           },
           "displayName": "Wear OS 4 Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-x86_64",
           "path": "system-images/android-33/android-wear/x86_64",
@@ -10898,7 +10807,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-33-default-arm64-v8a",
           "path": "system-images/android-33/default/arm64-v8a",
@@ -10947,7 +10856,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-33-default-x86_64",
           "path": "system-images/android-33/default/x86_64",
@@ -11008,7 +10917,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis-arm64-v8a",
           "path": "system-images/android-33/google_apis/arm64-v8a",
@@ -11075,7 +10984,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis-x86_64",
           "path": "system-images/android-33/google_apis/x86_64",
@@ -11144,7 +11053,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33/google_apis_playstore/arm64-v8a",
@@ -11211,7 +11120,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis_playstore-x86_64",
           "path": "system-images/android-33/google_apis_playstore/x86_64",
@@ -11286,7 +11195,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33-ext4/google_apis_playstore/arm64-v8a",
@@ -11335,7 +11244,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-33x-google_apis_playstore-x86_64",
           "path": "system-images/android-33-ext4/google_apis_playstore/x86_64",
@@ -11398,7 +11307,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-arm64-v8a",
           "path": "system-images/android-34/android-tv/arm64-v8a",
@@ -11458,7 +11367,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-x86",
           "path": "system-images/android-34/android-tv/x86",
@@ -11498,7 +11407,7 @@
             }
           ],
           "displayName": "Wear OS 5 ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-arm64-v8a",
           "path": "system-images/android-34/android-wear/arm64-v8a",
@@ -11535,7 +11444,7 @@
             }
           ],
           "displayName": "Wear OS 5 Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-x86_64",
           "path": "system-images/android-34/android-wear/x86_64",
@@ -11586,7 +11495,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-34-default-arm64-v8a",
           "path": "system-images/android-34/default/arm64-v8a",
@@ -11635,7 +11544,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-34-default-x86_64",
           "path": "system-images/android-34/default/x86_64",
@@ -11696,7 +11605,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis-arm64-v8a",
           "path": "system-images/android-34/google_apis/arm64-v8a",
@@ -11764,7 +11673,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis-x86_64",
           "path": "system-images/android-34/google_apis/x86_64",
@@ -11834,7 +11743,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34/google_apis_playstore/arm64-v8a",
@@ -11903,7 +11812,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis_playstore-x86_64",
           "path": "system-images/android-34/google_apis_playstore/x86_64",
@@ -11966,7 +11875,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive/arm64-v8a",
@@ -12019,7 +11928,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-x86_64",
           "path": "system-images/android-34-ext9/android-automotive/x86_64",
@@ -12088,7 +11997,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34-ext12/google_apis_playstore/arm64-v8a",
@@ -12137,7 +12046,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-34x-google_apis_playstore-x86_64",
           "path": "system-images/android-34-ext12/google_apis_playstore/x86_64",
@@ -12178,7 +12087,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-arm64-v8a",
           "path": "system-images/android-35/android-wear/arm64-v8a",
@@ -12210,7 +12119,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-x86_64",
           "path": "system-images/android-35/android-wear/x86_64",
@@ -12256,7 +12165,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-35-default-arm64-v8a",
           "path": "system-images/android-35/default/arm64-v8a",
@@ -12301,7 +12210,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-35-default-x86_64",
           "path": "system-images/android-35/default/x86_64",
@@ -12348,7 +12257,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis-arm64-v8a",
           "path": "system-images/android-35/google_apis/arm64-v8a",
@@ -12406,7 +12315,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis-x86_64",
           "path": "system-images/android-35/google_apis/x86_64",
@@ -12466,7 +12375,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore/arm64-v8a",
@@ -12524,7 +12433,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore-x86_64",
           "path": "system-images/android-35/google_apis_playstore/x86_64",
@@ -12584,7 +12493,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-page_size_16kb-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore_ps16k/arm64-v8a",
@@ -12646,7 +12555,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-35-page_size_16kb-x86_64",
           "path": "system-images/android-35/google_apis_playstore_ps16k/x86_64",
@@ -12712,7 +12621,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-arm64-v8a",
           "path": "system-images/android-35-ext15/android-automotive/arm64-v8a",
@@ -12765,7 +12674,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-x86_64",
           "path": "system-images/android-35-ext15/android-automotive/x86_64",
@@ -12808,7 +12717,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-arm64-v8a",
           "path": "system-images/android-35-ext15/android-wear/arm64-v8a",
@@ -12841,7 +12750,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-x86_64",
           "path": "system-images/android-35-ext15/android-wear/x86_64",
@@ -12888,7 +12797,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis/arm64-v8a",
@@ -12937,7 +12846,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis-x86_64",
           "path": "system-images/android-35-ext15/google_apis/x86_64",
@@ -12988,7 +12897,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis_playstore/arm64-v8a",
@@ -13037,7 +12946,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis_playstore-x86_64",
           "path": "system-images/android-35-ext15/google_apis_playstore/x86_64",
@@ -13090,7 +12999,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-arm64-v8a",
           "path": "system-images/android-36/android-tv/arm64-v8a",
@@ -13135,7 +13044,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-x86",
           "path": "system-images/android-36/android-tv/x86",
@@ -13170,7 +13079,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-arm64-v8a",
           "path": "system-images/android-36/android-wear-signed/arm64-v8a",
@@ -13203,7 +13112,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-x86_64",
           "path": "system-images/android-36/android-wear-signed/x86_64",
@@ -13250,7 +13159,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36-default-arm64-v8a",
           "path": "system-images/android-36/default/arm64-v8a",
@@ -13295,7 +13204,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36-default-x86_64",
           "path": "system-images/android-36/default/x86_64",
@@ -13342,7 +13251,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis-arm64-v8a",
           "path": "system-images/android-36/google_apis/arm64-v8a",
@@ -13391,7 +13300,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis-x86_64",
           "path": "system-images/android-36/google_apis/x86_64",
@@ -13442,7 +13351,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore/arm64-v8a",
@@ -13491,7 +13400,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_playstore-x86_64",
           "path": "system-images/android-36/google_apis_playstore/x86_64",
@@ -13542,7 +13451,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-page_size_16kb-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore_ps16k/arm64-v8a",
@@ -13595,7 +13504,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36-page_size_16kb-x86_64",
           "path": "system-images/android-36/google_apis_playstore_ps16k/x86_64",
@@ -13640,7 +13549,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-arm64-v8a",
           "path": "system-images/android-36.1/android-wear-signed/arm64-v8a",
@@ -13673,7 +13582,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-x86_64",
           "path": "system-images/android-36.1/android-wear-signed/x86_64",
@@ -13720,7 +13629,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_ps16k/arm64-v8a",
@@ -13778,7 +13687,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis-x86_64",
           "path": "system-images/android-36.1/google_apis_ps16k/x86_64",
@@ -13838,7 +13747,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/arm64-v8a",
@@ -13896,7 +13805,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_playstore-x86_64",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/x86_64",
@@ -14066,7 +13975,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis/arm64-v8a",
@@ -14115,7 +14024,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis-x86_64",
           "path": "system-images/android-36-ext19/google_apis/x86_64",
@@ -14166,7 +14075,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis_playstore/arm64-v8a",
@@ -14215,7 +14124,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis_playstore-x86_64",
           "path": "system-images/android-36-ext19/google_apis_playstore/x86_64",
@@ -14268,7 +14177,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_ps16k/arm64-v8a",
@@ -14325,7 +14234,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis-x86_64",
           "path": "system-images/android-37.0/google_apis_ps16k/x86_64",
@@ -14384,7 +14293,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/arm64-v8a",
@@ -14441,7 +14350,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_playstore-x86_64",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/x86_64",
@@ -14502,7 +14411,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-Baklava-google_apis-arm64-v8a",
           "path": "system-images/android-36.0-Baklava/google_apis/arm64-v8a",
@@ -14552,7 +14461,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-Baklava-google_apis-x86_64",
           "path": "system-images/android-36.0-Baklava/google_apis/x86_64",
@@ -14604,7 +14513,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-Baklava-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36.0-Baklava/google_apis_playstore/arm64-v8a",
@@ -14654,7 +14563,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-Baklava-google_apis_playstore-x86_64",
           "path": "system-images/android-36.0-Baklava/google_apis_playstore/x86_64",
@@ -14706,7 +14615,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-Baklava-page_size_16kb-arm64-v8a",
           "path": "system-images/android-36.0-Baklava/google_apis_playstore_ps16k/arm64-v8a",
@@ -14760,7 +14669,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-Baklava-page_size_16kb-x86_64",
           "path": "system-images/android-36.0-Baklava/google_apis_playstore_ps16k/x86_64",
@@ -14818,13 +14727,13 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis-arm64-v8a",
           "path": "system-images/android-CANARY/google_apis_ps16k/arm64-v8a",
           "revision": "CANARY-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "9"
+            "major:0": "10"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -14881,13 +14790,13 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis-x86_64",
           "path": "system-images/android-CANARY/google_apis_ps16k/x86_64",
           "revision": "CANARY-google_apis-x86_64",
           "revision-details": {
-            "major:0": "9"
+            "major:0": "10"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -14946,13 +14855,13 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-CANARY/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "CANARY-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "9"
+            "major:0": "10"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -15009,13 +14918,13 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis_playstore-x86_64",
           "path": "system-images/android-CANARY/google_apis_playstore_ps16k/x86_64",
           "revision": "CANARY-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "9"
+            "major:0": "10"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -15074,7 +14983,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-page_size_16kb-arm64-v8a",
           "path": "system-images/android-36.0-CANARY/google_apis_playstore_ps16k/arm64-v8a",
@@ -15128,7 +15037,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-preview-license",
           "name": "system-image-CANARY-page_size_16kb-x86_64",
           "path": "system-images/android-36.0-CANARY/google_apis_playstore_ps16k/x86_64",
@@ -15186,7 +15095,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis-arm64-v8a",
           "path": "system-images/android-CinnamonBun/google_apis_ps16k/arm64-v8a",
@@ -15244,7 +15153,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis-x86_64",
           "path": "system-images/android-CinnamonBun/google_apis_ps16k/x86_64",
@@ -15304,7 +15213,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-CinnamonBun/google_apis_playstore_ps16k/arm64-v8a",
@@ -15362,7 +15271,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20549,
+          "last-available-day": 20552,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis_playstore-x86_64",
           "path": "system-images/android-CinnamonBun/google_apis_playstore_ps16k/x86_64",
@@ -15620,10 +15529,8 @@
       }
     },
     "UpsideDownCake": {
-      "google_apis": {
-      },
-      "google_apis_playstore": {
-      }
+      "google_apis": {},
+      "google_apis_playstore": {}
     },
     "UpsideDownCakePrivacySandbox": {
       "google_apis_playstore": {
@@ -15982,9 +15889,9 @@
     "platform-tools": "37.0.0",
     "platforms": "37.0",
     "skiaparser": "8",
-    "sources": "36.1",
+    "sources": "37.0",
     "tools": "26.1.1",
-    "fingerprint": "bf29939be4d269fd"
+    "fingerprint": "7fb1f87547f5d4c6"
   },
   "licenses": {
     "android-googletv-license": [
@@ -16052,7 +15959,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 17",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16101,7 +16008,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16150,7 +16057,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16199,7 +16106,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16248,7 +16155,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16297,7 +16204,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16346,7 +16253,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16395,7 +16302,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16444,7 +16351,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/19.1.0",
@@ -16492,7 +16399,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 20",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/20.0.0",
@@ -16540,7 +16447,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16589,7 +16496,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16638,7 +16545,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16687,7 +16594,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16736,7 +16643,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16785,7 +16692,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/21.1.2",
@@ -16833,7 +16740,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16882,7 +16789,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/22.0.1",
@@ -16930,7 +16837,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16979,7 +16886,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.1",
@@ -17027,7 +16934,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.2",
@@ -17075,7 +16982,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.3",
@@ -17123,7 +17030,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.0",
@@ -17171,7 +17078,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.1",
@@ -17219,7 +17126,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.2",
@@ -17267,7 +17174,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.3",
@@ -17315,7 +17222,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.0",
@@ -17363,7 +17270,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.1",
@@ -17411,7 +17318,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.2",
@@ -17459,7 +17366,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.3",
@@ -17507,7 +17414,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.0",
@@ -17555,7 +17462,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.1",
@@ -17603,7 +17510,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.2",
@@ -17651,7 +17558,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.3",
@@ -17699,7 +17606,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.0",
@@ -17747,7 +17654,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.1",
@@ -17795,7 +17702,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.2",
@@ -17843,7 +17750,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.3",
@@ -17891,7 +17798,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.0",
@@ -17939,7 +17846,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17989,7 +17896,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -18039,7 +17946,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.1",
@@ -18087,7 +17994,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.2",
@@ -18135,7 +18042,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.3",
@@ -18183,7 +18090,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.0",
@@ -18231,7 +18138,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -18281,7 +18188,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -18331,7 +18238,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -18381,7 +18288,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.1",
@@ -18429,7 +18336,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.2",
@@ -18477,7 +18384,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.3",
@@ -18525,7 +18432,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.0",
@@ -18573,7 +18480,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.1",
@@ -18621,7 +18528,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.2",
@@ -18669,7 +18576,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.3",
@@ -18710,7 +18617,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 31",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/31.0.0",
@@ -18751,7 +18658,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/32.0.0",
@@ -18792,7 +18699,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32.1-rc1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/32.1.0-rc1",
@@ -18834,7 +18741,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.0",
@@ -18875,7 +18782,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.1",
@@ -18916,7 +18823,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.2",
@@ -18957,7 +18864,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.3",
@@ -18998,7 +18905,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0",
@@ -19039,7 +18946,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc1",
@@ -19081,7 +18988,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc2",
@@ -19123,7 +19030,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc3",
@@ -19165,7 +19072,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0",
@@ -19206,7 +19113,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc1",
@@ -19248,7 +19155,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc2",
@@ -19290,7 +19197,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc3",
@@ -19332,7 +19239,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc4",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc4",
@@ -19374,7 +19281,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35.0.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.1",
@@ -19415,7 +19322,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0",
@@ -19456,7 +19363,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc1",
@@ -19498,7 +19405,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc3",
@@ -19540,7 +19447,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc4",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc4",
@@ -19582,7 +19489,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc5",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc5",
@@ -19624,7 +19531,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0",
@@ -19665,7 +19572,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1-rc1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0-rc1",
@@ -19707,7 +19614,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0",
@@ -19748,7 +19655,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc1",
@@ -19790,7 +19697,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc2",
@@ -19841,7 +19748,7 @@
           }
         ],
         "displayName": "CMake 3.10.2.4988404",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.10.2.4988404",
@@ -19882,7 +19789,7 @@
           }
         ],
         "displayName": "CMake 3.18.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.18.1",
@@ -19923,7 +19830,7 @@
           }
         ],
         "displayName": "CMake 3.22.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.22.1",
@@ -19964,7 +19871,7 @@
           }
         ],
         "displayName": "CMake 3.30.3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.3",
@@ -20005,7 +19912,7 @@
           }
         ],
         "displayName": "CMake 3.30.4",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.4",
@@ -20046,7 +19953,7 @@
           }
         ],
         "displayName": "CMake 3.30.5",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.5",
@@ -20087,7 +19994,7 @@
           }
         ],
         "displayName": "CMake 3.31.0",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.0",
@@ -20128,7 +20035,7 @@
           }
         ],
         "displayName": "CMake 3.31.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.1",
@@ -20169,7 +20076,7 @@
           }
         ],
         "displayName": "CMake 3.31.4",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.4",
@@ -20210,7 +20117,7 @@
           }
         ],
         "displayName": "CMake 3.31.5",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.5",
@@ -20251,7 +20158,7 @@
           }
         ],
         "displayName": "CMake 3.31.6",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.6",
@@ -20299,7 +20206,7 @@
           }
         ],
         "displayName": "CMake 3.6.4111459",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.6.4111459",
@@ -20340,7 +20247,7 @@
           }
         ],
         "displayName": "CMake 4.0.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.2",
@@ -20381,7 +20288,7 @@
           }
         ],
         "displayName": "CMake 4.0.3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.3",
@@ -20422,7 +20329,7 @@
           }
         ],
         "displayName": "CMake 4.1.0",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.0",
@@ -20463,7 +20370,7 @@
           }
         ],
         "displayName": "CMake 4.1.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.1",
@@ -20504,7 +20411,7 @@
           }
         ],
         "displayName": "CMake 4.1.2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.2",
@@ -20547,7 +20454,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/1.0",
@@ -20587,7 +20494,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/10.0",
@@ -20627,7 +20534,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/11.0",
@@ -20667,7 +20574,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/12.0",
@@ -20707,7 +20614,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0",
@@ -20747,7 +20654,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0-rc01",
@@ -20788,7 +20695,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/14.0-alpha01",
@@ -20829,7 +20736,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0",
@@ -20869,7 +20776,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0-alpha01",
@@ -20910,7 +20817,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/17.0",
@@ -20950,7 +20857,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0",
@@ -20990,7 +20897,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0-alpha01",
@@ -21031,7 +20938,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "obsolete": "true",
@@ -21072,7 +20979,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/2.1",
@@ -21112,7 +21019,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/20.0",
@@ -21152,7 +21059,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/3.0",
@@ -21192,7 +21099,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/4.0",
@@ -21232,7 +21139,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/5.0",
@@ -21272,7 +21179,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/6.0",
@@ -21312,7 +21219,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/7.0",
@@ -21352,7 +21259,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/8.0",
@@ -21392,7 +21299,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/9.0",
@@ -22725,7 +22632,7 @@
           }
         ],
         "displayName": "Android Emulator",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "emulator",
         "path": "emulator",
@@ -22788,15 +22695,63 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
-      }
-    },
-    "extras": {
-      "2.0": {
+      },
+      "36.6.3": {
         "archives": [
           {
-            "os": "macosx",
-            "sha1": "d4d12a2173fef608ad62b94fed3a112bfa146759",
-            "size": 8030009,
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "4d1ddbbcc6d708fd933b08931163182e0e205ad0",
+            "size": 347008218,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-15142779.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "a3718deefc7d16ef3376626807cebcadb73ca5f4",
+            "size": 462646251,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-15142779.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "a46e8160288ff40dd2768536fa70f2d5f13a67ce",
+            "size": 396370301,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-15142779.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "8f5ff31b854cf4f9eaf15c1b571148240edfcaf4",
+            "size": 428894868,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-15142779.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20552,
+        "license": "android-sdk-preview-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "36.6.3",
+        "revision-details": {
+          "major:0": "36",
+          "micro:2": "3",
+          "minor:1": "6"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      }
+    },
+    "extras": {
+      "2.0": {
+        "archives": [
+          {
+            "os": "macosx",
+            "sha1": "d4d12a2173fef608ad62b94fed3a112bfa146759",
+            "size": 8030009,
             "url": "https://dl.google.com/android/repository/desktop-head-unit-darwin-x64_r02.0.zip"
           },
           {
@@ -22913,7 +22868,7 @@
           }
         },
         "displayName": "NDK (Side by side) 16.1.4479499",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/16.1.4479499",
@@ -22975,7 +22930,7 @@
           }
         },
         "displayName": "NDK (Side by side) 17.2.4988734",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/17.2.4988734",
@@ -23037,7 +22992,7 @@
           }
         },
         "displayName": "NDK (Side by side) 18.1.5063045",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/18.1.5063045",
@@ -23099,7 +23054,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.0.5232133",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "obsolete": "true",
@@ -23162,7 +23117,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.2.5345600",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/19.2.5345600",
@@ -23224,7 +23179,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5392854",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -23288,7 +23243,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5471264",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -23352,7 +23307,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5594570",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.0.5594570",
@@ -23414,7 +23369,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.1.5948944",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.1.5948944",
@@ -23462,7 +23417,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6011959",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.0.6011959",
@@ -23511,7 +23466,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6113669",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.0.6113669",
@@ -23559,7 +23514,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6210238",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6210238",
@@ -23615,7 +23570,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6273396",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6273396",
@@ -23671,7 +23626,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6352462",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.1.6352462",
@@ -23726,7 +23681,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6363665",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6363665",
@@ -23782,7 +23737,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.2.6472646",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.2.6472646",
@@ -23837,7 +23792,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.3.6528147",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.3.6528147",
@@ -23892,7 +23847,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.4.7075529",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.4.7075529",
@@ -23947,7 +23902,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.6917172",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/22.0.6917172",
@@ -24003,7 +23958,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.7026061",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.0.7026061",
@@ -24058,7 +24013,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.1.7171670",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.1.7171670",
@@ -24113,7 +24068,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7123448",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7123448",
@@ -24169,7 +24124,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7196353",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7196353",
@@ -24225,7 +24180,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7272597",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7272597",
@@ -24281,7 +24236,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7344513",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7344513",
@@ -24330,7 +24285,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7421159",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7421159",
@@ -24379,7 +24334,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7530507",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7530507",
@@ -24428,7 +24383,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7599858",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.0.7599858",
@@ -24476,7 +24431,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.1.7779620",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.1.7779620",
@@ -24524,7 +24479,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.2.8568313",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.2.8568313",
@@ -24572,7 +24527,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7856742",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7856742",
@@ -24621,7 +24576,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7956693",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7956693",
@@ -24670,7 +24625,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8079956",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.8079956",
@@ -24719,7 +24674,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8215888",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/24.0.8215888",
@@ -24767,7 +24722,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8151533",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8151533",
@@ -24816,7 +24771,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8221429",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8221429",
@@ -24865,7 +24820,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8355429",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8355429",
@@ -24914,7 +24869,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8528842",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8528842",
@@ -24963,7 +24918,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8775105",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.0.8775105",
@@ -25011,7 +24966,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.1.8937393",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.1.8937393",
@@ -25059,7 +25014,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.2.9519653",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.2.9519653",
@@ -25107,7 +25062,7 @@
           }
         },
         "displayName": "NDK (Side by side) 26.0.10404224",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10404224",
@@ -25149,7 +25104,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10636728",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10636728",
@@ -25191,7 +25146,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10792818",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.0.10792818",
@@ -25232,7 +25187,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.1.10909125",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.1.10909125",
@@ -25273,7 +25228,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.2.11394342",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.2.11394342",
@@ -25314,7 +25269,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.3.11579264",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.3.11579264",
@@ -25355,7 +25310,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11718014",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11718014",
@@ -25397,7 +25352,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11902837",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11902837",
@@ -25439,7 +25394,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.12077973",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.0.12077973",
@@ -25480,7 +25435,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.1.12297006",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.1.12297006",
@@ -25521,7 +25476,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.2.12479018",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.2.12479018",
@@ -25562,7 +25517,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.3.13750724",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.3.13750724",
@@ -25603,7 +25558,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12433566",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12433566",
@@ -25645,7 +25600,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12674087",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12674087",
@@ -25687,7 +25642,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12916984",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12916984",
@@ -25729,7 +25684,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.13004108",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.0.13004108",
@@ -25770,7 +25725,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.1.13356709",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.1.13356709",
@@ -25811,7 +25766,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.2.13676358",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.2.13676358",
@@ -25852,7 +25807,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13113456",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13113456",
@@ -25894,7 +25849,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13599879",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13599879",
@@ -25936,7 +25891,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13846066",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13846066",
@@ -25978,7 +25933,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14033849",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.14033849",
@@ -26020,7 +25975,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14206865",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/29.0.14206865",
@@ -26061,7 +26016,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.14904198",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.14904198",
@@ -26126,7 +26081,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26188,7 +26143,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26250,7 +26205,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26312,7 +26267,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -26375,7 +26330,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26437,7 +26392,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -26501,7 +26456,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -26565,7 +26520,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26627,7 +26582,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26675,7 +26630,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26724,7 +26679,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26772,7 +26727,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26828,7 +26783,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26884,7 +26839,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26939,7 +26894,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26995,7 +26950,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27050,7 +27005,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27105,7 +27060,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27160,7 +27115,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27216,7 +27171,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27271,7 +27226,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27326,7 +27281,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27382,7 +27337,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27438,7 +27393,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27494,7 +27449,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27512,8 +27467,7 @@
         }
       }
     },
-    "patcher": {
-    },
+    "patcher": {},
     "platform-tools": {
       "35.0.1": {
         "archives": [
@@ -27742,7 +27696,7 @@
           }
         ],
         "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platform-tools",
         "path": "platform-tools",
@@ -27771,7 +27725,7 @@
           }
         ],
         "displayName": "Android SDK Platform 10",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-10",
@@ -27782,8 +27736,7 @@
         "type-details": {
           "api-level:0": "10",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -27810,7 +27763,7 @@
           }
         ],
         "displayName": "Android SDK Platform 11",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-11",
@@ -27821,8 +27774,7 @@
         "type-details": {
           "api-level:0": "11",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -27849,7 +27801,7 @@
           }
         ],
         "displayName": "Android SDK Platform 12",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-12",
@@ -27860,8 +27812,7 @@
         "type-details": {
           "api-level:0": "12",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -27888,7 +27839,7 @@
           }
         ],
         "displayName": "Android SDK Platform 13",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-13",
@@ -27899,8 +27850,7 @@
         "type-details": {
           "api-level:0": "13",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -27927,7 +27877,7 @@
           }
         ],
         "displayName": "Android SDK Platform 14",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-14",
@@ -27938,8 +27888,7 @@
         "type-details": {
           "api-level:0": "14",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -27966,7 +27915,7 @@
           }
         ],
         "displayName": "Android SDK Platform 15",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-15",
@@ -27977,8 +27926,7 @@
         "type-details": {
           "api-level:0": "15",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28005,7 +27953,7 @@
           }
         ],
         "displayName": "Android SDK Platform 16",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-16",
@@ -28016,8 +27964,7 @@
         "type-details": {
           "api-level:0": "16",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28044,7 +27991,7 @@
           }
         ],
         "displayName": "Android SDK Platform 17",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-17",
@@ -28055,8 +28002,7 @@
         "type-details": {
           "api-level:0": "17",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28083,7 +28029,7 @@
           }
         ],
         "displayName": "Android SDK Platform 18",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-18",
@@ -28094,8 +28040,7 @@
         "type-details": {
           "api-level:0": "18",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28122,7 +28067,7 @@
           }
         ],
         "displayName": "Android SDK Platform 19",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-19",
@@ -28133,8 +28078,7 @@
         "type-details": {
           "api-level:0": "19",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28175,7 +28119,7 @@
           }
         ],
         "displayName": "Android SDK Platform 2",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -28187,8 +28131,7 @@
         "type-details": {
           "api-level:0": "2",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28215,7 +28158,7 @@
           }
         ],
         "displayName": "Android SDK Platform 20",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-20",
@@ -28226,8 +28169,7 @@
         "type-details": {
           "api-level:0": "20",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28254,7 +28196,7 @@
           }
         ],
         "displayName": "Android SDK Platform 21",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-21",
@@ -28265,8 +28207,7 @@
         "type-details": {
           "api-level:0": "21",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28293,7 +28234,7 @@
           }
         ],
         "displayName": "Android SDK Platform 22",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-22",
@@ -28304,8 +28245,7 @@
         "type-details": {
           "api-level:0": "22",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28332,7 +28272,7 @@
           }
         ],
         "displayName": "Android SDK Platform 23",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-23",
@@ -28343,8 +28283,7 @@
         "type-details": {
           "api-level:0": "23",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28371,7 +28310,7 @@
           }
         ],
         "displayName": "Android SDK Platform 24",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-24",
@@ -28382,8 +28321,7 @@
         "type-details": {
           "api-level:0": "24",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28410,7 +28348,7 @@
           }
         ],
         "displayName": "Android SDK Platform 25",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-25",
@@ -28421,8 +28359,7 @@
         "type-details": {
           "api-level:0": "25",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28449,7 +28386,7 @@
           }
         ],
         "displayName": "Android SDK Platform 26",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-26",
@@ -28460,8 +28397,7 @@
         "type-details": {
           "api-level:0": "26",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28488,7 +28424,7 @@
           }
         ],
         "displayName": "Android SDK Platform 27",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-27",
@@ -28499,8 +28435,7 @@
         "type-details": {
           "api-level:0": "27",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28527,7 +28462,7 @@
           }
         ],
         "displayName": "Android SDK Platform 28",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-28",
@@ -28538,8 +28473,7 @@
         "type-details": {
           "api-level:0": "28",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28566,7 +28500,7 @@
           }
         ],
         "displayName": "Android SDK Platform 29",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-29",
@@ -28577,8 +28511,7 @@
         "type-details": {
           "api-level:0": "29",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28619,7 +28552,7 @@
           }
         ],
         "displayName": "Android SDK Platform 3",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -28631,8 +28564,7 @@
         "type-details": {
           "api-level:0": "3",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28659,7 +28591,7 @@
           }
         ],
         "displayName": "Android SDK Platform 30",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-30",
@@ -28670,8 +28602,7 @@
         "type-details": {
           "api-level:0": "30",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28698,7 +28629,7 @@
           }
         ],
         "displayName": "Android SDK Platform 31",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-31",
@@ -28709,8 +28640,7 @@
         "type-details": {
           "api-level:0": "31",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28737,7 +28667,7 @@
           }
         ],
         "displayName": "Android SDK Platform 32",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-32",
@@ -28748,8 +28678,7 @@
         "type-details": {
           "api-level:0": "32",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28776,7 +28705,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33",
@@ -28787,8 +28716,7 @@
         "type-details": {
           "api-level:0": "33",
           "base-extension:3": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28816,7 +28744,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33-ext5",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33-ext5",
@@ -28827,8 +28755,7 @@
         "type-details": {
           "api-level:0": "33x",
           "base-extension:3": "false",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28851,7 +28778,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -28863,8 +28790,7 @@
         "type-details": {
           "api-level:0": "34",
           "base-extension:3": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -28897,7 +28823,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34-ext12",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-34-ext12",
@@ -28930,7 +28856,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35",
@@ -28968,7 +28894,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35-ext15",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35-ext15",
@@ -29001,7 +28927,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36",
@@ -29034,7 +28960,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36.1",
@@ -29067,7 +28993,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36-ext19",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36-ext19",
@@ -29100,7 +29026,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.0",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.0",
@@ -29111,8 +29037,7 @@
         "type-details": {
           "api-level:0": "37.0",
           "base-extension:3": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -29149,7 +29074,7 @@
           }
         ],
         "displayName": "Android SDK Platform 4",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29161,8 +29086,7 @@
         "type-details": {
           "api-level:0": "4",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -29203,7 +29127,7 @@
           }
         ],
         "displayName": "Android SDK Platform 5",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29215,8 +29139,7 @@
         "type-details": {
           "api-level:0": "5",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -29257,7 +29180,7 @@
           }
         ],
         "displayName": "Android SDK Platform 6",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29269,8 +29192,7 @@
         "type-details": {
           "api-level:0": "6",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -29297,7 +29219,7 @@
           }
         ],
         "displayName": "Android SDK Platform 7",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-7",
@@ -29308,8 +29230,7 @@
         "type-details": {
           "api-level:0": "7",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -29336,7 +29257,7 @@
           }
         ],
         "displayName": "Android SDK Platform 8",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-8",
@@ -29347,8 +29268,7 @@
         "type-details": {
           "api-level:0": "8",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -29375,7 +29295,7 @@
           }
         ],
         "displayName": "Android SDK Platform 9",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-9",
@@ -29386,8 +29306,7 @@
         "type-details": {
           "api-level:0": "9",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
@@ -29414,7 +29333,7 @@
           }
         ],
         "displayName": "Android SDK Platform Baklava-ext19",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-Baklava-ext19",
@@ -29442,19 +29361,19 @@
           {
             "arch": "all",
             "os": "all",
-            "sha1": "756112dd034ba5c1fbc995a472fb17d196c21a59",
-            "size": 66842057,
-            "url": "https://dl.google.com/android/repository/platform-CANARY_r09.zip"
+            "sha1": "c302ae12b604acd942e31568f32917fe3141750c",
+            "size": 67144025,
+            "url": "https://dl.google.com/android/repository/platform-CANARY_r10.zip"
           }
         ],
         "displayName": "Android SDK Platform CANARY",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-CANARY",
         "revision": "CANARY",
         "revision-details": {
-          "major:0": "9"
+          "major:0": "10"
         },
         "type-details": {
           "api-level:0": "36.1",
@@ -29482,7 +29401,7 @@
           }
         ],
         "displayName": "Android SDK Platform CinnamonBun",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-CinnamonBun",
@@ -29547,7 +29466,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCake",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29665,7 +29584,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API S",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/2",
@@ -29786,7 +29705,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 29-30",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/1",
@@ -29878,7 +29797,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 31-36",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/3",
@@ -29905,7 +29824,7 @@
           }
         ],
         "displayName": "Sources for Android 14",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "obsolete": "true",
@@ -29917,8 +29836,7 @@
         "type-details": {
           "api-level:0": "14",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -29935,7 +29853,7 @@
           }
         ],
         "displayName": "Sources for Android 15",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-15",
@@ -29946,8 +29864,7 @@
         "type-details": {
           "api-level:0": "15",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -29964,7 +29881,7 @@
           }
         ],
         "displayName": "Sources for Android 16",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-16",
@@ -29975,8 +29892,7 @@
         "type-details": {
           "api-level:0": "16",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -29993,7 +29909,7 @@
           }
         ],
         "displayName": "Sources for Android 17",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-17",
@@ -30004,8 +29920,7 @@
         "type-details": {
           "api-level:0": "17",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30022,7 +29937,7 @@
           }
         ],
         "displayName": "Sources for Android 18",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-18",
@@ -30033,8 +29948,7 @@
         "type-details": {
           "api-level:0": "18",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30051,7 +29965,7 @@
           }
         ],
         "displayName": "Sources for Android 19",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-19",
@@ -30062,8 +29976,7 @@
         "type-details": {
           "api-level:0": "19",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30080,7 +29993,7 @@
           }
         ],
         "displayName": "Sources for Android 20",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-20",
@@ -30091,8 +30004,7 @@
         "type-details": {
           "api-level:0": "20",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30109,7 +30021,7 @@
           }
         ],
         "displayName": "Sources for Android 21",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-21",
@@ -30120,8 +30032,7 @@
         "type-details": {
           "api-level:0": "21",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30138,7 +30049,7 @@
           }
         ],
         "displayName": "Sources for Android 22",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-22",
@@ -30149,8 +30060,7 @@
         "type-details": {
           "api-level:0": "22",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30167,7 +30077,7 @@
           }
         ],
         "displayName": "Sources for Android 23",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-23",
@@ -30178,8 +30088,7 @@
         "type-details": {
           "api-level:0": "23",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30196,7 +30105,7 @@
           }
         ],
         "displayName": "Sources for Android 24",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-24",
@@ -30207,8 +30116,7 @@
         "type-details": {
           "api-level:0": "24",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30225,7 +30133,7 @@
           }
         ],
         "displayName": "Sources for Android 25",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-25",
@@ -30236,8 +30144,7 @@
         "type-details": {
           "api-level:0": "25",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30254,7 +30161,7 @@
           }
         ],
         "displayName": "Sources for Android 26",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-26",
@@ -30265,8 +30172,7 @@
         "type-details": {
           "api-level:0": "26",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30283,7 +30189,7 @@
           }
         ],
         "displayName": "Sources for Android 27",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-27",
@@ -30294,8 +30200,7 @@
         "type-details": {
           "api-level:0": "27",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30312,7 +30217,7 @@
           }
         ],
         "displayName": "Sources for Android 28",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-28",
@@ -30323,8 +30228,7 @@
         "type-details": {
           "api-level:0": "28",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30341,7 +30245,7 @@
           }
         ],
         "displayName": "Sources for Android 29",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-29",
@@ -30352,8 +30256,7 @@
         "type-details": {
           "api-level:0": "29",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30370,7 +30273,7 @@
           }
         ],
         "displayName": "Sources for Android 30",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-30",
@@ -30381,8 +30284,7 @@
         "type-details": {
           "api-level:0": "30",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30399,7 +30301,7 @@
           }
         ],
         "displayName": "Sources for Android 31",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-31",
@@ -30410,8 +30312,7 @@
         "type-details": {
           "api-level:0": "31",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30428,7 +30329,7 @@
           }
         ],
         "displayName": "Sources for Android 32",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-32",
@@ -30439,8 +30340,7 @@
         "type-details": {
           "api-level:0": "32",
           "base-extension:2": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           }
@@ -30457,7 +30357,7 @@
           }
         ],
         "displayName": "Sources for Android 33",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-33",
@@ -30468,8 +30368,7 @@
         "type-details": {
           "api-level:0": "33",
           "base-extension:3": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           },
@@ -30487,7 +30386,7 @@
           }
         ],
         "displayName": "Sources for Android 34",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-34",
@@ -30498,8 +30397,7 @@
         "type-details": {
           "api-level:0": "34",
           "base-extension:3": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           },
@@ -30517,7 +30415,7 @@
           }
         ],
         "displayName": "Sources for Android 35",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-35",
@@ -30528,8 +30426,7 @@
         "type-details": {
           "api-level:0": "35",
           "base-extension:3": "true",
-          "codename:1": {
-          },
+          "codename:1": {},
           "element-attributes": {
             "xsi:type": "ns11:sourceDetailsType"
           },
@@ -30547,7 +30444,7 @@
           }
         ],
         "displayName": "Sources for Android 36",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36",
@@ -30575,7 +30472,7 @@
           }
         ],
         "displayName": "Sources for Android 36.1",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36.1",
@@ -30591,6 +30488,35 @@
           },
           "extension-level:1": "20"
         }
+      },
+      "37.0": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "all",
+            "sha1": "5dc25b723b23edfcb9604bc2917acdea265fd6fb",
+            "size": 52760617,
+            "url": "https://dl.google.com/android/repository/source-37.0_r01.zip"
+          }
+        ],
+        "displayName": "Sources for Android 37.0",
+        "last-available-day": 20552,
+        "license": "android-sdk-license",
+        "name": "sources",
+        "path": "sources/android-37.0",
+        "revision": "37.0",
+        "revision-details": {
+          "major:0": "1"
+        },
+        "type-details": {
+          "api-level:0": "37.0",
+          "base-extension:3": "true",
+          "codename:1": {},
+          "element-attributes": {
+            "xsi:type": "ns11:sourceDetailsType"
+          },
+          "extension-level:2": "22"
+        }
       }
     },
     "tools": {
@@ -30642,7 +30568,7 @@
           }
         },
         "displayName": "Android SDK Tools",
-        "last-available-day": 20549,
+        "last-available-day": 20552,
         "license": "android-sdk-license",
         "name": "tools",
         "obsolete": "true",
