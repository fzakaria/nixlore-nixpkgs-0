From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv.test-suite: 4b14d48d53ef4b60 -> 1e05e30fd47f1544
Date: Wed, 25 Nov 2026 07:25:26 +0000
Message-ID: <592872.patch.3af254a22c07@nixpkgs.nixlore.dev>
In-Reply-To: <592872@nixpkgs.nixlore.dev>
References: <592872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592872/commits/3af254a22c07ab3f86e0ecedaf415ce3c49344b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/repo.json | 1728 +++++++++++-------
 1 file changed, 1080 insertions(+), 648 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index ff009ff5d1b3..7a6bdf8e0f9d 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -12,7 +12,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-10",
@@ -66,7 +66,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-11",
@@ -113,7 +113,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-12",
@@ -165,7 +165,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-12",
@@ -203,7 +203,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-13",
@@ -255,7 +255,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-13",
@@ -293,7 +293,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-14",
@@ -347,7 +347,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-15",
@@ -408,7 +408,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-16",
@@ -469,7 +469,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-17",
@@ -530,7 +530,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-18",
@@ -591,7 +591,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-19",
@@ -652,7 +652,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-21",
@@ -713,7 +713,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-22",
@@ -775,7 +775,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-24",
@@ -836,7 +836,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-25",
@@ -897,7 +897,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-3",
@@ -944,7 +944,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-4",
@@ -991,7 +991,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-5",
@@ -1038,7 +1038,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-6",
@@ -1085,7 +1085,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-7",
@@ -1132,7 +1132,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-8",
@@ -1179,7 +1179,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-9",
@@ -1227,7 +1227,7 @@
         }
       ],
       "displayName": "Android Support Repository",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-android-m2repository",
       "path": "extras/android/m2repository",
@@ -1258,7 +1258,7 @@
         }
       ],
       "displayName": "Android Emulator hypervisor driver (installer)",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-Android_Emulator_Hypervisor_Driver",
       "path": "extras/google/Android_Emulator_Hypervisor_Driver",
@@ -1289,7 +1289,7 @@
         }
       ],
       "displayName": "Google AdMob Ads SDK",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-admob_ads_sdk",
       "path": "extras/google/admob_ads_sdk",
@@ -1318,7 +1318,7 @@
         }
       ],
       "displayName": "Google Analytics App Tracking SDK",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-analytics_sdk_v2",
       "path": "extras/google/analytics_sdk_v2",
@@ -1368,7 +1368,7 @@
         }
       ],
       "displayName": "Android Auto Desktop Head Unit Emulator",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-auto",
       "path": "extras/google/auto",
@@ -1394,7 +1394,7 @@
         }
       ],
       "displayName": "Google Cloud Messaging for Android Library",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-gcm",
       "path": "extras/google/gcm",
@@ -1423,7 +1423,7 @@
         }
       ],
       "displayName": "Google Play services",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services",
       "path": "extras/google/google_play_services",
@@ -1452,7 +1452,7 @@
         }
       ],
       "displayName": "Google Play services for Froyo",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services_froyo",
       "path": "extras/google/google_play_services_froyo",
@@ -1481,7 +1481,7 @@
         }
       ],
       "displayName": "Google Play Instant Development SDK (Deprecated)",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-instantapps",
       "path": "extras/google/instantapps",
@@ -1512,7 +1512,7 @@
         }
       ],
       "displayName": "Google Repository",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-m2repository",
       "path": "extras/google/m2repository",
@@ -1541,7 +1541,7 @@
         }
       ],
       "displayName": "Google Play APK Expansion library",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-market_apk_expansion",
       "path": "extras/google/market_apk_expansion",
@@ -1570,7 +1570,7 @@
         }
       ],
       "displayName": "Google Play Licensing Library",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-market_licensing",
       "path": "extras/google/market_licensing",
@@ -1599,7 +1599,7 @@
         }
       ],
       "displayName": "Android Auto API Simulators",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-simulators",
       "path": "extras/google/simulators",
@@ -1628,7 +1628,7 @@
         }
       ],
       "displayName": "Google USB Driver",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-usb_driver",
       "path": "extras/google/usb_driver",
@@ -1657,7 +1657,7 @@
         }
       ],
       "displayName": "Google Web Driver",
-      "last-available-day": 20769,
+      "last-available-day": 20782,
       "license": "android-sdk-license",
       "name": "extras-google-webdriver",
       "path": "extras/google/webdriver",
@@ -1690,7 +1690,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-10-default-armeabi-v7a",
           "path": "system-images/android-10/default/armeabi-v7a",
@@ -1722,7 +1722,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-10-default-x86",
           "path": "system-images/android-10/default/x86",
@@ -1756,7 +1756,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-armeabi-v7a",
           "path": "system-images/android-10/google_apis/armeabi-v7a",
@@ -1792,7 +1792,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-x86",
           "path": "system-images/android-10/google_apis/x86",
@@ -1832,7 +1832,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-14-default-armeabi-v7a",
           "path": "system-images/android-14/default/armeabi-v7a",
@@ -1868,7 +1868,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-15-default-armeabi-v7a",
           "path": "system-images/android-15/default/armeabi-v7a",
@@ -1900,7 +1900,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-15-default-x86",
           "path": "system-images/android-15/default/x86",
@@ -1934,7 +1934,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-armeabi-v7a",
           "path": "system-images/android-15/google_apis/armeabi-v7a",
@@ -1970,7 +1970,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-x86",
           "path": "system-images/android-15/google_apis/x86",
@@ -2010,7 +2010,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-16-default-armeabi-v7a",
           "path": "system-images/android-16/default/armeabi-v7a",
@@ -2042,7 +2042,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "mips-android-sysimage-license",
           "name": "system-image-16-default-mips",
           "path": "system-images/android-16/default/mips",
@@ -2074,7 +2074,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-16-default-x86",
           "path": "system-images/android-16/default/x86",
@@ -2108,7 +2108,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-armeabi-v7a",
           "path": "system-images/android-16/google_apis/armeabi-v7a",
@@ -2144,7 +2144,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-x86",
           "path": "system-images/android-16/google_apis/x86",
@@ -2184,7 +2184,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-17-default-armeabi-v7a",
           "path": "system-images/android-17/default/armeabi-v7a",
@@ -2216,7 +2216,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "mips-android-sysimage-license",
           "name": "system-image-17-default-mips",
           "path": "system-images/android-17/default/mips",
@@ -2248,7 +2248,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-17-default-x86",
           "path": "system-images/android-17/default/x86",
@@ -2286,7 +2286,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-armeabi-v7a",
           "path": "system-images/android-17/google_apis/armeabi-v7a",
@@ -2322,7 +2322,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-x86",
           "path": "system-images/android-17/google_apis/x86",
@@ -2362,7 +2362,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-18-default-armeabi-v7a",
           "path": "system-images/android-18/default/armeabi-v7a",
@@ -2394,7 +2394,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-18-default-x86",
           "path": "system-images/android-18/default/x86",
@@ -2428,7 +2428,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-armeabi-v7a",
           "path": "system-images/android-18/google_apis/armeabi-v7a",
@@ -2464,7 +2464,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-x86",
           "path": "system-images/android-18/google_apis/x86",
@@ -2504,7 +2504,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-19-default-armeabi-v7a",
           "path": "system-images/android-19/default/armeabi-v7a",
@@ -2536,7 +2536,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-19-default-x86",
           "path": "system-images/android-19/default/x86",
@@ -2570,7 +2570,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-armeabi-v7a",
           "path": "system-images/android-19/google_apis/armeabi-v7a",
@@ -2606,7 +2606,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-x86",
           "path": "system-images/android-19/google_apis/x86",
@@ -2646,7 +2646,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-armeabi-v7a",
           "path": "system-images/android-21/android-tv/armeabi-v7a",
@@ -2678,7 +2678,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-x86",
           "path": "system-images/android-21/android-tv/x86",
@@ -2712,7 +2712,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-21-default-arm64-v8a",
           "path": "system-images/android-21/default/arm64-v8a",
@@ -2744,7 +2744,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-21-default-armeabi-v7a",
           "path": "system-images/android-21/default/armeabi-v7a",
@@ -2776,7 +2776,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86",
           "path": "system-images/android-21/default/x86",
@@ -2808,7 +2808,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86_64",
           "path": "system-images/android-21/default/x86_64",
@@ -2842,7 +2842,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-arm64-v8a",
           "path": "system-images/android-21/google_apis/arm64-v8a",
@@ -2878,7 +2878,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-armeabi-v7a",
           "path": "system-images/android-21/google_apis/armeabi-v7a",
@@ -2914,7 +2914,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86",
           "path": "system-images/android-21/google_apis/x86",
@@ -2950,7 +2950,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86_64",
           "path": "system-images/android-21/google_apis/x86_64",
@@ -2990,7 +2990,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-22-android-tv-x86",
           "path": "system-images/android-22/android-tv/x86",
@@ -3024,7 +3024,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-22-default-arm64-v8a",
           "path": "system-images/android-22/default/arm64-v8a",
@@ -3056,7 +3056,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-22-default-armeabi-v7a",
           "path": "system-images/android-22/default/armeabi-v7a",
@@ -3088,7 +3088,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86",
           "path": "system-images/android-22/default/x86",
@@ -3120,7 +3120,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86_64",
           "path": "system-images/android-22/default/x86_64",
@@ -3154,7 +3154,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-arm64-v8a",
           "path": "system-images/android-22/google_apis/arm64-v8a",
@@ -3190,7 +3190,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-armeabi-v7a",
           "path": "system-images/android-22/google_apis/armeabi-v7a",
@@ -3226,7 +3226,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86",
           "path": "system-images/android-22/google_apis/x86",
@@ -3262,7 +3262,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86_64",
           "path": "system-images/android-22/google_apis/x86_64",
@@ -3302,7 +3302,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-armeabi-v7a",
           "path": "system-images/android-23/android-tv/armeabi-v7a",
@@ -3334,7 +3334,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-x86",
           "path": "system-images/android-23/android-tv/x86",
@@ -3368,7 +3368,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-23-default-arm64-v8a",
           "path": "system-images/android-23/default/arm64-v8a",
@@ -3400,7 +3400,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-23-default-armeabi-v7a",
           "path": "system-images/android-23/default/armeabi-v7a",
@@ -3432,7 +3432,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86",
           "path": "system-images/android-23/default/x86",
@@ -3464,7 +3464,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86_64",
           "path": "system-images/android-23/default/x86_64",
@@ -3498,7 +3498,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-arm64-v8a",
           "path": "system-images/android-23/google_apis/arm64-v8a",
@@ -3534,7 +3534,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-armeabi-v7a",
           "path": "system-images/android-23/google_apis/armeabi-v7a",
@@ -3570,7 +3570,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86",
           "path": "system-images/android-23/google_apis/x86",
@@ -3606,7 +3606,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86_64",
           "path": "system-images/android-23/google_apis/x86_64",
@@ -3646,7 +3646,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-24-android-tv-x86",
           "path": "system-images/android-24/android-tv/x86",
@@ -3680,7 +3680,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-24-default-arm64-v8a",
           "path": "system-images/android-24/default/arm64-v8a",
@@ -3712,7 +3712,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-24-default-armeabi-v7a",
           "path": "system-images/android-24/default/armeabi-v7a",
@@ -3744,7 +3744,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86",
           "path": "system-images/android-24/default/x86",
@@ -3776,7 +3776,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86_64",
           "path": "system-images/android-24/default/x86_64",
@@ -3810,7 +3810,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-arm64-v8a",
           "path": "system-images/android-24/google_apis/arm64-v8a",
@@ -3846,7 +3846,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86",
           "path": "system-images/android-24/google_apis/x86",
@@ -3882,7 +3882,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86_64",
           "path": "system-images/android-24/google_apis/x86_64",
@@ -3920,7 +3920,7 @@
             }
           ],
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis_playstore-x86",
           "path": "system-images/android-24/google_apis_playstore/x86",
@@ -3960,7 +3960,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-25-android-tv-x86",
           "path": "system-images/android-25/android-tv/x86",
@@ -3994,7 +3994,7 @@
             }
           ],
           "displayName": "Android Wear ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-armeabi-v7a",
           "path": "system-images/android-25/android-wear/armeabi-v7a",
@@ -4026,7 +4026,7 @@
             }
           ],
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-x86",
           "path": "system-images/android-25/android-wear/x86",
@@ -4060,7 +4060,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-25-default-arm64-v8a",
           "path": "system-images/android-25/default/arm64-v8a",
@@ -4092,7 +4092,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86",
           "path": "system-images/android-25/default/x86",
@@ -4124,7 +4124,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86_64",
           "path": "system-images/android-25/default/x86_64",
@@ -4158,7 +4158,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-arm64-v8a",
           "path": "system-images/android-25/google_apis/arm64-v8a",
@@ -4194,7 +4194,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-armeabi-v7a",
           "path": "system-images/android-25/google_apis/armeabi-v7a",
@@ -4230,7 +4230,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86",
           "path": "system-images/android-25/google_apis/x86",
@@ -4266,7 +4266,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86_64",
           "path": "system-images/android-25/google_apis/x86_64",
@@ -4304,7 +4304,7 @@
             }
           ],
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis_playstore-x86",
           "path": "system-images/android-25/google_apis_playstore/x86",
@@ -4356,7 +4356,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-android-tv-x86",
           "path": "system-images/android-26/android-tv/x86",
@@ -4390,7 +4390,7 @@
             }
           ],
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-26-android-wear-x86",
           "path": "system-images/android-26/android-wear/x86",
@@ -4436,7 +4436,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-26-default-arm64-v8a",
           "path": "system-images/android-26/default/arm64-v8a",
@@ -4468,7 +4468,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86",
           "path": "system-images/android-26/default/x86",
@@ -4500,7 +4500,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86_64",
           "path": "system-images/android-26/default/x86_64",
@@ -4546,7 +4546,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-arm64-v8a",
           "path": "system-images/android-26/google_apis/arm64-v8a",
@@ -4594,7 +4594,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86",
           "path": "system-images/android-26/google_apis/x86",
@@ -4642,7 +4642,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86_64",
           "path": "system-images/android-26/google_apis/x86_64",
@@ -4692,7 +4692,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-google_apis_playstore-x86",
           "path": "system-images/android-26/google_apis_playstore/x86",
@@ -4732,7 +4732,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-27-android-tv-x86",
           "path": "system-images/android-27/android-tv/x86",
@@ -4778,7 +4778,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-27-default-arm64-v8a",
           "path": "system-images/android-27/default/arm64-v8a",
@@ -4810,7 +4810,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86",
           "path": "system-images/android-27/default/x86",
@@ -4842,7 +4842,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86_64",
           "path": "system-images/android-27/default/x86_64",
@@ -4888,7 +4888,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-arm64-v8a",
           "path": "system-images/android-27/google_apis/arm64-v8a",
@@ -4936,7 +4936,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-x86",
           "path": "system-images/android-27/google_apis/x86",
@@ -4986,7 +4986,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis_playstore-x86",
           "path": "system-images/android-27/google_apis_playstore/x86",
@@ -5038,7 +5038,7 @@
             }
           },
           "displayName": "Automotive Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-28-android-automotive-playstore-x86",
           "path": "system-images/android-28/android-automotive-playstore/x86",
@@ -5076,7 +5076,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-android-tv-x86",
           "path": "system-images/android-28/android-tv/x86",
@@ -5110,7 +5110,7 @@
             }
           ],
           "displayName": "Wear OS Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-28-android-wear-x86",
           "path": "system-images/android-28/android-wear/x86",
@@ -5156,7 +5156,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-28-default-arm64-v8a",
           "path": "system-images/android-28/default/arm64-v8a",
@@ -5188,7 +5188,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86",
           "path": "system-images/android-28/default/x86",
@@ -5220,7 +5220,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86_64",
           "path": "system-images/android-28/default/x86_64",
@@ -5266,7 +5266,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-arm64-v8a",
           "path": "system-images/android-28/google_apis/arm64-v8a",
@@ -5314,7 +5314,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis-x86",
           "path": "system-images/android-28/google_apis/x86",
@@ -5362,7 +5362,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-x86_64",
           "path": "system-images/android-28/google_apis/x86_64",
@@ -5412,7 +5412,7 @@
             }
           },
           "displayName": "Google ARM64-V8a Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-28/google_apis_playstore/arm64-v8a",
@@ -5460,7 +5460,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86",
           "path": "system-images/android-28/google_apis_playstore/x86",
@@ -5508,7 +5508,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86_64",
           "path": "system-images/android-28/google_apis_playstore/x86_64",
@@ -5560,7 +5560,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-29-android-automotive-playstore-x86",
           "path": "system-images/android-29/android-automotive-playstore/x86",
@@ -5610,7 +5610,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-29-android-tv-x86",
           "path": "system-images/android-29/android-tv/x86",
@@ -5644,7 +5644,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-29-default-arm64-v8a",
           "path": "system-images/android-29/default/arm64-v8a",
@@ -5702,7 +5702,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86",
           "path": "system-images/android-29/default/x86",
@@ -5760,7 +5760,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86_64",
           "path": "system-images/android-29/default/x86_64",
@@ -5806,7 +5806,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis-arm64-v8a",
           "path": "system-images/android-29/google_apis/arm64-v8a",
@@ -5854,7 +5854,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86",
           "path": "system-images/android-29/google_apis/x86",
@@ -5902,7 +5902,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86_64",
           "path": "system-images/android-29/google_apis/x86_64",
@@ -5952,7 +5952,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-29/google_apis_playstore/arm64-v8a",
@@ -6014,7 +6014,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86",
           "path": "system-images/android-29/google_apis_playstore/x86",
@@ -6076,7 +6076,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86_64",
           "path": "system-images/android-29/google_apis_playstore/x86_64",
@@ -6128,7 +6128,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-30-android-automotive-playstore-x86_64",
           "path": "system-images/android-30/android-automotive-playstore/x86_64",
@@ -6178,7 +6178,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-android-tv-x86",
           "path": "system-images/android-30/android-tv/x86",
@@ -6212,7 +6212,7 @@
             }
           ],
           "displayName": "Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-arm64-v8a",
           "path": "system-images/android-30/android-wear/arm64-v8a",
@@ -6244,7 +6244,7 @@
             }
           ],
           "displayName": "Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-x86",
           "path": "system-images/android-30/android-wear/x86",
@@ -6278,7 +6278,7 @@
             }
           ],
           "displayName": "China version of Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-cn-arm64-v8a",
           "path": "system-images/android-30/android-wear-cn/arm64-v8a",
@@ -6310,7 +6310,7 @@
             }
           ],
           "displayName": "China version of Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-cn-x86",
           "path": "system-images/android-30/android-wear-cn/x86",
@@ -6356,7 +6356,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-aosp_atd-arm64-v8a",
           "path": "system-images/android-30/aosp_atd/arm64-v8a",
@@ -6404,7 +6404,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-aosp_atd-x86",
           "path": "system-images/android-30/aosp_atd/x86",
@@ -6452,7 +6452,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-30-aosp_atd-x86_64",
           "path": "system-images/android-30/aosp_atd/x86_64",
@@ -6490,7 +6490,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-30-default-arm64-v8a",
           "path": "system-images/android-30/default/arm64-v8a",
@@ -6534,7 +6534,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-30-default-x86_64",
           "path": "system-images/android-30/default/x86_64",
@@ -6580,7 +6580,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis-arm64-v8a",
           "path": "system-images/android-30/google_apis/arm64-v8a",
@@ -6628,7 +6628,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86",
           "path": "system-images/android-30/google_apis/x86",
@@ -6676,7 +6676,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86_64",
           "path": "system-images/android-30/google_apis/x86_64",
@@ -6733,7 +6733,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-30/google_apis_playstore/arm64-v8a",
@@ -6795,7 +6795,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis_playstore-x86",
           "path": "system-images/android-30/google_apis_playstore/x86",
@@ -6857,7 +6857,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-x86_64",
           "path": "system-images/android-30/google_apis_playstore/x86_64",
@@ -6907,7 +6907,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_atd-arm64-v8a",
           "path": "system-images/android-30/google_atd/arm64-v8a",
@@ -6955,7 +6955,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-google_atd-x86",
           "path": "system-images/android-30/google_atd/x86",
@@ -7003,7 +7003,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-30-google_atd-x86_64",
           "path": "system-images/android-30/google_atd/x86_64",
@@ -7055,7 +7055,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-arm64-v8a",
           "path": "system-images/android-31/android-tv/arm64-v8a",
@@ -7099,7 +7099,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-x86",
           "path": "system-images/android-31/android-tv/x86",
@@ -7145,7 +7145,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-aosp_atd-arm64-v8a",
           "path": "system-images/android-31/aosp_atd/arm64-v8a",
@@ -7193,7 +7193,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-31-aosp_atd-x86_64",
           "path": "system-images/android-31/aosp_atd/x86_64",
@@ -7243,7 +7243,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-31-default-arm64-v8a",
           "path": "system-images/android-31/default/arm64-v8a",
@@ -7287,7 +7287,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-31-default-x86_64",
           "path": "system-images/android-31/default/x86_64",
@@ -7333,7 +7333,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis-arm64-v8a",
           "path": "system-images/android-31/google_apis/arm64-v8a",
@@ -7381,7 +7381,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-31-google_apis-x86_64",
           "path": "system-images/android-31/google_apis/x86_64",
@@ -7438,7 +7438,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-31/google_apis_playstore/arm64-v8a",
@@ -7486,7 +7486,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-x86_64",
           "path": "system-images/android-31/google_apis_playstore/x86_64",
@@ -7536,7 +7536,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_atd-arm64-v8a",
           "path": "system-images/android-31/google_atd/arm64-v8a",
@@ -7584,7 +7584,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-31-google_atd-x86_64",
           "path": "system-images/android-31/google_atd/x86_64",
@@ -7636,7 +7636,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-32/android-automotive-playstore/arm64-v8a",
@@ -7689,7 +7689,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-x86_64",
           "path": "system-images/android-32/android-automotive-playstore/x86_64",
@@ -7744,7 +7744,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-aosp_atd-arm64-v8a",
           "path": "system-images/android-32/aosp_atd/arm64-v8a",
@@ -7792,7 +7792,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-32-aosp_atd-x86_64",
           "path": "system-images/android-32/aosp_atd/x86_64",
@@ -7842,7 +7842,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-32-default-arm64-v8a",
           "path": "system-images/android-32/default/arm64-v8a",
@@ -7886,7 +7886,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-32-default-x86_64",
           "path": "system-images/android-32/default/x86_64",
@@ -7932,7 +7932,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis-arm64-v8a",
           "path": "system-images/android-32/google_apis/arm64-v8a",
@@ -7980,7 +7980,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis-x86_64",
           "path": "system-images/android-32/google_apis/x86_64",
@@ -8037,7 +8037,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-32/google_apis_playstore/arm64-v8a",
@@ -8099,7 +8099,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis_playstore-x86_64",
           "path": "system-images/android-32/google_apis_playstore/x86_64",
@@ -8149,7 +8149,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_atd-arm64-v8a",
           "path": "system-images/android-32/google_atd/arm64-v8a",
@@ -8197,7 +8197,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_atd-x86_64",
           "path": "system-images/android-32/google_atd/x86_64",
@@ -8249,7 +8249,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-arm64-v8a",
           "path": "system-images/android-33/android-automotive/arm64-v8a",
@@ -8302,7 +8302,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-x86_64",
           "path": "system-images/android-33/android-automotive/x86_64",
@@ -8357,7 +8357,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-arm64-v8a",
           "path": "system-images/android-33/android-tv/arm64-v8a",
@@ -8401,7 +8401,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-x86",
           "path": "system-images/android-33/android-tv/x86",
@@ -8435,7 +8435,7 @@
             }
           ],
           "displayName": "Wear OS 4 ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-arm64-v8a",
           "path": "system-images/android-33/android-wear/arm64-v8a",
@@ -8467,7 +8467,7 @@
             }
           ],
           "displayName": "Wear OS 4 Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-x86_64",
           "path": "system-images/android-33/android-wear/x86_64",
@@ -8513,7 +8513,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-aosp_atd-arm64-v8a",
           "path": "system-images/android-33/aosp_atd/arm64-v8a",
@@ -8561,7 +8561,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-33-aosp_atd-x86_64",
           "path": "system-images/android-33/aosp_atd/x86_64",
@@ -8611,7 +8611,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-33-default-arm64-v8a",
           "path": "system-images/android-33/default/arm64-v8a",
@@ -8655,7 +8655,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-33-default-x86_64",
           "path": "system-images/android-33/default/x86_64",
@@ -8701,7 +8701,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis-arm64-v8a",
           "path": "system-images/android-33/google_apis/arm64-v8a",
@@ -8749,7 +8749,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis-x86_64",
           "path": "system-images/android-33/google_apis/x86_64",
@@ -8799,7 +8799,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33/google_apis_playstore/arm64-v8a",
@@ -8847,7 +8847,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis_playstore-x86_64",
           "path": "system-images/android-33/google_apis_playstore/x86_64",
@@ -8897,7 +8897,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_atd-arm64-v8a",
           "path": "system-images/android-33/google_atd/arm64-v8a",
@@ -8945,7 +8945,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-33-google_atd-x86_64",
           "path": "system-images/android-33/google_atd/x86_64",
@@ -9011,7 +9011,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33-ext4/google_apis_playstore/arm64-v8a",
@@ -9060,7 +9060,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-33x-google_apis_playstore-x86_64",
           "path": "system-images/android-33-ext4/google_apis_playstore/x86_64",
@@ -9113,7 +9113,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-arm64-v8a",
           "path": "system-images/android-34/android-tv/arm64-v8a",
@@ -9158,7 +9158,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-x86",
           "path": "system-images/android-34/android-tv/x86",
@@ -9193,7 +9193,7 @@
             }
           ],
           "displayName": "Wear OS 5 ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-arm64-v8a",
           "path": "system-images/android-34/android-wear/arm64-v8a",
@@ -9225,7 +9225,7 @@
             }
           ],
           "displayName": "Wear OS 5 Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-x86_64",
           "path": "system-images/android-34/android-wear/x86_64",
@@ -9271,7 +9271,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-aosp_atd-arm64-v8a",
           "path": "system-images/android-34/aosp_atd/arm64-v8a",
@@ -9319,7 +9319,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34-aosp_atd-x86_64",
           "path": "system-images/android-34/aosp_atd/x86_64",
@@ -9369,7 +9369,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34-default-arm64-v8a",
           "path": "system-images/android-34/default/arm64-v8a",
@@ -9413,7 +9413,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34-default-x86_64",
           "path": "system-images/android-34/default/x86_64",
@@ -9459,7 +9459,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis-arm64-v8a",
           "path": "system-images/android-34/google_apis/arm64-v8a",
@@ -9508,7 +9508,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis-x86_64",
           "path": "system-images/android-34/google_apis/x86_64",
@@ -9559,7 +9559,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34/google_apis_playstore/arm64-v8a",
@@ -9608,7 +9608,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis_playstore-x86_64",
           "path": "system-images/android-34/google_apis_playstore/x86_64",
@@ -9659,7 +9659,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_atd-arm64-v8a",
           "path": "system-images/android-34/google_atd/arm64-v8a",
@@ -9704,7 +9704,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34-google_atd-x86_64",
           "path": "system-images/android-34/google_atd/x86_64",
@@ -9753,7 +9753,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive/arm64-v8a",
@@ -9806,7 +9806,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-x86_64",
           "path": "system-images/android-34-ext9/android-automotive/x86_64",
@@ -9861,7 +9861,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive-playstore/arm64-v8a",
@@ -9914,7 +9914,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-playstore-x86_64",
           "path": "system-images/android-34-ext9/android-automotive-playstore/x86_64",
@@ -9983,7 +9983,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34-ext12/google_apis_playstore/arm64-v8a",
@@ -10032,7 +10032,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-34x-google_apis_playstore-x86_64",
           "path": "system-images/android-34-ext12/google_apis_playstore/x86_64",
@@ -10073,7 +10073,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-arm64-v8a",
           "path": "system-images/android-35/android-wear/arm64-v8a",
@@ -10105,7 +10105,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-x86_64",
           "path": "system-images/android-35/android-wear/x86_64",
@@ -10151,7 +10151,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-aosp_atd-arm64-v8a",
           "path": "system-images/android-35/aosp_atd/arm64-v8a",
@@ -10199,7 +10199,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35-aosp_atd-x86_64",
           "path": "system-images/android-35/aosp_atd/x86_64",
@@ -10249,7 +10249,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35-default-arm64-v8a",
           "path": "system-images/android-35/default/arm64-v8a",
@@ -10294,7 +10294,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35-default-x86_64",
           "path": "system-images/android-35/default/x86_64",
@@ -10341,7 +10341,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis-arm64-v8a",
           "path": "system-images/android-35/google_apis/arm64-v8a",
@@ -10390,7 +10390,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis-x86_64",
           "path": "system-images/android-35/google_apis/x86_64",
@@ -10441,7 +10441,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore/arm64-v8a",
@@ -10490,7 +10490,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore-x86_64",
           "path": "system-images/android-35/google_apis_playstore/x86_64",
@@ -10541,7 +10541,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore_ps16k/arm64-v8a",
@@ -10594,7 +10594,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-35/google_apis_playstore_ps16k/x86_64",
@@ -10649,7 +10649,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-35/google_apis_ps16k/arm64-v8a",
@@ -10702,7 +10702,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_ps16k-x86_64",
           "path": "system-images/android-35/google_apis_ps16k/x86_64",
@@ -10757,7 +10757,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_atd-arm64-v8a",
           "path": "system-images/android-35/google_atd/arm64-v8a",
@@ -10806,7 +10806,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35-google_atd-x86_64",
           "path": "system-images/android-35/google_atd/x86_64",
@@ -10859,7 +10859,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-arm64-v8a",
           "path": "system-images/android-35-ext15/android-automotive/arm64-v8a",
@@ -10912,7 +10912,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-x86_64",
           "path": "system-images/android-35-ext15/android-automotive/x86_64",
@@ -10967,7 +10967,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-35-ext15/android-automotive-playstore/arm64-v8a",
@@ -11020,7 +11020,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-playstore-x86_64",
           "path": "system-images/android-35-ext15/android-automotive-playstore/x86_64",
@@ -11063,7 +11063,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-arm64-v8a",
           "path": "system-images/android-35-ext15/android-wear/arm64-v8a",
@@ -11096,7 +11096,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-x86_64",
           "path": "system-images/android-35-ext15/android-wear/x86_64",
@@ -11143,7 +11143,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis/arm64-v8a",
@@ -11192,7 +11192,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis-x86_64",
           "path": "system-images/android-35-ext15/google_apis/x86_64",
@@ -11243,7 +11243,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis_playstore/arm64-v8a",
@@ -11292,7 +11292,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis_playstore-x86_64",
           "path": "system-images/android-35-ext15/google_apis_playstore/x86_64",
@@ -11345,7 +11345,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-arm64-v8a",
           "path": "system-images/android-36/android-tv/arm64-v8a",
@@ -11390,7 +11390,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-x86",
           "path": "system-images/android-36/android-tv/x86",
@@ -11435,7 +11435,7 @@
             }
           },
           "displayName": "Android TV Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-x86_64",
           "path": "system-images/android-36/android-tv/x86_64",
@@ -11470,7 +11470,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-signed-arm64-v8a",
           "path": "system-images/android-36/android-wear-signed/arm64-v8a",
@@ -11503,7 +11503,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-signed-x86_64",
           "path": "system-images/android-36/android-wear-signed/x86_64",
@@ -11550,7 +11550,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-aosp_atd-arm64-v8a",
           "path": "system-images/android-36/aosp_atd/arm64-v8a",
@@ -11599,7 +11599,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-aosp_atd-x86_64",
           "path": "system-images/android-36/aosp_atd/x86_64",
@@ -11650,7 +11650,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-default-arm64-v8a",
           "path": "system-images/android-36/default/arm64-v8a",
@@ -11695,7 +11695,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-default-x86_64",
           "path": "system-images/android-36/default/x86_64",
@@ -11742,7 +11742,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis-arm64-v8a",
           "path": "system-images/android-36/google_apis/arm64-v8a",
@@ -11791,7 +11791,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis-x86_64",
           "path": "system-images/android-36/google_apis/x86_64",
@@ -11842,7 +11842,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore/arm64-v8a",
@@ -11891,7 +11891,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_playstore-x86_64",
           "path": "system-images/android-36/google_apis_playstore/x86_64",
@@ -11942,7 +11942,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore_ps16k/arm64-v8a",
@@ -11995,7 +11995,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-36/google_apis_playstore_ps16k/x86_64",
@@ -12050,7 +12050,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-36/google_apis_ps16k/arm64-v8a",
@@ -12103,7 +12103,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_ps16k-x86_64",
           "path": "system-images/android-36/google_apis_ps16k/x86_64",
@@ -12158,7 +12158,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_atd-arm64-v8a",
           "path": "system-images/android-36/google_atd/arm64-v8a",
@@ -12207,7 +12207,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36-google_atd-x86_64",
           "path": "system-images/android-36/google_atd/x86_64",
@@ -12236,6 +12236,222 @@
       }
     },
     "36.1": {
+      "android-automotive": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "ac278b4d775ae66d7a5968ccc83f9561d3d4f8d9",
+              "size": 1488333461,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-36.1_r01.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "37",
+                "micro:2": "9",
+                "minor:1": "2"
+              }
+            }
+          },
+          "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
+          "last-available-day": 20782,
+          "license": "android-sdk-preview-license",
+          "name": "system-image-36.1-android-automotive-arm64-v8a",
+          "path": "system-images/android-36.1/android-automotive/arm64-v8a",
+          "revision": "36.1-android-automotive-arm64-v8a",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:6": "arm64-v8a",
+            "api-level:0": "36.1",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "20",
+            "tag:3": {
+              "display:1": "Automotive",
+              "id:0": "android-automotive"
+            },
+            "tag:4": {
+              "display:1": "Google APIs",
+              "id:0": "google_apis"
+            },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "29338babe8f39b3ccbfbf01b954b003a28b1255b",
+              "size": 1536952393,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-36.1_r01.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "37",
+                "micro:2": "9",
+                "minor:1": "2"
+              }
+            }
+          },
+          "displayName": "Android Automotive with Google APIs x86_64 System Image",
+          "last-available-day": 20782,
+          "license": "android-sdk-preview-license",
+          "name": "system-image-36.1-android-automotive-x86_64",
+          "path": "system-images/android-36.1/android-automotive/x86_64",
+          "revision": "36.1-android-automotive-x86_64",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:6": "x86_64",
+            "api-level:0": "36.1",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "20",
+            "tag:3": {
+              "display:1": "Automotive",
+              "id:0": "android-automotive"
+            },
+            "tag:4": {
+              "display:1": "Google APIs",
+              "id:0": "google_apis"
+            },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        }
+      },
+      "android-automotive-playstore": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "878e41029adf8ea6c137a87d4dbadb1a19eb9148",
+              "size": 1478834095,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-36.1_playstore_r01.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "37",
+                "micro:2": "9",
+                "minor:1": "2"
+              }
+            }
+          },
+          "displayName": "Android Automotive with Google Play arm64-v8a System Image",
+          "last-available-day": 20782,
+          "license": "android-sdk-preview-license",
+          "name": "system-image-36.1-android-automotive-playstore-arm64-v8a",
+          "path": "system-images/android-36.1/android-automotive-playstore/arm64-v8a",
+          "revision": "36.1-android-automotive-playstore-arm64-v8a",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:6": "arm64-v8a",
+            "api-level:0": "36.1",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "20",
+            "tag:3": {
+              "display:1": "Automotive",
+              "id:0": "android-automotive"
+            },
+            "tag:4": {
+              "display:1": "Google Play",
+              "id:0": "google_apis_playstore"
+            },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "5bfd9673ba42a2aa11cc7a2ffd142bc80a955987",
+              "size": 1539797758,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-36.1_playstore_r01.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "37",
+                "micro:2": "9",
+                "minor:1": "2"
+              }
+            }
+          },
+          "displayName": "Android Automotive with Google Play x86_64 System Image",
+          "last-available-day": 20782,
+          "license": "android-sdk-preview-license",
+          "name": "system-image-36.1-android-automotive-playstore-x86_64",
+          "path": "system-images/android-36.1/android-automotive-playstore/x86_64",
+          "revision": "36.1-android-automotive-playstore-x86_64",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:6": "x86_64",
+            "api-level:0": "36.1",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "20",
+            "tag:3": {
+              "display:1": "Automotive",
+              "id:0": "android-automotive"
+            },
+            "tag:4": {
+              "display:1": "Google Play",
+              "id:0": "google_apis_playstore"
+            },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        }
+      },
       "android-wear-signed": {
         "arm64-v8a": {
           "archives": [
@@ -12248,7 +12464,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-signed-arm64-v8a",
           "path": "system-images/android-36.1/android-wear-signed/arm64-v8a",
@@ -12281,7 +12497,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-signed-x86_64",
           "path": "system-images/android-36.1/android-wear-signed/x86_64",
@@ -12328,7 +12544,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis-arm64-v8a",
           "path": "system-images/android-36.1/google_apis/arm64-v8a",
@@ -12377,7 +12593,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis-x86_64",
           "path": "system-images/android-36.1/google_apis/x86_64",
@@ -12428,7 +12644,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_playstore/arm64-v8a",
@@ -12477,7 +12693,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_playstore-x86_64",
           "path": "system-images/android-36.1/google_apis_playstore/x86_64",
@@ -12528,7 +12744,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/arm64-v8a",
@@ -12581,7 +12797,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/x86_64",
@@ -12636,7 +12852,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_ps16k/arm64-v8a",
@@ -12689,7 +12905,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_ps16k-x86_64",
           "path": "system-images/android-36.1/google_apis_ps16k/x86_64",
@@ -12746,7 +12962,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis/arm64-v8a",
@@ -12795,7 +13011,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis-x86_64",
           "path": "system-images/android-36-ext19/google_apis/x86_64",
@@ -12846,7 +13062,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis_playstore/arm64-v8a",
@@ -12895,7 +13111,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis_playstore-x86_64",
           "path": "system-images/android-36-ext19/google_apis_playstore/x86_64",
@@ -12936,7 +13152,7 @@
             }
           ],
           "displayName": "Wear OS 7.0 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.0-android-wear-signed-arm64-v8a",
           "path": "system-images/android-37.0/android-wear-signed/arm64-v8a",
@@ -12969,7 +13185,7 @@
             }
           ],
           "displayName": "Wear OS 7.0 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.0-android-wear-signed-x86_64",
           "path": "system-images/android-37.0/android-wear-signed/x86_64",
@@ -13016,7 +13232,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-aosp_atd-arm64-v8a",
           "path": "system-images/android-37.0/aosp_atd/arm64-v8a",
@@ -13065,7 +13281,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.0-aosp_atd-x86_64",
           "path": "system-images/android-37.0/aosp_atd/x86_64",
@@ -13116,7 +13332,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.0-default-arm64-v8a",
           "path": "system-images/android-37.0/default/arm64-v8a",
@@ -13161,7 +13377,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.0-default-x86_64",
           "path": "system-images/android-37.0/default/x86_64",
@@ -13208,7 +13424,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis-arm64-v8a",
           "path": "system-images/android-37.0/google_apis/arm64-v8a",
@@ -13266,7 +13482,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis-x86_64",
           "path": "system-images/android-37.0/google_apis/x86_64",
@@ -13326,7 +13542,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_playstore/arm64-v8a",
@@ -13384,7 +13600,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_playstore-x86_64",
           "path": "system-images/android-37.0/google_apis_playstore/x86_64",
@@ -13444,7 +13660,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/arm64-v8a",
@@ -13506,7 +13722,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/x86_64",
@@ -13570,7 +13786,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_ps16k/arm64-v8a",
@@ -13632,7 +13848,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.0/google_apis_ps16k/x86_64",
@@ -13696,7 +13912,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_atd-arm64-v8a",
           "path": "system-images/android-37.0/google_atd/arm64-v8a",
@@ -13745,7 +13961,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_atd-x86_64",
           "path": "system-images/android-37.0/google_atd/x86_64",
@@ -13798,7 +14014,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.1-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.1/google_apis_playstore_ps16k/arm64-v8a",
@@ -13851,7 +14067,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.1-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.1/google_apis_playstore_ps16k/x86_64",
@@ -13906,7 +14122,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.1-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.1/google_apis_ps16k/arm64-v8a",
@@ -13959,7 +14175,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.1-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.1/google_apis_ps16k/x86_64",
@@ -14016,7 +14232,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.2-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.2/google_apis_playstore_ps16k/arm64-v8a",
@@ -14069,7 +14285,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.2-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.2/google_apis_playstore_ps16k/x86_64",
@@ -14124,7 +14340,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.2-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.2/google_apis_ps16k/arm64-v8a",
@@ -14177,7 +14393,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-37.2-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.2/google_apis_ps16k/x86_64",
@@ -14234,7 +14450,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-canary-20261104/google_apis_playstore_ps16k/arm64-v8a",
@@ -14292,7 +14508,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-canary-20261104/google_apis_playstore_ps16k/x86_64",
@@ -14352,7 +14568,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-canary-20261104/google_apis_ps16k/arm64-v8a",
@@ -14410,7 +14626,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis_ps16k-x86_64",
           "path": "system-images/android-canary-20261104/google_apis_ps16k/x86_64",
@@ -14472,7 +14688,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.2-beta1/google_apis_playstore_ps16k/arm64-v8a",
@@ -14526,7 +14742,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.2-beta1/google_apis_playstore_ps16k/x86_64",
@@ -14582,7 +14798,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.2-beta1/google_apis_ps16k/arm64-v8a",
@@ -14636,7 +14852,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.2-beta1/google_apis_ps16k/x86_64",
@@ -14682,7 +14898,7 @@
             }
           ],
           "displayName": "Wear OS 7.1 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-DEV-android-wear-signed-arm64-v8a",
           "path": "system-images/android-37.2-beta1/android-wear-signed/arm64-v8a",
@@ -14716,7 +14932,7 @@
             }
           ],
           "displayName": "Wear OS 7.1 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-preview-license",
           "name": "system-image-DEV-android-wear-signed-x86_64",
           "path": "system-images/android-37.2-beta1/android-wear-signed/x86_64",
@@ -14764,7 +14980,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-DEV-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.2-beta3/google_apis_playstore_ps16k/arm64-v8a",
@@ -14818,7 +15034,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-DEV-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.2-beta3/google_apis_playstore_ps16k/x86_64",
@@ -14874,7 +15090,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-DEV-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.2-beta3/google_apis_ps16k/arm64-v8a",
@@ -14928,7 +15144,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20769,
+          "last-available-day": 20782,
           "license": "android-sdk-license",
           "name": "system-image-DEV-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.2-beta3/google_apis_ps16k/x86_64",
@@ -14982,16 +15198,16 @@
     "build-tools": "37.0.0",
     "cmake": "4.1.2",
     "cmdline-tools": "23.0",
-    "emulator": "37.3.9",
+    "emulator": "37.3.10",
     "emulators": "0",
     "ndk": "30.0.16248370",
     "ndk-bundle": "22.1.7171670",
-    "platform-tools": "37.0.1",
+    "platform-tools": "37.0.3",
     "platforms": "37.2",
     "skiaparser": "8",
     "sources": "37.2",
     "tools": "26.1.1",
-    "fingerprint": "4b14d48d53ef4b60"
+    "fingerprint": "1e05e30fd47f1544"
   },
   "licenses": {
     "android-googletv-license": [
@@ -15059,7 +15275,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build",
         "path": "build/lightbuild/0.0.10-alpha01",
@@ -15108,7 +15324,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build",
         "path": "build/lightbuild/0.0.20-alpha01",
@@ -15157,7 +15373,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build",
         "path": "build/lightbuild/0.0.20-alpha02",
@@ -15206,7 +15422,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build",
         "path": "build/lightbuild/0.0.30",
@@ -15260,7 +15476,7 @@
           }
         ],
         "displayName": "Android Project Templates",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build",
         "path": "build/templates",
@@ -15303,7 +15519,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 17",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15345,7 +15561,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 18.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15387,7 +15603,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 18.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15429,7 +15645,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 18.1.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15471,7 +15687,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15513,7 +15729,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15555,7 +15771,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.0.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15597,7 +15813,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.0.3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15639,7 +15855,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/19.1.0",
@@ -15680,7 +15896,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 20",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/20.0.0",
@@ -15721,7 +15937,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15763,7 +15979,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15805,7 +16021,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.0.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15847,7 +16063,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15889,7 +16105,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.1.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15931,7 +16147,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.1.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/21.1.2",
@@ -15972,7 +16188,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 22",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16014,7 +16230,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 22.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/22.0.1",
@@ -16055,7 +16271,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16097,7 +16313,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.1",
@@ -16138,7 +16354,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23.0.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.2",
@@ -16179,7 +16395,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23.0.3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.3",
@@ -16220,7 +16436,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.0",
@@ -16261,7 +16477,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.1",
@@ -16302,7 +16518,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24.0.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.2",
@@ -16343,7 +16559,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24.0.3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.3",
@@ -16384,7 +16600,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.0",
@@ -16425,7 +16641,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.1",
@@ -16466,7 +16682,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25.0.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.2",
@@ -16507,7 +16723,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25.0.3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.3",
@@ -16548,7 +16764,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.0",
@@ -16589,7 +16805,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.1",
@@ -16630,7 +16846,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26.0.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.2",
@@ -16671,7 +16887,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26.0.3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.3",
@@ -16712,7 +16928,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.0",
@@ -16753,7 +16969,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.1",
@@ -16794,7 +17010,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27.0.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.2",
@@ -16835,7 +17051,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27.0.3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.3",
@@ -16876,7 +17092,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.0",
@@ -16917,7 +17133,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28-rc1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16960,7 +17176,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28-rc2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17003,7 +17219,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.1",
@@ -17044,7 +17260,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28.0.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.2",
@@ -17085,7 +17301,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28.0.3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.3",
@@ -17126,7 +17342,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.0",
@@ -17167,7 +17383,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29-rc1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17210,7 +17426,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29-rc2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17253,7 +17469,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29-rc3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17296,7 +17512,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.1",
@@ -17337,7 +17553,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29.0.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.2",
@@ -17378,7 +17594,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29.0.3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.3",
@@ -17419,7 +17635,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.0",
@@ -17460,7 +17676,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.1",
@@ -17501,7 +17717,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30.0.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.2",
@@ -17542,7 +17758,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30.0.3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.3",
@@ -17583,7 +17799,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 31",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/31.0.0",
@@ -17624,7 +17840,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/32.0.0",
@@ -17665,7 +17881,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32.1-rc1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/32.1.0-rc1",
@@ -17707,7 +17923,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.0",
@@ -17748,7 +17964,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.1",
@@ -17789,7 +18005,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.2",
@@ -17830,7 +18046,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.3",
@@ -17871,7 +18087,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0",
@@ -17912,7 +18128,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc1",
@@ -17954,7 +18170,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc2",
@@ -17996,7 +18212,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc3",
@@ -18038,7 +18254,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0",
@@ -18079,7 +18295,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc1",
@@ -18121,7 +18337,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc2",
@@ -18163,7 +18379,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc3",
@@ -18205,7 +18421,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc4",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc4",
@@ -18247,7 +18463,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35.0.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.1",
@@ -18288,7 +18504,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0",
@@ -18329,7 +18545,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc1",
@@ -18371,7 +18587,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc3",
@@ -18413,7 +18629,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc4",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc4",
@@ -18455,7 +18671,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc5",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc5",
@@ -18497,7 +18713,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0",
@@ -18538,7 +18754,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1-rc1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0-rc1",
@@ -18580,7 +18796,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0",
@@ -18621,7 +18837,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc1",
@@ -18663,7 +18879,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc2",
@@ -18714,7 +18930,7 @@
           }
         ],
         "displayName": "CMake 3.10.2.4988404",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.10.2.4988404",
@@ -18755,7 +18971,7 @@
           }
         ],
         "displayName": "CMake 3.18.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.18.1",
@@ -18796,7 +19012,7 @@
           }
         ],
         "displayName": "CMake 3.22.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.22.1",
@@ -18837,7 +19053,7 @@
           }
         ],
         "displayName": "CMake 3.30.3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.3",
@@ -18878,7 +19094,7 @@
           }
         ],
         "displayName": "CMake 3.30.4",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.4",
@@ -18919,7 +19135,7 @@
           }
         ],
         "displayName": "CMake 3.30.5",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.5",
@@ -18960,7 +19176,7 @@
           }
         ],
         "displayName": "CMake 3.31.0",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.0",
@@ -19001,7 +19217,7 @@
           }
         ],
         "displayName": "CMake 3.31.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.1",
@@ -19042,7 +19258,7 @@
           }
         ],
         "displayName": "CMake 3.31.4",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.4",
@@ -19083,7 +19299,7 @@
           }
         ],
         "displayName": "CMake 3.31.5",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.5",
@@ -19124,7 +19340,7 @@
           }
         ],
         "displayName": "CMake 3.31.6",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.6",
@@ -19172,7 +19388,7 @@
           }
         ],
         "displayName": "CMake 3.6.4111459",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.6.4111459",
@@ -19213,7 +19429,7 @@
           }
         ],
         "displayName": "CMake 4.0.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.2",
@@ -19254,7 +19470,7 @@
           }
         ],
         "displayName": "CMake 4.0.3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.3",
@@ -19295,7 +19511,7 @@
           }
         ],
         "displayName": "CMake 4.1.0",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.0",
@@ -19336,7 +19552,7 @@
           }
         ],
         "displayName": "CMake 4.1.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.1",
@@ -19377,7 +19593,7 @@
           }
         ],
         "displayName": "CMake 4.1.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.2",
@@ -19420,7 +19636,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/1.0",
@@ -19460,7 +19676,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/10.0",
@@ -19500,7 +19716,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/11.0",
@@ -19540,7 +19756,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/12.0",
@@ -19580,7 +19796,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0",
@@ -19620,7 +19836,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0-rc01",
@@ -19661,7 +19877,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/14.0-alpha01",
@@ -19702,7 +19918,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0",
@@ -19742,7 +19958,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0-alpha01",
@@ -19783,7 +19999,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/17.0",
@@ -19823,7 +20039,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0",
@@ -19863,7 +20079,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0-alpha01",
@@ -19904,7 +20120,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "obsolete": "true",
@@ -19945,7 +20161,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/2.1",
@@ -19985,7 +20201,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/20.0",
@@ -20025,7 +20241,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/21.0",
@@ -20072,7 +20288,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/22.0",
@@ -20119,7 +20335,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/23.0",
@@ -20159,7 +20375,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/3.0",
@@ -20199,7 +20415,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/4.0",
@@ -20239,7 +20455,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/5.0",
@@ -20279,7 +20495,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/6.0",
@@ -20319,7 +20535,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/7.0",
@@ -20359,7 +20575,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/8.0",
@@ -20399,7 +20615,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/9.0",
@@ -20608,6 +20824,54 @@
           }
         }
       },
+      "37.3.10": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "5f7314368fc6c05c937f6991bb4106214dc389e7",
+            "size": 350068887,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-16970787.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "8845fc2dd60325425e3013dd0ed2c50e0beb68c0",
+            "size": 487638528,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-16970787.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "3ec739595d44092e835f006d806dd380bc8d6dd7",
+            "size": 420629851,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-16970787.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "7599293267e61ce67423f87848ff8219da09258b",
+            "size": 456613348,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-16970787.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20782,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "37.3.10",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "10",
+          "minor:1": "3"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "37.3.3": {
         "archives": [
           {
@@ -20799,6 +21063,54 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "37.4.2": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "68cef99afee0bdc875acb671082cb75a46a4ab79",
+            "size": 353128373,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-16982698.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "f15b53eb7f6510514586b5a566deaef902571e72",
+            "size": 490426123,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-16982698.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "c147386c2d621e956ea508a9eb289e06ad7aafc4",
+            "size": 417157541,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-16982698.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "7c3653178d1c61e073b2c245ece357eda7dd4a03",
+            "size": 451667809,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-16982698.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20782,
+        "license": "android-sdk-preview-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "37.4.2",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "2",
+          "minor:1": "4"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "emulators": {
@@ -20881,7 +21193,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16013376",
@@ -20897,6 +21209,66 @@
           }
         }
       },
+      "37.1.10": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "23c3629d518b82d6504a5833d0aefe903370ec3c",
+            "size": 479328103,
+            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16969890.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "d2dc7b1eb42a1cab06a81dc141d9a9927bf4cc8c",
+            "size": 428534520,
+            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16969890.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "228dd0ad251c78ebb058d17df274aa63ba9d32c3",
+            "size": 252525141,
+            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16969890.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "windows",
+            "sha1": "3cc5e2eb15310231795666df8a1e9f28dbdfa2e2",
+            "size": 249285165,
+            "url": "https://dl.google.com/android/repository/emulator_windows_aarch64-16969890.zip"
+          }
+        ],
+        "dependencies": {
+          "dependency:0": {
+            "element-attributes": {
+              "path": "emulator"
+            },
+            "min-revision:0": {
+              "major:0": "36",
+              "micro:2": "11",
+              "minor:1": "6"
+            }
+          }
+        },
+        "displayName": "Android Emulator (Preview)",
+        "last-available-day": 20782,
+        "license": "android-sdk-preview-license",
+        "name": "emulators",
+        "path": "emulators/16969890",
+        "revision": "37.1.10",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "10",
+          "minor:1": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "37.1.2": {
         "archives": [
           {
@@ -20934,7 +21306,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16173978",
@@ -20987,7 +21359,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16373346",
@@ -21040,7 +21412,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16551869",
@@ -21093,7 +21465,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16606167",
@@ -21146,7 +21518,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16680254",
@@ -21206,7 +21578,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16783918",
@@ -21266,7 +21638,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16833367",
@@ -21281,6 +21653,66 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "37.1.9": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "89c3a9b1f14ee7503ac13ee99d5c073166a07272",
+            "size": 480740132,
+            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16926674.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "9af3fabf794338be79a55dfcf05a29ac9e42980f",
+            "size": 443886207,
+            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16926674.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "37f1db1b94ca19cb5f551c74ffd7283b7d348b6b",
+            "size": 271356203,
+            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16926674.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "windows",
+            "sha1": "b28e90627c69feb8e7e85f9f8da5ecee1303e9ea",
+            "size": 265764248,
+            "url": "https://dl.google.com/android/repository/emulator_windows_aarch64-16926674.zip"
+          }
+        ],
+        "dependencies": {
+          "dependency:0": {
+            "element-attributes": {
+              "path": "emulator"
+            },
+            "min-revision:0": {
+              "major:0": "36",
+              "micro:2": "11",
+              "minor:1": "6"
+            }
+          }
+        },
+        "displayName": "Android Emulator (Preview)",
+        "last-available-day": 20782,
+        "license": "android-sdk-preview-license",
+        "name": "emulators",
+        "path": "emulators/16926674",
+        "revision": "37.1.9",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "9",
+          "minor:1": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "extras": {},
@@ -21324,7 +21756,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 16.1.4479499",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/16.1.4479499",
@@ -21379,7 +21811,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 17.2.4988734",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/17.2.4988734",
@@ -21434,7 +21866,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 18.1.5063045",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/18.1.5063045",
@@ -21489,7 +21921,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 19.0.5232133",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "obsolete": "true",
@@ -21545,7 +21977,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 19.2.5345600",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/19.2.5345600",
@@ -21600,7 +22032,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.0.5392854",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -21657,7 +22089,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.0.5471264",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -21714,7 +22146,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.0.5594570",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.0.5594570",
@@ -21769,7 +22201,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.1.5948944",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.1.5948944",
@@ -21810,7 +22242,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.0.6011959",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.0.6011959",
@@ -21852,7 +22284,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.0.6113669",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.0.6113669",
@@ -21893,7 +22325,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6210238",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6210238",
@@ -21942,7 +22374,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6273396",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6273396",
@@ -21991,7 +22423,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6352462",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.1.6352462",
@@ -22039,7 +22471,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6363665",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6363665",
@@ -22088,7 +22520,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.2.6472646",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.2.6472646",
@@ -22136,7 +22568,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.3.6528147",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.3.6528147",
@@ -22184,7 +22616,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.4.7075529",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.4.7075529",
@@ -22232,7 +22664,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 22.0.6917172",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/22.0.6917172",
@@ -22281,7 +22713,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 22.0.7026061",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.0.7026061",
@@ -22329,7 +22761,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 22.1.7171670",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.1.7171670",
@@ -22377,7 +22809,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7123448",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7123448",
@@ -22426,7 +22858,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7196353",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7196353",
@@ -22475,7 +22907,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7272597",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7272597",
@@ -22524,7 +22956,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7344513",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7344513",
@@ -22566,7 +22998,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7421159",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7421159",
@@ -22608,7 +23040,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7530507",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7530507",
@@ -22650,7 +23082,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7599858",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.0.7599858",
@@ -22691,7 +23123,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.1.7779620",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.1.7779620",
@@ -22732,7 +23164,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.2.8568313",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.2.8568313",
@@ -22773,7 +23205,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.7856742",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7856742",
@@ -22815,7 +23247,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.7956693",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7956693",
@@ -22857,7 +23289,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.8079956",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.8079956",
@@ -22899,7 +23331,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.8215888",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/24.0.8215888",
@@ -22940,7 +23372,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8151533",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8151533",
@@ -22982,7 +23414,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8221429",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8221429",
@@ -23024,7 +23456,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8355429",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8355429",
@@ -23066,7 +23498,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8528842",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8528842",
@@ -23108,7 +23540,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8775105",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.0.8775105",
@@ -23149,7 +23581,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.1.8937393",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.1.8937393",
@@ -23190,7 +23622,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.2.9519653",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.2.9519653",
@@ -23231,7 +23663,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10404224",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10404224",
@@ -23273,7 +23705,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10636728",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10636728",
@@ -23315,7 +23747,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10792818",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.0.10792818",
@@ -23356,7 +23788,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.1.10909125",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.1.10909125",
@@ -23397,7 +23829,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.2.11394342",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.2.11394342",
@@ -23438,7 +23870,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.3.11579264",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.3.11579264",
@@ -23479,7 +23911,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11718014",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11718014",
@@ -23521,7 +23953,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11902837",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11902837",
@@ -23563,7 +23995,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.12077973",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.0.12077973",
@@ -23604,7 +24036,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.1.12297006",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.1.12297006",
@@ -23645,7 +24077,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.2.12479018",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.2.12479018",
@@ -23686,7 +24118,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.3.13750724",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.3.13750724",
@@ -23727,7 +24159,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12433566",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12433566",
@@ -23769,7 +24201,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12674087",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12674087",
@@ -23811,7 +24243,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12916984",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12916984",
@@ -23853,7 +24285,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.13004108",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.0.13004108",
@@ -23894,7 +24326,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.1.13356709",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.1.13356709",
@@ -23935,7 +24367,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.2.13676358",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.2.13676358",
@@ -23976,7 +24408,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13113456",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13113456",
@@ -24018,7 +24450,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13599879",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13599879",
@@ -24060,7 +24492,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13846066",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13846066",
@@ -24102,7 +24534,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14033849",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.14033849",
@@ -24144,7 +24576,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14206865",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/29.0.14206865",
@@ -24185,7 +24617,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.14904198",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.14904198",
@@ -24227,7 +24659,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.15729638",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.15729638",
@@ -24269,7 +24701,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.16138531",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.16138531",
@@ -24311,7 +24743,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.16248370",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/30.0.16248370",
@@ -24368,7 +24800,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24423,7 +24855,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24478,7 +24910,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24533,7 +24965,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -24589,7 +25021,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24644,7 +25076,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -24701,7 +25133,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -24758,7 +25190,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24813,7 +25245,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24854,7 +25286,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24896,7 +25328,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24937,7 +25369,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24986,7 +25418,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25035,7 +25467,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25083,7 +25515,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25132,7 +25564,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25180,7 +25612,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25228,7 +25660,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25276,7 +25708,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25325,7 +25757,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25373,7 +25805,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25421,7 +25853,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25470,7 +25902,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25519,7 +25951,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25568,7 +26000,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25682,21 +26114,21 @@
           {
             "arch": "all",
             "os": "macosx",
-            "sha1": "eca4effbe35f4968139b051bbb16753302a3c33c",
-            "size": 16597640,
+            "sha1": "d48920e2650321710b4d15d3acd9e277d59cd55b",
+            "size": 16597626,
             "url": "https://dl.google.com/android/repository/platform-tools_r37.0.3-darwin.zip"
           },
           {
             "arch": "all",
             "os": "windows",
-            "sha1": "b3fde5239ad89229d5a9178375b81c9887a24172",
-            "size": 8188595,
+            "sha1": "7fea85bc18d0480bc81d3603952d666f49496e5a",
+            "size": 8188601,
             "url": "https://dl.google.com/android/repository/platform-tools_r37.0.3-win.zip"
           }
         ],
         "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 20769,
-        "license": "android-sdk-preview-license",
+        "last-available-day": 20782,
+        "license": "android-sdk-license",
         "name": "platform-tools",
         "path": "platform-tools",
         "revision": "37.0.3",
@@ -25724,7 +26156,7 @@
           }
         ],
         "displayName": "Android SDK Platform 10",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-10",
@@ -25757,7 +26189,7 @@
           }
         ],
         "displayName": "Android SDK Platform 11",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-11",
@@ -25790,7 +26222,7 @@
           }
         ],
         "displayName": "Android SDK Platform 12",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-12",
@@ -25823,7 +26255,7 @@
           }
         ],
         "displayName": "Android SDK Platform 13",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-13",
@@ -25856,7 +26288,7 @@
           }
         ],
         "displayName": "Android SDK Platform 14",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-14",
@@ -25889,7 +26321,7 @@
           }
         ],
         "displayName": "Android SDK Platform 15",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-15",
@@ -25922,7 +26354,7 @@
           }
         ],
         "displayName": "Android SDK Platform 16",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-16",
@@ -25955,7 +26387,7 @@
           }
         ],
         "displayName": "Android SDK Platform 17",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-17",
@@ -25988,7 +26420,7 @@
           }
         ],
         "displayName": "Android SDK Platform 18",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-18",
@@ -26021,7 +26453,7 @@
           }
         ],
         "displayName": "Android SDK Platform 19",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-19",
@@ -26068,7 +26500,7 @@
           }
         ],
         "displayName": "Android SDK Platform 2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26102,7 +26534,7 @@
           }
         ],
         "displayName": "Android SDK Platform 20",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-20",
@@ -26135,7 +26567,7 @@
           }
         ],
         "displayName": "Android SDK Platform 21",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-21",
@@ -26168,7 +26600,7 @@
           }
         ],
         "displayName": "Android SDK Platform 22",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-22",
@@ -26201,7 +26633,7 @@
           }
         ],
         "displayName": "Android SDK Platform 23",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-23",
@@ -26234,7 +26666,7 @@
           }
         ],
         "displayName": "Android SDK Platform 24",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-24",
@@ -26267,7 +26699,7 @@
           }
         ],
         "displayName": "Android SDK Platform 25",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-25",
@@ -26300,7 +26732,7 @@
           }
         ],
         "displayName": "Android SDK Platform 26",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-26",
@@ -26333,7 +26765,7 @@
           }
         ],
         "displayName": "Android SDK Platform 27",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-27",
@@ -26366,7 +26798,7 @@
           }
         ],
         "displayName": "Android SDK Platform 28",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-28",
@@ -26399,7 +26831,7 @@
           }
         ],
         "displayName": "Android SDK Platform 29",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-29",
@@ -26446,7 +26878,7 @@
           }
         ],
         "displayName": "Android SDK Platform 3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26480,7 +26912,7 @@
           }
         ],
         "displayName": "Android SDK Platform 30",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-30",
@@ -26513,7 +26945,7 @@
           }
         ],
         "displayName": "Android SDK Platform 31",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-31",
@@ -26546,7 +26978,7 @@
           }
         ],
         "displayName": "Android SDK Platform 32",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-32",
@@ -26579,7 +27011,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33",
@@ -26613,7 +27045,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33-ext5",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33-ext5",
@@ -26647,7 +27079,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26682,7 +27114,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34-ext12",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-34-ext12",
@@ -26715,7 +27147,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35",
@@ -26748,7 +27180,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35-ext15",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35-ext15",
@@ -26781,7 +27213,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36",
@@ -26814,7 +27246,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36.1",
@@ -26847,7 +27279,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36-ext19",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36-ext19",
@@ -26880,7 +27312,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.0",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.0",
@@ -26914,7 +27346,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.1",
@@ -26948,7 +27380,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.2",
@@ -26996,7 +27428,7 @@
           }
         ],
         "displayName": "Android SDK Platform 4",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -27044,7 +27476,7 @@
           }
         ],
         "displayName": "Android SDK Platform 5",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -27092,7 +27524,7 @@
           }
         ],
         "displayName": "Android SDK Platform 6",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -27126,7 +27558,7 @@
           }
         ],
         "displayName": "Android SDK Platform 7",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-7",
@@ -27159,7 +27591,7 @@
           }
         ],
         "displayName": "Android SDK Platform 8",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-8",
@@ -27192,7 +27624,7 @@
           }
         ],
         "displayName": "Android SDK Platform 9",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-9",
@@ -27225,7 +27657,7 @@
           }
         ],
         "displayName": "Android SDK Platform canary-20261104",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-canary-20261104",
@@ -27259,7 +27691,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.2-beta1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.2-beta1",
@@ -27293,7 +27725,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.2-beta3",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.2-beta3",
@@ -27327,7 +27759,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCake",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -27378,7 +27810,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API S",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/2",
@@ -27417,7 +27849,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 29-30",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/1",
@@ -27463,7 +27895,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 31-36",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/3",
@@ -27490,7 +27922,7 @@
           }
         ],
         "displayName": "Sources for Android 14",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "obsolete": "true",
@@ -27519,7 +27951,7 @@
           }
         ],
         "displayName": "Sources for Android 15",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-15",
@@ -27547,7 +27979,7 @@
           }
         ],
         "displayName": "Sources for Android 16",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-16",
@@ -27575,7 +28007,7 @@
           }
         ],
         "displayName": "Sources for Android 17",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-17",
@@ -27603,7 +28035,7 @@
           }
         ],
         "displayName": "Sources for Android 18",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-18",
@@ -27631,7 +28063,7 @@
           }
         ],
         "displayName": "Sources for Android 19",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-19",
@@ -27659,7 +28091,7 @@
           }
         ],
         "displayName": "Sources for Android 20",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-20",
@@ -27687,7 +28119,7 @@
           }
         ],
         "displayName": "Sources for Android 21",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-21",
@@ -27715,7 +28147,7 @@
           }
         ],
         "displayName": "Sources for Android 22",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-22",
@@ -27743,7 +28175,7 @@
           }
         ],
         "displayName": "Sources for Android 23",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-23",
@@ -27771,7 +28203,7 @@
           }
         ],
         "displayName": "Sources for Android 24",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-24",
@@ -27799,7 +28231,7 @@
           }
         ],
         "displayName": "Sources for Android 25",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-25",
@@ -27827,7 +28259,7 @@
           }
         ],
         "displayName": "Sources for Android 26",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-26",
@@ -27855,7 +28287,7 @@
           }
         ],
         "displayName": "Sources for Android 27",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-27",
@@ -27883,7 +28315,7 @@
           }
         ],
         "displayName": "Sources for Android 28",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-28",
@@ -27911,7 +28343,7 @@
           }
         ],
         "displayName": "Sources for Android 29",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-29",
@@ -27939,7 +28371,7 @@
           }
         ],
         "displayName": "Sources for Android 30",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-30",
@@ -27967,7 +28399,7 @@
           }
         ],
         "displayName": "Sources for Android 31",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-31",
@@ -27995,7 +28427,7 @@
           }
         ],
         "displayName": "Sources for Android 32",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-32",
@@ -28023,7 +28455,7 @@
           }
         ],
         "displayName": "Sources for Android 33",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-33",
@@ -28052,7 +28484,7 @@
           }
         ],
         "displayName": "Sources for Android 34",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-34",
@@ -28081,7 +28513,7 @@
           }
         ],
         "displayName": "Sources for Android 35",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-35",
@@ -28110,7 +28542,7 @@
           }
         ],
         "displayName": "Sources for Android 36",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36",
@@ -28138,7 +28570,7 @@
           }
         ],
         "displayName": "Sources for Android 36.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36.1",
@@ -28166,7 +28598,7 @@
           }
         ],
         "displayName": "Sources for Android 37.0",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.0",
@@ -28195,7 +28627,7 @@
           }
         ],
         "displayName": "Sources for Android 37.1",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.1",
@@ -28224,7 +28656,7 @@
           }
         ],
         "displayName": "Sources for Android 37.2",
-        "last-available-day": 20769,
+        "last-available-day": 20782,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.2",
