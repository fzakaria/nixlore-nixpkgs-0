From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv.test-suite: 9529415a949efd74 -> a1442c415cdf42ac
Date: Sun, 01 Nov 2026 16:35:48 +0000
Message-ID: <581822.patch.89077a88f318@nixpkgs.nixlore.dev>
In-Reply-To: <581822@nixpkgs.nixlore.dev>
References: <581822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581822/commits/89077a88f318ac9a2bc305076730a123aa165fa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/repo.json | 2008 +++++++++++-------
 1 file changed, 1260 insertions(+), 748 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index 8e973859cd44..0ff5c74d9969 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -12,7 +12,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-10",
@@ -66,7 +66,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-11",
@@ -113,7 +113,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-12",
@@ -165,7 +165,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-12",
@@ -203,7 +203,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-13",
@@ -255,7 +255,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-13",
@@ -293,7 +293,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-14",
@@ -347,7 +347,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-15",
@@ -408,7 +408,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-16",
@@ -469,7 +469,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-17",
@@ -530,7 +530,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-18",
@@ -591,7 +591,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-19",
@@ -652,7 +652,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-21",
@@ -713,7 +713,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-22",
@@ -775,7 +775,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-24",
@@ -836,7 +836,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-25",
@@ -897,7 +897,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-3",
@@ -944,7 +944,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-4",
@@ -991,7 +991,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-5",
@@ -1038,7 +1038,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-6",
@@ -1085,7 +1085,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-7",
@@ -1132,7 +1132,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-8",
@@ -1179,7 +1179,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-9",
@@ -1227,7 +1227,7 @@
         }
       ],
       "displayName": "Android Support Repository",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-android-m2repository",
       "path": "extras/android/m2repository",
@@ -1258,7 +1258,7 @@
         }
       ],
       "displayName": "Android Emulator hypervisor driver (installer)",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-Android_Emulator_Hypervisor_Driver",
       "path": "extras/google/Android_Emulator_Hypervisor_Driver",
@@ -1289,7 +1289,7 @@
         }
       ],
       "displayName": "Google AdMob Ads SDK",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-admob_ads_sdk",
       "path": "extras/google/admob_ads_sdk",
@@ -1318,7 +1318,7 @@
         }
       ],
       "displayName": "Google Analytics App Tracking SDK",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-analytics_sdk_v2",
       "path": "extras/google/analytics_sdk_v2",
@@ -1368,7 +1368,7 @@
         }
       ],
       "displayName": "Android Auto Desktop Head Unit Emulator",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-auto",
       "path": "extras/google/auto",
@@ -1394,7 +1394,7 @@
         }
       ],
       "displayName": "Google Cloud Messaging for Android Library",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-gcm",
       "path": "extras/google/gcm",
@@ -1423,7 +1423,7 @@
         }
       ],
       "displayName": "Google Play services",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services",
       "path": "extras/google/google_play_services",
@@ -1452,7 +1452,7 @@
         }
       ],
       "displayName": "Google Play services for Froyo",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services_froyo",
       "path": "extras/google/google_play_services_froyo",
@@ -1481,7 +1481,7 @@
         }
       ],
       "displayName": "Google Play Instant Development SDK (Deprecated)",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-instantapps",
       "path": "extras/google/instantapps",
@@ -1512,7 +1512,7 @@
         }
       ],
       "displayName": "Google Repository",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-m2repository",
       "path": "extras/google/m2repository",
@@ -1541,7 +1541,7 @@
         }
       ],
       "displayName": "Google Play APK Expansion library",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-market_apk_expansion",
       "path": "extras/google/market_apk_expansion",
@@ -1570,7 +1570,7 @@
         }
       ],
       "displayName": "Google Play Licensing Library",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-market_licensing",
       "path": "extras/google/market_licensing",
@@ -1599,7 +1599,7 @@
         }
       ],
       "displayName": "Android Auto API Simulators",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-simulators",
       "path": "extras/google/simulators",
@@ -1628,7 +1628,7 @@
         }
       ],
       "displayName": "Google USB Driver",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-usb_driver",
       "path": "extras/google/usb_driver",
@@ -1657,7 +1657,7 @@
         }
       ],
       "displayName": "Google Web Driver",
-      "last-available-day": 20735,
+      "last-available-day": 20758,
       "license": "android-sdk-license",
       "name": "extras-google-webdriver",
       "path": "extras/google/webdriver",
@@ -1690,7 +1690,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-10-default-armeabi-v7a",
           "path": "system-images/android-10/default/armeabi-v7a",
@@ -1722,7 +1722,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-10-default-x86",
           "path": "system-images/android-10/default/x86",
@@ -1756,7 +1756,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-armeabi-v7a",
           "path": "system-images/android-10/google_apis/armeabi-v7a",
@@ -1792,7 +1792,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-x86",
           "path": "system-images/android-10/google_apis/x86",
@@ -1832,7 +1832,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-14-default-armeabi-v7a",
           "path": "system-images/android-14/default/armeabi-v7a",
@@ -1868,7 +1868,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-15-default-armeabi-v7a",
           "path": "system-images/android-15/default/armeabi-v7a",
@@ -1900,7 +1900,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-15-default-x86",
           "path": "system-images/android-15/default/x86",
@@ -1934,7 +1934,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-armeabi-v7a",
           "path": "system-images/android-15/google_apis/armeabi-v7a",
@@ -1970,7 +1970,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-x86",
           "path": "system-images/android-15/google_apis/x86",
@@ -2010,7 +2010,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-16-default-armeabi-v7a",
           "path": "system-images/android-16/default/armeabi-v7a",
@@ -2042,7 +2042,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "mips-android-sysimage-license",
           "name": "system-image-16-default-mips",
           "path": "system-images/android-16/default/mips",
@@ -2074,7 +2074,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-16-default-x86",
           "path": "system-images/android-16/default/x86",
@@ -2108,7 +2108,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-armeabi-v7a",
           "path": "system-images/android-16/google_apis/armeabi-v7a",
@@ -2144,7 +2144,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-x86",
           "path": "system-images/android-16/google_apis/x86",
@@ -2184,7 +2184,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-17-default-armeabi-v7a",
           "path": "system-images/android-17/default/armeabi-v7a",
@@ -2216,7 +2216,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "mips-android-sysimage-license",
           "name": "system-image-17-default-mips",
           "path": "system-images/android-17/default/mips",
@@ -2248,7 +2248,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-17-default-x86",
           "path": "system-images/android-17/default/x86",
@@ -2286,7 +2286,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-armeabi-v7a",
           "path": "system-images/android-17/google_apis/armeabi-v7a",
@@ -2322,7 +2322,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-x86",
           "path": "system-images/android-17/google_apis/x86",
@@ -2362,7 +2362,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-18-default-armeabi-v7a",
           "path": "system-images/android-18/default/armeabi-v7a",
@@ -2394,7 +2394,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-18-default-x86",
           "path": "system-images/android-18/default/x86",
@@ -2428,7 +2428,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-armeabi-v7a",
           "path": "system-images/android-18/google_apis/armeabi-v7a",
@@ -2464,7 +2464,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-x86",
           "path": "system-images/android-18/google_apis/x86",
@@ -2504,7 +2504,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-19-default-armeabi-v7a",
           "path": "system-images/android-19/default/armeabi-v7a",
@@ -2536,7 +2536,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-19-default-x86",
           "path": "system-images/android-19/default/x86",
@@ -2570,7 +2570,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-armeabi-v7a",
           "path": "system-images/android-19/google_apis/armeabi-v7a",
@@ -2606,7 +2606,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-x86",
           "path": "system-images/android-19/google_apis/x86",
@@ -2646,7 +2646,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-armeabi-v7a",
           "path": "system-images/android-21/android-tv/armeabi-v7a",
@@ -2678,7 +2678,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-x86",
           "path": "system-images/android-21/android-tv/x86",
@@ -2712,7 +2712,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-21-default-arm64-v8a",
           "path": "system-images/android-21/default/arm64-v8a",
@@ -2744,7 +2744,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-21-default-armeabi-v7a",
           "path": "system-images/android-21/default/armeabi-v7a",
@@ -2776,7 +2776,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86",
           "path": "system-images/android-21/default/x86",
@@ -2808,7 +2808,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86_64",
           "path": "system-images/android-21/default/x86_64",
@@ -2842,7 +2842,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-arm64-v8a",
           "path": "system-images/android-21/google_apis/arm64-v8a",
@@ -2878,7 +2878,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-armeabi-v7a",
           "path": "system-images/android-21/google_apis/armeabi-v7a",
@@ -2914,7 +2914,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86",
           "path": "system-images/android-21/google_apis/x86",
@@ -2950,7 +2950,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86_64",
           "path": "system-images/android-21/google_apis/x86_64",
@@ -2990,7 +2990,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-22-android-tv-x86",
           "path": "system-images/android-22/android-tv/x86",
@@ -3024,7 +3024,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-22-default-arm64-v8a",
           "path": "system-images/android-22/default/arm64-v8a",
@@ -3056,7 +3056,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-22-default-armeabi-v7a",
           "path": "system-images/android-22/default/armeabi-v7a",
@@ -3088,7 +3088,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86",
           "path": "system-images/android-22/default/x86",
@@ -3120,7 +3120,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86_64",
           "path": "system-images/android-22/default/x86_64",
@@ -3154,7 +3154,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-arm64-v8a",
           "path": "system-images/android-22/google_apis/arm64-v8a",
@@ -3190,7 +3190,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-armeabi-v7a",
           "path": "system-images/android-22/google_apis/armeabi-v7a",
@@ -3226,7 +3226,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86",
           "path": "system-images/android-22/google_apis/x86",
@@ -3262,7 +3262,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86_64",
           "path": "system-images/android-22/google_apis/x86_64",
@@ -3302,7 +3302,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-armeabi-v7a",
           "path": "system-images/android-23/android-tv/armeabi-v7a",
@@ -3334,7 +3334,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-x86",
           "path": "system-images/android-23/android-tv/x86",
@@ -3368,7 +3368,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-23-default-arm64-v8a",
           "path": "system-images/android-23/default/arm64-v8a",
@@ -3400,7 +3400,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-23-default-armeabi-v7a",
           "path": "system-images/android-23/default/armeabi-v7a",
@@ -3432,7 +3432,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86",
           "path": "system-images/android-23/default/x86",
@@ -3464,7 +3464,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86_64",
           "path": "system-images/android-23/default/x86_64",
@@ -3498,7 +3498,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-arm64-v8a",
           "path": "system-images/android-23/google_apis/arm64-v8a",
@@ -3534,7 +3534,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-armeabi-v7a",
           "path": "system-images/android-23/google_apis/armeabi-v7a",
@@ -3570,7 +3570,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86",
           "path": "system-images/android-23/google_apis/x86",
@@ -3606,7 +3606,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86_64",
           "path": "system-images/android-23/google_apis/x86_64",
@@ -3646,7 +3646,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-24-android-tv-x86",
           "path": "system-images/android-24/android-tv/x86",
@@ -3680,7 +3680,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-24-default-arm64-v8a",
           "path": "system-images/android-24/default/arm64-v8a",
@@ -3712,7 +3712,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-24-default-armeabi-v7a",
           "path": "system-images/android-24/default/armeabi-v7a",
@@ -3744,7 +3744,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86",
           "path": "system-images/android-24/default/x86",
@@ -3776,7 +3776,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86_64",
           "path": "system-images/android-24/default/x86_64",
@@ -3810,7 +3810,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-arm64-v8a",
           "path": "system-images/android-24/google_apis/arm64-v8a",
@@ -3846,7 +3846,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86",
           "path": "system-images/android-24/google_apis/x86",
@@ -3882,7 +3882,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86_64",
           "path": "system-images/android-24/google_apis/x86_64",
@@ -3920,7 +3920,7 @@
             }
           ],
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis_playstore-x86",
           "path": "system-images/android-24/google_apis_playstore/x86",
@@ -3960,7 +3960,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-25-android-tv-x86",
           "path": "system-images/android-25/android-tv/x86",
@@ -3994,7 +3994,7 @@
             }
           ],
           "displayName": "Android Wear ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-armeabi-v7a",
           "path": "system-images/android-25/android-wear/armeabi-v7a",
@@ -4026,7 +4026,7 @@
             }
           ],
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-x86",
           "path": "system-images/android-25/android-wear/x86",
@@ -4060,7 +4060,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-25-default-arm64-v8a",
           "path": "system-images/android-25/default/arm64-v8a",
@@ -4092,7 +4092,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86",
           "path": "system-images/android-25/default/x86",
@@ -4124,7 +4124,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86_64",
           "path": "system-images/android-25/default/x86_64",
@@ -4158,7 +4158,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-arm64-v8a",
           "path": "system-images/android-25/google_apis/arm64-v8a",
@@ -4194,7 +4194,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-armeabi-v7a",
           "path": "system-images/android-25/google_apis/armeabi-v7a",
@@ -4230,7 +4230,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86",
           "path": "system-images/android-25/google_apis/x86",
@@ -4266,7 +4266,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86_64",
           "path": "system-images/android-25/google_apis/x86_64",
@@ -4304,7 +4304,7 @@
             }
           ],
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis_playstore-x86",
           "path": "system-images/android-25/google_apis_playstore/x86",
@@ -4356,7 +4356,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-android-tv-x86",
           "path": "system-images/android-26/android-tv/x86",
@@ -4390,7 +4390,7 @@
             }
           ],
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-26-android-wear-x86",
           "path": "system-images/android-26/android-wear/x86",
@@ -4436,7 +4436,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-26-default-arm64-v8a",
           "path": "system-images/android-26/default/arm64-v8a",
@@ -4468,7 +4468,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86",
           "path": "system-images/android-26/default/x86",
@@ -4500,7 +4500,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86_64",
           "path": "system-images/android-26/default/x86_64",
@@ -4546,7 +4546,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-arm64-v8a",
           "path": "system-images/android-26/google_apis/arm64-v8a",
@@ -4594,7 +4594,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86",
           "path": "system-images/android-26/google_apis/x86",
@@ -4642,7 +4642,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86_64",
           "path": "system-images/android-26/google_apis/x86_64",
@@ -4692,7 +4692,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-google_apis_playstore-x86",
           "path": "system-images/android-26/google_apis_playstore/x86",
@@ -4732,7 +4732,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-27-android-tv-x86",
           "path": "system-images/android-27/android-tv/x86",
@@ -4778,7 +4778,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-27-default-arm64-v8a",
           "path": "system-images/android-27/default/arm64-v8a",
@@ -4810,7 +4810,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86",
           "path": "system-images/android-27/default/x86",
@@ -4842,7 +4842,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86_64",
           "path": "system-images/android-27/default/x86_64",
@@ -4888,7 +4888,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-arm64-v8a",
           "path": "system-images/android-27/google_apis/arm64-v8a",
@@ -4936,7 +4936,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-x86",
           "path": "system-images/android-27/google_apis/x86",
@@ -4986,7 +4986,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis_playstore-x86",
           "path": "system-images/android-27/google_apis_playstore/x86",
@@ -5038,7 +5038,7 @@
             }
           },
           "displayName": "Automotive Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-28-android-automotive-playstore-x86",
           "path": "system-images/android-28/android-automotive-playstore/x86",
@@ -5076,7 +5076,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-android-tv-x86",
           "path": "system-images/android-28/android-tv/x86",
@@ -5110,7 +5110,7 @@
             }
           ],
           "displayName": "Wear OS Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-28-android-wear-x86",
           "path": "system-images/android-28/android-wear/x86",
@@ -5156,7 +5156,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-28-default-arm64-v8a",
           "path": "system-images/android-28/default/arm64-v8a",
@@ -5188,7 +5188,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86",
           "path": "system-images/android-28/default/x86",
@@ -5220,7 +5220,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86_64",
           "path": "system-images/android-28/default/x86_64",
@@ -5266,7 +5266,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-arm64-v8a",
           "path": "system-images/android-28/google_apis/arm64-v8a",
@@ -5314,7 +5314,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis-x86",
           "path": "system-images/android-28/google_apis/x86",
@@ -5362,7 +5362,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-x86_64",
           "path": "system-images/android-28/google_apis/x86_64",
@@ -5412,7 +5412,7 @@
             }
           },
           "displayName": "Google ARM64-V8a Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-28/google_apis_playstore/arm64-v8a",
@@ -5460,7 +5460,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86",
           "path": "system-images/android-28/google_apis_playstore/x86",
@@ -5508,7 +5508,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86_64",
           "path": "system-images/android-28/google_apis_playstore/x86_64",
@@ -5560,7 +5560,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-29-android-automotive-playstore-x86",
           "path": "system-images/android-29/android-automotive-playstore/x86",
@@ -5610,7 +5610,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-29-android-tv-x86",
           "path": "system-images/android-29/android-tv/x86",
@@ -5644,7 +5644,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-29-default-arm64-v8a",
           "path": "system-images/android-29/default/arm64-v8a",
@@ -5702,7 +5702,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86",
           "path": "system-images/android-29/default/x86",
@@ -5760,7 +5760,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86_64",
           "path": "system-images/android-29/default/x86_64",
@@ -5806,7 +5806,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis-arm64-v8a",
           "path": "system-images/android-29/google_apis/arm64-v8a",
@@ -5854,7 +5854,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86",
           "path": "system-images/android-29/google_apis/x86",
@@ -5902,7 +5902,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86_64",
           "path": "system-images/android-29/google_apis/x86_64",
@@ -5952,7 +5952,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-29/google_apis_playstore/arm64-v8a",
@@ -6014,7 +6014,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86",
           "path": "system-images/android-29/google_apis_playstore/x86",
@@ -6076,7 +6076,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86_64",
           "path": "system-images/android-29/google_apis_playstore/x86_64",
@@ -6128,7 +6128,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-30-android-automotive-playstore-x86_64",
           "path": "system-images/android-30/android-automotive-playstore/x86_64",
@@ -6178,7 +6178,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-android-tv-x86",
           "path": "system-images/android-30/android-tv/x86",
@@ -6212,7 +6212,7 @@
             }
           ],
           "displayName": "Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-arm64-v8a",
           "path": "system-images/android-30/android-wear/arm64-v8a",
@@ -6244,7 +6244,7 @@
             }
           ],
           "displayName": "Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-x86",
           "path": "system-images/android-30/android-wear/x86",
@@ -6278,7 +6278,7 @@
             }
           ],
           "displayName": "China version of Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-cn-arm64-v8a",
           "path": "system-images/android-30/android-wear-cn/arm64-v8a",
@@ -6310,7 +6310,7 @@
             }
           ],
           "displayName": "China version of Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-cn-x86",
           "path": "system-images/android-30/android-wear-cn/x86",
@@ -6344,7 +6344,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-30-default-arm64-v8a",
           "path": "system-images/android-30/default/arm64-v8a",
@@ -6388,7 +6388,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-30-default-x86_64",
           "path": "system-images/android-30/default/x86_64",
@@ -6434,7 +6434,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis-arm64-v8a",
           "path": "system-images/android-30/google_apis/arm64-v8a",
@@ -6482,7 +6482,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86",
           "path": "system-images/android-30/google_apis/x86",
@@ -6530,7 +6530,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86_64",
           "path": "system-images/android-30/google_apis/x86_64",
@@ -6587,7 +6587,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-30/google_apis_playstore/arm64-v8a",
@@ -6649,7 +6649,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis_playstore-x86",
           "path": "system-images/android-30/google_apis_playstore/x86",
@@ -6711,7 +6711,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-x86_64",
           "path": "system-images/android-30/google_apis_playstore/x86_64",
@@ -6763,7 +6763,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-arm64-v8a",
           "path": "system-images/android-31/android-tv/arm64-v8a",
@@ -6807,7 +6807,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-x86",
           "path": "system-images/android-31/android-tv/x86",
@@ -6853,7 +6853,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-31-default-arm64-v8a",
           "path": "system-images/android-31/default/arm64-v8a",
@@ -6897,7 +6897,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-31-default-x86_64",
           "path": "system-images/android-31/default/x86_64",
@@ -6943,7 +6943,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis-arm64-v8a",
           "path": "system-images/android-31/google_apis/arm64-v8a",
@@ -6991,7 +6991,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-31-google_apis-x86_64",
           "path": "system-images/android-31/google_apis/x86_64",
@@ -7048,7 +7048,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-31/google_apis_playstore/arm64-v8a",
@@ -7096,7 +7096,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-x86_64",
           "path": "system-images/android-31/google_apis_playstore/x86_64",
@@ -7148,7 +7148,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-32/android-automotive-playstore/arm64-v8a",
@@ -7201,7 +7201,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-x86_64",
           "path": "system-images/android-32/android-automotive-playstore/x86_64",
@@ -7256,7 +7256,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-32-default-arm64-v8a",
           "path": "system-images/android-32/default/arm64-v8a",
@@ -7300,7 +7300,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-32-default-x86_64",
           "path": "system-images/android-32/default/x86_64",
@@ -7346,7 +7346,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis-arm64-v8a",
           "path": "system-images/android-32/google_apis/arm64-v8a",
@@ -7394,7 +7394,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis-x86_64",
           "path": "system-images/android-32/google_apis/x86_64",
@@ -7451,7 +7451,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-32/google_apis_playstore/arm64-v8a",
@@ -7513,7 +7513,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis_playstore-x86_64",
           "path": "system-images/android-32/google_apis_playstore/x86_64",
@@ -7565,7 +7565,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-arm64-v8a",
           "path": "system-images/android-33/android-automotive/arm64-v8a",
@@ -7618,7 +7618,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-x86_64",
           "path": "system-images/android-33/android-automotive/x86_64",
@@ -7673,7 +7673,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-arm64-v8a",
           "path": "system-images/android-33/android-tv/arm64-v8a",
@@ -7717,7 +7717,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-x86",
           "path": "system-images/android-33/android-tv/x86",
@@ -7751,7 +7751,7 @@
             }
           ],
           "displayName": "Wear OS 4 ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-arm64-v8a",
           "path": "system-images/android-33/android-wear/arm64-v8a",
@@ -7783,7 +7783,7 @@
             }
           ],
           "displayName": "Wear OS 4 Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-x86_64",
           "path": "system-images/android-33/android-wear/x86_64",
@@ -7829,7 +7829,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-33-default-arm64-v8a",
           "path": "system-images/android-33/default/arm64-v8a",
@@ -7873,7 +7873,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-33-default-x86_64",
           "path": "system-images/android-33/default/x86_64",
@@ -7919,7 +7919,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis-arm64-v8a",
           "path": "system-images/android-33/google_apis/arm64-v8a",
@@ -7967,7 +7967,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis-x86_64",
           "path": "system-images/android-33/google_apis/x86_64",
@@ -8017,7 +8017,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33/google_apis_playstore/arm64-v8a",
@@ -8065,7 +8065,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis_playstore-x86_64",
           "path": "system-images/android-33/google_apis_playstore/x86_64",
@@ -8131,7 +8131,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33-ext4/google_apis_playstore/arm64-v8a",
@@ -8180,7 +8180,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-33x-google_apis_playstore-x86_64",
           "path": "system-images/android-33-ext4/google_apis_playstore/x86_64",
@@ -8233,7 +8233,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-arm64-v8a",
           "path": "system-images/android-34/android-tv/arm64-v8a",
@@ -8278,7 +8278,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-x86",
           "path": "system-images/android-34/android-tv/x86",
@@ -8313,7 +8313,7 @@
             }
           ],
           "displayName": "Wear OS 5 ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-arm64-v8a",
           "path": "system-images/android-34/android-wear/arm64-v8a",
@@ -8345,7 +8345,7 @@
             }
           ],
           "displayName": "Wear OS 5 Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-x86_64",
           "path": "system-images/android-34/android-wear/x86_64",
@@ -8391,7 +8391,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34-default-arm64-v8a",
           "path": "system-images/android-34/default/arm64-v8a",
@@ -8435,7 +8435,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34-default-x86_64",
           "path": "system-images/android-34/default/x86_64",
@@ -8481,7 +8481,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis-arm64-v8a",
           "path": "system-images/android-34/google_apis/arm64-v8a",
@@ -8530,7 +8530,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis-x86_64",
           "path": "system-images/android-34/google_apis/x86_64",
@@ -8581,7 +8581,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34/google_apis_playstore/arm64-v8a",
@@ -8630,7 +8630,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis_playstore-x86_64",
           "path": "system-images/android-34/google_apis_playstore/x86_64",
@@ -8683,7 +8683,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive/arm64-v8a",
@@ -8736,7 +8736,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-x86_64",
           "path": "system-images/android-34-ext9/android-automotive/x86_64",
@@ -8791,7 +8791,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive-playstore/arm64-v8a",
@@ -8844,7 +8844,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-playstore-x86_64",
           "path": "system-images/android-34-ext9/android-automotive-playstore/x86_64",
@@ -8913,7 +8913,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34-ext12/google_apis_playstore/arm64-v8a",
@@ -8962,7 +8962,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-34x-google_apis_playstore-x86_64",
           "path": "system-images/android-34-ext12/google_apis_playstore/x86_64",
@@ -9003,7 +9003,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-arm64-v8a",
           "path": "system-images/android-35/android-wear/arm64-v8a",
@@ -9035,7 +9035,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-x86_64",
           "path": "system-images/android-35/android-wear/x86_64",
@@ -9081,7 +9081,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35-default-arm64-v8a",
           "path": "system-images/android-35/default/arm64-v8a",
@@ -9126,7 +9126,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35-default-x86_64",
           "path": "system-images/android-35/default/x86_64",
@@ -9173,7 +9173,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis-arm64-v8a",
           "path": "system-images/android-35/google_apis/arm64-v8a",
@@ -9222,7 +9222,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis-x86_64",
           "path": "system-images/android-35/google_apis/x86_64",
@@ -9273,7 +9273,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore/arm64-v8a",
@@ -9322,7 +9322,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore-x86_64",
           "path": "system-images/android-35/google_apis_playstore/x86_64",
@@ -9373,7 +9373,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore_ps16k/arm64-v8a",
@@ -9426,7 +9426,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-35/google_apis_playstore_ps16k/x86_64",
@@ -9481,7 +9481,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-35/google_apis_ps16k/arm64-v8a",
@@ -9534,7 +9534,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_ps16k-x86_64",
           "path": "system-images/android-35/google_apis_ps16k/x86_64",
@@ -9573,9 +9573,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "57954251f8067926f90e87b8f7bfaaebb14804c0",
-              "size": 1423204133,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-35-ext15_r03.zip"
+              "sha1": "c09e314f49e53b23721147480db60de7dd903399",
+              "size": 1363609651,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-35-ext15_r04.zip"
             }
           ],
           "dependencies": {
@@ -9591,13 +9591,13 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-arm64-v8a",
           "path": "system-images/android-35-ext15/android-automotive/arm64-v8a",
           "revision": "35x-android-automotive-arm64-v8a",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "4"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -9626,9 +9626,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "608cbbc33005fb4a13ad041c8a0e76f3033ac0f5",
-              "size": 1461955988,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-35-ext15_r03.zip"
+              "sha1": "0ddb2dd3cf225407000c32e5d73a3f3529c6e94c",
+              "size": 1402295681,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-35-ext15_r04.zip"
             }
           ],
           "dependencies": {
@@ -9644,13 +9644,13 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-x86_64",
           "path": "system-images/android-35-ext15/android-automotive/x86_64",
           "revision": "35x-android-automotive-x86_64",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "4"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -9681,9 +9681,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "18d0e0be69d9883321d547ce099897196a7d646c",
-              "size": 1516199389,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-35-ext15_playstore_r03.zip"
+              "sha1": "08d5c7d0f73d9f9622dbb5f5f54c3213d2c8c73d",
+              "size": 1438069622,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-35-ext15_playstore_r04.zip"
             }
           ],
           "dependencies": {
@@ -9699,13 +9699,13 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-35-ext15/android-automotive-playstore/arm64-v8a",
           "revision": "35x-android-automotive-playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "4"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -9734,9 +9734,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "75df7f594424350bbdb59ef31c9b2e98951993f1",
-              "size": 1567573000,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-35-ext15_playstore_r03.zip"
+              "sha1": "1b6fb39b3b4e891af03fca425e5e6bd625c3cc2e",
+              "size": 1489450896,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-35-ext15_playstore_r04.zip"
             }
           ],
           "dependencies": {
@@ -9752,13 +9752,13 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-playstore-x86_64",
           "path": "system-images/android-35-ext15/android-automotive-playstore/x86_64",
           "revision": "35x-android-automotive-playstore-x86_64",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "4"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -9795,7 +9795,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-arm64-v8a",
           "path": "system-images/android-35-ext15/android-wear/arm64-v8a",
@@ -9828,7 +9828,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-x86_64",
           "path": "system-images/android-35-ext15/android-wear/x86_64",
@@ -9875,7 +9875,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis/arm64-v8a",
@@ -9924,7 +9924,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis-x86_64",
           "path": "system-images/android-35-ext15/google_apis/x86_64",
@@ -9975,7 +9975,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis_playstore/arm64-v8a",
@@ -10024,7 +10024,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis_playstore-x86_64",
           "path": "system-images/android-35-ext15/google_apis_playstore/x86_64",
@@ -10077,7 +10077,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-arm64-v8a",
           "path": "system-images/android-36/android-tv/arm64-v8a",
@@ -10122,7 +10122,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-x86",
           "path": "system-images/android-36/android-tv/x86",
@@ -10167,7 +10167,7 @@
             }
           },
           "displayName": "Android TV Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-x86_64",
           "path": "system-images/android-36/android-tv/x86_64",
@@ -10202,7 +10202,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-signed-arm64-v8a",
           "path": "system-images/android-36/android-wear-signed/arm64-v8a",
@@ -10235,7 +10235,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-signed-x86_64",
           "path": "system-images/android-36/android-wear-signed/x86_64",
@@ -10282,7 +10282,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36-default-arm64-v8a",
           "path": "system-images/android-36/default/arm64-v8a",
@@ -10327,7 +10327,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36-default-x86_64",
           "path": "system-images/android-36/default/x86_64",
@@ -10374,7 +10374,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis-arm64-v8a",
           "path": "system-images/android-36/google_apis/arm64-v8a",
@@ -10423,7 +10423,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis-x86_64",
           "path": "system-images/android-36/google_apis/x86_64",
@@ -10474,7 +10474,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore/arm64-v8a",
@@ -10523,7 +10523,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_playstore-x86_64",
           "path": "system-images/android-36/google_apis_playstore/x86_64",
@@ -10574,7 +10574,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore_ps16k/arm64-v8a",
@@ -10627,7 +10627,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-36/google_apis_playstore_ps16k/x86_64",
@@ -10682,7 +10682,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-36/google_apis_ps16k/arm64-v8a",
@@ -10735,7 +10735,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_ps16k-x86_64",
           "path": "system-images/android-36/google_apis_ps16k/x86_64",
@@ -10780,7 +10780,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-signed-arm64-v8a",
           "path": "system-images/android-36.1/android-wear-signed/arm64-v8a",
@@ -10813,7 +10813,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-signed-x86_64",
           "path": "system-images/android-36.1/android-wear-signed/x86_64",
@@ -10860,7 +10860,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis-arm64-v8a",
           "path": "system-images/android-36.1/google_apis/arm64-v8a",
@@ -10909,7 +10909,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis-x86_64",
           "path": "system-images/android-36.1/google_apis/x86_64",
@@ -10960,7 +10960,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_playstore/arm64-v8a",
@@ -11009,7 +11009,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_playstore-x86_64",
           "path": "system-images/android-36.1/google_apis_playstore/x86_64",
@@ -11060,7 +11060,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/arm64-v8a",
@@ -11113,7 +11113,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/x86_64",
@@ -11168,7 +11168,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_ps16k/arm64-v8a",
@@ -11221,7 +11221,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_ps16k-x86_64",
           "path": "system-images/android-36.1/google_apis_ps16k/x86_64",
@@ -11278,7 +11278,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis/arm64-v8a",
@@ -11327,7 +11327,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis-x86_64",
           "path": "system-images/android-36-ext19/google_apis/x86_64",
@@ -11378,7 +11378,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis_playstore/arm64-v8a",
@@ -11427,7 +11427,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis_playstore-x86_64",
           "path": "system-images/android-36-ext19/google_apis_playstore/x86_64",
@@ -11468,7 +11468,7 @@
             }
           ],
           "displayName": "Wear OS 7.0 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-37.0-android-wear-signed-arm64-v8a",
           "path": "system-images/android-37.0/android-wear-signed/arm64-v8a",
@@ -11501,7 +11501,7 @@
             }
           ],
           "displayName": "Wear OS 7.0 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-37.0-android-wear-signed-x86_64",
           "path": "system-images/android-37.0/android-wear-signed/x86_64",
@@ -11524,15 +11524,107 @@
           }
         }
       },
+      "default": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "f94cb780748169b5944b7c2e5c0693e5077ec8c4",
+              "size": 865756849,
+              "url": "https://dl.google.com/android/repository/sys-img/android/arm64-v8a-37.0_r06.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "37",
+                "micro:2": "11",
+                "minor:1": "2"
+              }
+            }
+          },
+          "displayName": "ARM 64 v8a System Image",
+          "last-available-day": 20758,
+          "license": "android-sdk-license",
+          "name": "system-image-37.0-default-arm64-v8a",
+          "path": "system-images/android-37.0/default/arm64-v8a",
+          "revision": "37.0-default-arm64-v8a",
+          "revision-details": {
+            "major:0": "6"
+          },
+          "type-details": {
+            "abi:4": "arm64-v8a",
+            "api-level:0": "37.0",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "22",
+            "tag:3": {
+              "display:1": "Default Android System Image",
+              "id:0": "default"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "8842a57a6b146423debb46c1496a9c0986aa1b9e",
+              "size": 907680404,
+              "url": "https://dl.google.com/android/repository/sys-img/android/x86_64-37.0_r06.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "37",
+                "micro:2": "11",
+                "minor:1": "2"
+              }
+            }
+          },
+          "displayName": "Intel x86_64 Atom System Image",
+          "last-available-day": 20758,
+          "license": "android-sdk-license",
+          "name": "system-image-37.0-default-x86_64",
+          "path": "system-images/android-37.0/default/x86_64",
+          "revision": "37.0-default-x86_64",
+          "revision-details": {
+            "major:0": "6"
+          },
+          "type-details": {
+            "abi:4": "x86_64",
+            "api-level:0": "37.0",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "22",
+            "tag:3": {
+              "display:1": "Default Android System Image",
+              "id:0": "default"
+            }
+          }
+        }
+      },
       "google_apis": {
         "arm64-v8a": {
           "archives": [
             {
               "arch": "all",
               "os": "all",
-              "sha1": "e007fb23024c59bffdf944b95c61143bc38101ce",
-              "size": 2194282378,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-37.0_r06.zip"
+              "sha1": "7a8bfff584798fe87caa4d4883f6ade4658a185b",
+              "size": 2104098168,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-37.0_r08.zip"
             }
           ],
           "dependencies": {
@@ -11541,22 +11633,23 @@
                 "path": "emulator"
               },
               "min-revision:0": {
-                "major:0": "36",
+                "major:0": "37",
                 "micro:2": "11",
-                "minor:1": "5"
+                "minor:1": "2"
               }
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis-arm64-v8a",
           "path": "system-images/android-37.0/google_apis/arm64-v8a",
           "revision": "37.0-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "8"
           },
           "type-details": {
+            "abi:5": "arm64-v8a",
             "abi:6": "arm64-v8a",
             "api-level:0": "37.0",
             "base-extension:2": "true",
@@ -11572,6 +11665,10 @@
               "display:1": "AI Glasses Compatible",
               "id:0": "ai_glasses_compatible"
             },
+            "vendor:4": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            },
             "vendor:5": {
               "display:1": "Google Inc.",
               "id:0": "google"
@@ -11583,9 +11680,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "629e507fd5b737c2c836b12b52c81cd0e3b12399",
-              "size": 2234615040,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-37.0_r06.zip"
+              "sha1": "a266cfbcf4d6c769b166c0af4d68eff0e4f4a5e3",
+              "size": 2143899425,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-37.0_r08.zip"
             }
           ],
           "dependencies": {
@@ -11594,22 +11691,23 @@
                 "path": "emulator"
               },
               "min-revision:0": {
-                "major:0": "36",
+                "major:0": "37",
                 "micro:2": "11",
-                "minor:1": "5"
+                "minor:1": "2"
               }
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis-x86_64",
           "path": "system-images/android-37.0/google_apis/x86_64",
           "revision": "37.0-google_apis-x86_64",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "8"
           },
           "type-details": {
+            "abi:5": "x86_64",
             "abi:6": "x86_64",
             "api-level:0": "37.0",
             "base-extension:2": "true",
@@ -11625,6 +11723,10 @@
               "display:1": "AI Glasses Compatible",
               "id:0": "ai_glasses_compatible"
             },
+            "vendor:4": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            },
             "vendor:5": {
               "display:1": "Google Inc.",
               "id:0": "google"
@@ -11638,9 +11740,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "642cf494464b4d1d4d37fa50630fe153599be3fb",
-              "size": 2257751510,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-37.0_r06.zip"
+              "sha1": "ac251e27178d78cffb0b7ee577d79643491a89a6",
+              "size": 2166618231,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-37.0_r08.zip"
             }
           ],
           "dependencies": {
@@ -11649,22 +11751,23 @@
                 "path": "emulator"
               },
               "min-revision:0": {
-                "major:0": "36",
+                "major:0": "37",
                 "micro:2": "11",
-                "minor:1": "5"
+                "minor:1": "2"
               }
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_playstore/arm64-v8a",
           "revision": "37.0-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "8"
           },
           "type-details": {
+            "abi:5": "arm64-v8a",
             "abi:6": "arm64-v8a",
             "api-level:0": "37.0",
             "base-extension:2": "true",
@@ -11680,6 +11783,10 @@
               "display:1": "AI Glasses Compatible",
               "id:0": "ai_glasses_compatible"
             },
+            "vendor:4": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            },
             "vendor:5": {
               "display:1": "Google Inc.",
               "id:0": "google"
@@ -11691,9 +11798,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "6950c614f07592b18d21a6e3e65d40a9aa1c3635",
-              "size": 2326241523,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-37.0_r06.zip"
+              "sha1": "7ba53fe131fad2cfc3de2b88e32fde5c529fc9c7",
+              "size": 2233472201,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-37.0_r08.zip"
             }
           ],
           "dependencies": {
@@ -11702,22 +11809,23 @@
                 "path": "emulator"
               },
               "min-revision:0": {
-                "major:0": "36",
+                "major:0": "37",
                 "micro:2": "11",
-                "minor:1": "5"
+                "minor:1": "2"
               }
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_playstore-x86_64",
           "path": "system-images/android-37.0/google_apis_playstore/x86_64",
           "revision": "37.0-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "8"
           },
           "type-details": {
+            "abi:5": "x86_64",
             "abi:6": "x86_64",
             "api-level:0": "37.0",
             "base-extension:2": "true",
@@ -11733,6 +11841,10 @@
               "display:1": "AI Glasses Compatible",
               "id:0": "ai_glasses_compatible"
             },
+            "vendor:4": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            },
             "vendor:5": {
               "display:1": "Google Inc.",
               "id:0": "google"
@@ -11746,9 +11858,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "069f7d13a78bc96034bc0d4e490dbb804c658e0a",
-              "size": 2215923493,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.0_r07.zip"
+              "sha1": "fd7cc5f4a3b1921038fb2149120369387db6d33d",
+              "size": 2215914441,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.0_r08.zip"
             }
           ],
           "dependencies": {
@@ -11757,20 +11869,20 @@
                 "path": "emulator"
               },
               "min-revision:0": {
-                "major:0": "36",
+                "major:0": "37",
                 "micro:2": "11",
-                "minor:1": "6"
+                "minor:1": "2"
               }
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "37.0-google_apis_playstore_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "7"
+            "major:0": "8"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -11808,9 +11920,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "ef188725fe9e63a05f9543e53ab4bb3230d40db4",
-              "size": 2217434979,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.0_r07.zip"
+              "sha1": "c4045d6728f08a6e9593e7b281f11494efde3cb3",
+              "size": 2217428432,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.0_r08.zip"
             }
           ],
           "dependencies": {
@@ -11819,20 +11931,20 @@
                 "path": "emulator"
               },
               "min-revision:0": {
-                "major:0": "36",
+                "major:0": "37",
                 "micro:2": "11",
-                "minor:1": "6"
+                "minor:1": "2"
               }
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/x86_64",
           "revision": "37.0-google_apis_playstore_ps16k-x86_64",
           "revision-details": {
-            "major:0": "7"
+            "major:0": "8"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -11872,9 +11984,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "a661370122e12de2a9d81da44c838511b3c89277",
-              "size": 2101816074,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.0_r07.zip"
+              "sha1": "6ce19849a4b3cf29b356073cee35a5b7c4bde999",
+              "size": 2101801346,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.0_r08.zip"
             }
           ],
           "dependencies": {
@@ -11883,20 +11995,20 @@
                 "path": "emulator"
               },
               "min-revision:0": {
-                "major:0": "36",
+                "major:0": "37",
                 "micro:2": "11",
-                "minor:1": "6"
+                "minor:1": "2"
               }
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_ps16k/arm64-v8a",
           "revision": "37.0-google_apis_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "7"
+            "major:0": "8"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -11934,9 +12046,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "9c50c3299708039310c98c94d698a75861b2f1bf",
-              "size": 2081395296,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.0_r07.zip"
+              "sha1": "3e04f6c168a573640e63fdd8afd71a3c4d947f64",
+              "size": 2081411720,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.0_r08.zip"
             }
           ],
           "dependencies": {
@@ -11945,20 +12057,20 @@
                 "path": "emulator"
               },
               "min-revision:0": {
-                "major:0": "36",
+                "major:0": "37",
                 "micro:2": "11",
-                "minor:1": "6"
+                "minor:1": "2"
               }
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.0/google_apis_ps16k/x86_64",
           "revision": "37.0-google_apis_ps16k-x86_64",
           "revision-details": {
-            "major:0": "7"
+            "major:0": "8"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -12018,7 +12130,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.1-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.1/google_apis_playstore_ps16k/arm64-v8a",
@@ -12071,7 +12183,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-37.1-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.1/google_apis_playstore_ps16k/x86_64",
@@ -12126,7 +12238,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.1-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.1/google_apis_ps16k/arm64-v8a",
@@ -12179,7 +12291,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-37.1-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.1/google_apis_ps16k/x86_64",
@@ -12218,9 +12330,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "9d22f8df90540bf69e485678112b650327946182",
-              "size": 2392933986,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.2_r06.zip"
+              "sha1": "f122aef335c57a0ae39d0459cc796e56c912029e",
+              "size": 2384795563,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.2_r07.zip"
             }
           ],
           "dependencies": {
@@ -12236,13 +12348,13 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.2-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.2/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "37.2-google_apis_playstore_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "7"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -12271,9 +12383,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "6c047cb5139cba013588ed56c2022e3f60f8c3d2",
-              "size": 2461856017,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.2_r06.zip"
+              "sha1": "5defe7eeaf0d73c245d76888b298322e90a882b9",
+              "size": 2453971990,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.2_r07.zip"
             }
           ],
           "dependencies": {
@@ -12289,13 +12401,13 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-37.2-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.2/google_apis_playstore_ps16k/x86_64",
           "revision": "37.2-google_apis_playstore_ps16k-x86_64",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "7"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -12326,9 +12438,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "efeb41ddbfefaf9b482204b4813bd62b9c650fe1",
-              "size": 2361918196,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.2_r06.zip"
+              "sha1": "db54b43ad91356833951d0a468ab6b4e5a2a6db5",
+              "size": 2353695331,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.2_r07.zip"
             }
           ],
           "dependencies": {
@@ -12344,13 +12456,13 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.2-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.2/google_apis_ps16k/arm64-v8a",
           "revision": "37.2-google_apis_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "7"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -12379,9 +12491,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "1153098a1544c160a9a4d8094e2647a48408ac5f",
-              "size": 2441741421,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.2_r06.zip"
+              "sha1": "19653fc402b2bafb02d1619006970318820e3431",
+              "size": 2433862944,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.2_r07.zip"
             }
           ],
           "dependencies": {
@@ -12397,13 +12509,13 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-37.2-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.2/google_apis_ps16k/x86_64",
           "revision": "37.2-google_apis_ps16k-x86_64",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "7"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -12454,7 +12566,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-canary-20261007/google_apis_playstore_ps16k/arm64-v8a",
@@ -12512,7 +12624,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-canary-20261007/google_apis_playstore_ps16k/x86_64",
@@ -12572,7 +12684,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-canary-20261007/google_apis_ps16k/arm64-v8a",
@@ -12630,7 +12742,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis_ps16k-x86_64",
           "path": "system-images/android-canary-20261007/google_apis_ps16k/x86_64",
@@ -12692,7 +12804,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.2-beta1/google_apis_playstore_ps16k/arm64-v8a",
@@ -12746,7 +12858,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.2-beta1/google_apis_playstore_ps16k/x86_64",
@@ -12802,7 +12914,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.2-beta1/google_apis_ps16k/arm64-v8a",
@@ -12856,7 +12968,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.2-beta1/google_apis_ps16k/x86_64",
@@ -12890,6 +13002,76 @@
       }
     },
     "DEV": {
+      "android-wear-signed": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "fb21aa7161ac062b522e33c6fc10a55e848e1de5",
+              "size": 1311142115,
+              "url": "https://dl.google.com/android/repository/sys-img/android-wear/arm64-v8a-37.2-beta1_signed_r01.zip"
+            }
+          ],
+          "displayName": "Wear OS 7.1 ARM 64 v8a System Image (signed)",
+          "last-available-day": 20758,
+          "license": "android-sdk-preview-license",
+          "name": "system-image-DEV-android-wear-signed-arm64-v8a",
+          "path": "system-images/android-37.2-beta1/android-wear-signed/arm64-v8a",
+          "revision": "DEV-android-wear-signed-arm64-v8a",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:5": "arm64-v8a",
+            "api-level:0": "37.2",
+            "base-extension:3": "true",
+            "codename:1": "DEV",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:2": "24",
+            "tag:4": {
+              "display:1": "Wear OS 7.1",
+              "id:0": "android-wear"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "d60704911377768b35833f17266f3c078c8fd277",
+              "size": 1343345557,
+              "url": "https://dl.google.com/android/repository/sys-img/android-wear/x86_64-37.2-beta1_signed_r01.zip"
+            }
+          ],
+          "displayName": "Wear OS 7.1 Intel x86_64 Atom System Image (signed)",
+          "last-available-day": 20758,
+          "license": "android-sdk-preview-license",
+          "name": "system-image-DEV-android-wear-signed-x86_64",
+          "path": "system-images/android-37.2-beta1/android-wear-signed/x86_64",
+          "revision": "DEV-android-wear-signed-x86_64",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:5": "x86_64",
+            "api-level:0": "37.2",
+            "base-extension:3": "true",
+            "codename:1": "DEV",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:2": "24",
+            "tag:4": {
+              "display:1": "Wear OS 7.1",
+              "id:0": "android-wear"
+            }
+          }
+        }
+      },
       "google_apis_playstore_ps16k": {
         "arm64-v8a": {
           "archives": [
@@ -12914,7 +13096,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-DEV-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.2-beta3/google_apis_playstore_ps16k/arm64-v8a",
@@ -12968,7 +13150,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-DEV-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.2-beta3/google_apis_playstore_ps16k/x86_64",
@@ -13024,7 +13206,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-DEV-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.2-beta3/google_apis_ps16k/arm64-v8a",
@@ -13078,7 +13260,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20735,
+          "last-available-day": 20758,
           "license": "android-sdk-license",
           "name": "system-image-DEV-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.2-beta3/google_apis_ps16k/x86_64",
@@ -13128,11 +13310,11 @@
     }
   },
   "latest": {
-    "build": "0.1.1",
+    "build": "0.1.3",
     "build-tools": "37.0.0",
     "cmake": "4.1.2",
     "cmdline-tools": "23.0",
-    "emulator": "37.2.12",
+    "emulator": "37.2.13",
     "emulators": "0",
     "ndk": "30.0.16248370",
     "ndk-bundle": "22.1.7171670",
@@ -13141,7 +13323,7 @@
     "skiaparser": "8",
     "sources": "37.2",
     "tools": "26.1.1",
-    "fingerprint": "9529415a949efd74"
+    "fingerprint": "a1442c415cdf42ac"
   },
   "licenses": {
     "android-googletv-license": [
@@ -13209,7 +13391,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build",
         "path": "build/lightbuild/0.0.10-alpha01",
@@ -13258,7 +13440,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build",
         "path": "build/lightbuild/0.0.20-alpha01",
@@ -13307,7 +13489,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build",
         "path": "build/lightbuild/0.0.20-alpha02",
@@ -13324,34 +13506,109 @@
           }
         }
       },
-      "0.1.1": {
+      "0.0.30": {
         "archives": [
           {
-            "arch": "all",
-            "os": "all",
-            "sha1": "e8f0cca1fad5ab0411ef315fb9cb2274c30f6415",
-            "size": 191115,
-            "url": "https://dl.google.com/android/repository/templates-sdk-package-15508551.zip"
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "110c0ee6b9d1f12227230b99c7901f5a1f2860c8",
+            "size": 131543753,
+            "url": "https://dl.google.com/android/repository/lume-daemon-linux_x64-16707469.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "222855058bc4b69d9a2789af4b7bd80dcaa68905",
+            "size": 127063891,
+            "url": "https://dl.google.com/android/repository/lume-daemon-darwin_x64-16707469.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "be6f46c95e2c5d9e54ce62f3cdfa1231f6cd3d1d",
+            "size": 125295161,
+            "url": "https://dl.google.com/android/repository/lume-daemon-darwin_aarch64-16707469.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "0939b82ca369349e042529dc61695c5c85a51a93",
+            "size": 126033799,
+            "url": "https://dl.google.com/android/repository/lume-daemon-windows_x64-16707469.zip"
           }
         ],
-        "displayName": "Android Project Templates",
-        "last-available-day": 20735,
+        "displayName": "Lightbuild",
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build",
-        "path": "build/templates",
-        "revision": "0.1.1",
+        "path": "build/lightbuild/0.0.30",
+        "revision": "0.0.30",
         "revision-details": {
           "major:0": "0",
-          "micro:2": "1",
-          "minor:1": "1"
+          "micro:2": "30",
+          "minor:1": "0"
         },
         "type-details": {
           "element-attributes": {
             "xsi:type": "ns5:genericDetailsType"
           }
         }
-      }
-    },
+      },
+      "0.1.1": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "all",
+            "sha1": "e8f0cca1fad5ab0411ef315fb9cb2274c30f6415",
+            "size": 191115,
+            "url": "https://dl.google.com/android/repository/templates-sdk-package-15508551.zip"
+          }
+        ],
+        "displayName": "Android Project Templates",
+        "last-available-day": 20735,
+        "license": "android-sdk-license",
+        "name": "build",
+        "path": "build/templates",
+        "revision": "0.1.1",
+        "revision-details": {
+          "major:0": "0",
+          "micro:2": "1",
+          "minor:1": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "0.1.3": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "all",
+            "sha1": "4aa3ad1d16f8af53ed2bd1653f2b578ae3fb7384",
+            "size": 302064,
+            "url": "https://dl.google.com/android/repository/templates-sdk-package-16732273.zip"
+          }
+        ],
+        "displayName": "Android Project Templates",
+        "last-available-day": 20758,
+        "license": "android-sdk-license",
+        "name": "build",
+        "path": "build/templates",
+        "revision": "0.1.3",
+        "revision-details": {
+          "major:0": "0",
+          "micro:2": "3",
+          "minor:1": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      }
+    },
     "build-tools": {
       "17.0.0": {
         "archives": [
@@ -13378,7 +13635,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 17",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13420,7 +13677,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 18.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13462,7 +13719,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 18.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13504,7 +13761,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 18.1.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13546,7 +13803,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13588,7 +13845,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13630,7 +13887,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.0.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13672,7 +13929,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.0.3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13714,7 +13971,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/19.1.0",
@@ -13755,7 +14012,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 20",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/20.0.0",
@@ -13796,7 +14053,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13838,7 +14095,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13880,7 +14137,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.0.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13922,7 +14179,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13964,7 +14221,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.1.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14006,7 +14263,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.1.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/21.1.2",
@@ -14047,7 +14304,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 22",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14089,7 +14346,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 22.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/22.0.1",
@@ -14130,7 +14387,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14172,7 +14429,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.1",
@@ -14213,7 +14470,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23.0.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.2",
@@ -14254,7 +14511,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23.0.3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.3",
@@ -14295,7 +14552,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.0",
@@ -14336,7 +14593,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.1",
@@ -14377,7 +14634,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24.0.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.2",
@@ -14418,7 +14675,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24.0.3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.3",
@@ -14459,7 +14716,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.0",
@@ -14500,7 +14757,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.1",
@@ -14541,7 +14798,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25.0.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.2",
@@ -14582,7 +14839,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25.0.3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.3",
@@ -14623,7 +14880,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.0",
@@ -14664,7 +14921,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.1",
@@ -14705,7 +14962,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26.0.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.2",
@@ -14746,7 +15003,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26.0.3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.3",
@@ -14787,7 +15044,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.0",
@@ -14828,7 +15085,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.1",
@@ -14869,7 +15126,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27.0.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.2",
@@ -14910,7 +15167,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27.0.3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.3",
@@ -14951,7 +15208,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.0",
@@ -14992,7 +15249,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28-rc1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15035,7 +15292,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28-rc2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15078,7 +15335,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.1",
@@ -15119,7 +15376,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28.0.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.2",
@@ -15160,7 +15417,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28.0.3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.3",
@@ -15201,7 +15458,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.0",
@@ -15242,7 +15499,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29-rc1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15285,7 +15542,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29-rc2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15328,7 +15585,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29-rc3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15371,7 +15628,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.1",
@@ -15412,7 +15669,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29.0.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.2",
@@ -15453,7 +15710,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29.0.3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.3",
@@ -15494,7 +15751,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.0",
@@ -15535,7 +15792,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.1",
@@ -15576,7 +15833,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30.0.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.2",
@@ -15617,7 +15874,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30.0.3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.3",
@@ -15658,7 +15915,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 31",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/31.0.0",
@@ -15699,7 +15956,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/32.0.0",
@@ -15740,7 +15997,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32.1-rc1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/32.1.0-rc1",
@@ -15782,7 +16039,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.0",
@@ -15823,7 +16080,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.1",
@@ -15864,7 +16121,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.2",
@@ -15905,7 +16162,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.3",
@@ -15946,7 +16203,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0",
@@ -15987,7 +16244,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc1",
@@ -16029,7 +16286,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc2",
@@ -16071,7 +16328,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc3",
@@ -16113,7 +16370,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0",
@@ -16154,7 +16411,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc1",
@@ -16196,7 +16453,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc2",
@@ -16238,7 +16495,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc3",
@@ -16280,7 +16537,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc4",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc4",
@@ -16322,7 +16579,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35.0.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.1",
@@ -16363,7 +16620,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0",
@@ -16404,7 +16661,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc1",
@@ -16446,7 +16703,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc3",
@@ -16488,7 +16745,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc4",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc4",
@@ -16530,7 +16787,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc5",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc5",
@@ -16572,7 +16829,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0",
@@ -16613,7 +16870,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1-rc1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0-rc1",
@@ -16655,7 +16912,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0",
@@ -16696,7 +16953,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc1",
@@ -16738,7 +16995,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc2",
@@ -16789,7 +17046,7 @@
           }
         ],
         "displayName": "CMake 3.10.2.4988404",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.10.2.4988404",
@@ -16830,7 +17087,7 @@
           }
         ],
         "displayName": "CMake 3.18.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.18.1",
@@ -16871,7 +17128,7 @@
           }
         ],
         "displayName": "CMake 3.22.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.22.1",
@@ -16912,7 +17169,7 @@
           }
         ],
         "displayName": "CMake 3.30.3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.3",
@@ -16953,7 +17210,7 @@
           }
         ],
         "displayName": "CMake 3.30.4",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.4",
@@ -16994,7 +17251,7 @@
           }
         ],
         "displayName": "CMake 3.30.5",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.5",
@@ -17035,7 +17292,7 @@
           }
         ],
         "displayName": "CMake 3.31.0",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.0",
@@ -17076,7 +17333,7 @@
           }
         ],
         "displayName": "CMake 3.31.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.1",
@@ -17117,7 +17374,7 @@
           }
         ],
         "displayName": "CMake 3.31.4",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.4",
@@ -17158,7 +17415,7 @@
           }
         ],
         "displayName": "CMake 3.31.5",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.5",
@@ -17199,7 +17456,7 @@
           }
         ],
         "displayName": "CMake 3.31.6",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.6",
@@ -17247,7 +17504,7 @@
           }
         ],
         "displayName": "CMake 3.6.4111459",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.6.4111459",
@@ -17288,7 +17545,7 @@
           }
         ],
         "displayName": "CMake 4.0.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.2",
@@ -17329,7 +17586,7 @@
           }
         ],
         "displayName": "CMake 4.0.3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.3",
@@ -17370,7 +17627,7 @@
           }
         ],
         "displayName": "CMake 4.1.0",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.0",
@@ -17411,7 +17668,7 @@
           }
         ],
         "displayName": "CMake 4.1.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.1",
@@ -17452,7 +17709,7 @@
           }
         ],
         "displayName": "CMake 4.1.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.2",
@@ -17495,7 +17752,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/1.0",
@@ -17535,7 +17792,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/10.0",
@@ -17575,7 +17832,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/11.0",
@@ -17615,7 +17872,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/12.0",
@@ -17655,7 +17912,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0",
@@ -17695,7 +17952,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0-rc01",
@@ -17736,7 +17993,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/14.0-alpha01",
@@ -17777,7 +18034,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0",
@@ -17817,7 +18074,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0-alpha01",
@@ -17858,7 +18115,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/17.0",
@@ -17898,7 +18155,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0",
@@ -17938,7 +18195,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0-alpha01",
@@ -17979,7 +18236,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "obsolete": "true",
@@ -18020,7 +18277,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/2.1",
@@ -18060,7 +18317,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/20.0",
@@ -18100,7 +18357,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/21.0",
@@ -18147,7 +18404,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/22.0",
@@ -18194,7 +18451,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/23.0",
@@ -18234,7 +18491,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/3.0",
@@ -18274,7 +18531,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/4.0",
@@ -18314,7 +18571,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/5.0",
@@ -18354,7 +18611,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/6.0",
@@ -18394,7 +18651,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/7.0",
@@ -18434,7 +18691,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/8.0",
@@ -18474,7 +18731,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/9.0",
@@ -18587,6 +18844,54 @@
           }
         }
       },
+      "37.2.13": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "f41f9e31eb5ca64926603c03265c50bbc0ff4172",
+            "size": 349658551,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-16740729.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "b0c5fdc92430079436e9aec5983f14a5499de9b0",
+            "size": 488733162,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-16740729.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "6c5e61b873e11c7d1d08683bea089f762baee070",
+            "size": 416113219,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-16740729.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "4d7268aa7787c640ad892844e6c9a5f159e91ad3",
+            "size": 455344678,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-16740729.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20758,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "37.2.13",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "13",
+          "minor:1": "2"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "37.2.4": {
         "archives": [
           {
@@ -18682,6 +18987,54 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "37.3.6": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "4296551c0fce5928710bf29bd1ce6d4888372051",
+            "size": 354166476,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-16696583.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "15706ee161e274bce456aadc4b07a13a3909a160",
+            "size": 494022416,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-16696583.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "c6c088cd7c0dd76f0216a4a7057e3e78c07d4039",
+            "size": 424339082,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-16696583.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "a77fc745377fc3224255706fd8b77a5066756047",
+            "size": 460366285,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-16696583.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20758,
+        "license": "android-sdk-preview-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "37.3.6",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "6",
+          "minor:1": "3"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "emulators": {
@@ -18697,29 +19050,188 @@
           {
             "arch": "aarch64",
             "os": "macosx",
-            "sha1": "fe966af23653c134f0526f130a71f91d26a81e7e",
-            "size": 455414862,
-            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-15885905.zip"
+            "sha1": "fe966af23653c134f0526f130a71f91d26a81e7e",
+            "size": 455414862,
+            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-15885905.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "a9129e2aa5bd4df3877e634dcddbe5a414c72c5c",
+            "size": 274238564,
+            "url": "https://dl.google.com/android/repository/emulator_windows_x64-15885905.zip"
+          }
+        ],
+        "displayName": "Android Emulator (Preview)",
+        "last-available-day": 20676,
+        "license": "android-sdk-preview-license",
+        "name": "emulators",
+        "path": "emulators/15885905",
+        "revision": "0.0.1-rc15885905",
+        "revision-details": {
+          "major:0": "0",
+          "micro:2": "1",
+          "minor:1": "0",
+          "preview:3": "15885905"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "37.1.1": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "4a8c33a0961f1f92220c81685cca7b359a671876",
+            "size": 501654802,
+            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16013376.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "ac7a12fb630031521cb86ff8b8c522571632eb2a",
+            "size": 455764583,
+            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16013376.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "591724aa6d39b2f68b261d50d309d83eb838c2ea",
+            "size": 274607412,
+            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16013376.zip"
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
+        "last-available-day": 20758,
+        "license": "android-sdk-preview-license",
+        "name": "emulators",
+        "path": "emulators/16013376",
+        "revision": "37.1.1",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "1",
+          "minor:1": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "37.1.2": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "7dfd1a95ce66f950b78bb1b7c7edd48a9cb28f54",
+            "size": 519739418,
+            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16173978.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "2442cfa47774682b371a7ac9add304c8f4b8e953",
+            "size": 472776314,
+            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16173978.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "b69bfb9315c068b7451772014cc4d0cb7590e9d5",
+            "size": 286084841,
+            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16173978.zip"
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
+        "last-available-day": 20758,
+        "license": "android-sdk-preview-license",
+        "name": "emulators",
+        "path": "emulators/16173978",
+        "revision": "37.1.2",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "2",
+          "minor:1": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "37.1.3": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "8010cd7cf4220b14fafbd5b0fb3904564594f9fa",
+            "size": 507717130,
+            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16373346.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "a1f31ad23a69680319a4eedd0abe524e5b883e11",
+            "size": 465592620,
+            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16373346.zip"
           },
           {
             "arch": "x64",
             "os": "windows",
-            "sha1": "a9129e2aa5bd4df3877e634dcddbe5a414c72c5c",
-            "size": 274238564,
-            "url": "https://dl.google.com/android/repository/emulator_windows_x64-15885905.zip"
+            "sha1": "3a26aa55c372d9bd74ebfa8ad9c39d377da03a83",
+            "size": 286416689,
+            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16373346.zip"
           }
         ],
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
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20676,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "emulators",
-        "path": "emulators/15885905",
-        "revision": "0.0.1-rc15885905",
+        "path": "emulators/16373346",
+        "revision": "37.1.3",
         "revision-details": {
-          "major:0": "0",
-          "micro:2": "1",
-          "minor:1": "0",
-          "preview:3": "15885905"
+          "major:0": "37",
+          "micro:2": "3",
+          "minor:1": "1"
         },
         "type-details": {
           "element-attributes": {
@@ -18727,28 +19239,28 @@
           }
         }
       },
-      "37.1.1": {
+      "37.1.4": {
         "archives": [
           {
             "arch": "x64",
             "os": "linux",
-            "sha1": "4a8c33a0961f1f92220c81685cca7b359a671876",
-            "size": 501654802,
-            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16013376.zip"
+            "sha1": "b117aef28b3e1f767e52ca71b87e9f396afdee5d",
+            "size": 508506582,
+            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16551869.zip"
           },
           {
             "arch": "aarch64",
             "os": "macosx",
-            "sha1": "ac7a12fb630031521cb86ff8b8c522571632eb2a",
-            "size": 455764583,
-            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16013376.zip"
+            "sha1": "aa0968c29de31b6e15b2b06e2252791f6fb16b27",
+            "size": 474032124,
+            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16551869.zip"
           },
           {
             "arch": "x64",
             "os": "windows",
-            "sha1": "591724aa6d39b2f68b261d50d309d83eb838c2ea",
-            "size": 274607412,
-            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16013376.zip"
+            "sha1": "c64a002bb26c92e32164a9fd245bd7d0830b0eb8",
+            "size": 286219507,
+            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16551869.zip"
           }
         ],
         "dependencies": {
@@ -18764,14 +19276,14 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "emulators",
-        "path": "emulators/16013376",
-        "revision": "37.1.1",
+        "path": "emulators/16551869",
+        "revision": "37.1.4",
         "revision-details": {
           "major:0": "37",
-          "micro:2": "1",
+          "micro:2": "4",
           "minor:1": "1"
         },
         "type-details": {
@@ -18780,28 +19292,28 @@
           }
         }
       },
-      "37.1.2": {
+      "37.1.5": {
         "archives": [
           {
             "arch": "x64",
             "os": "linux",
-            "sha1": "7dfd1a95ce66f950b78bb1b7c7edd48a9cb28f54",
-            "size": 519739418,
-            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16173978.zip"
+            "sha1": "7299e98f7bd4d8be890091c0a06c0c4123166e16",
+            "size": 481754443,
+            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16606167.zip"
           },
           {
             "arch": "aarch64",
             "os": "macosx",
-            "sha1": "2442cfa47774682b371a7ac9add304c8f4b8e953",
-            "size": 472776314,
-            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16173978.zip"
+            "sha1": "8e8e39dded674a915bb3b88fe9227920b7ac20e8",
+            "size": 454256950,
+            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16606167.zip"
           },
           {
             "arch": "x64",
             "os": "windows",
-            "sha1": "b69bfb9315c068b7451772014cc4d0cb7590e9d5",
-            "size": 286084841,
-            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16173978.zip"
+            "sha1": "fadd0e83e468f3a0803eabf3abebd8d6137b5eff",
+            "size": 270629792,
+            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16606167.zip"
           }
         ],
         "dependencies": {
@@ -18817,14 +19329,14 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "emulators",
-        "path": "emulators/16173978",
-        "revision": "37.1.2",
+        "path": "emulators/16606167",
+        "revision": "37.1.5",
         "revision-details": {
           "major:0": "37",
-          "micro:2": "2",
+          "micro:2": "5",
           "minor:1": "1"
         },
         "type-details": {
@@ -18833,28 +19345,28 @@
           }
         }
       },
-      "37.1.3": {
+      "37.1.6": {
         "archives": [
           {
             "arch": "x64",
             "os": "linux",
-            "sha1": "8010cd7cf4220b14fafbd5b0fb3904564594f9fa",
-            "size": 507717130,
-            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16373346.zip"
+            "sha1": "cf5a6d03051eaec8b711f9029e5abe6711d20bc3",
+            "size": 482637533,
+            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16680254.zip"
           },
           {
             "arch": "aarch64",
             "os": "macosx",
-            "sha1": "a1f31ad23a69680319a4eedd0abe524e5b883e11",
-            "size": 465592620,
-            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16373346.zip"
+            "sha1": "547fb4adb58a2e3cbb686587fcc9985c5bf699d3",
+            "size": 454969747,
+            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16680254.zip"
           },
           {
             "arch": "x64",
             "os": "windows",
-            "sha1": "3a26aa55c372d9bd74ebfa8ad9c39d377da03a83",
-            "size": 286416689,
-            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16373346.zip"
+            "sha1": "50eebe243450f9e6c9ae96a3dd3d03bd23c78d57",
+            "size": 271540859,
+            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16680254.zip"
           }
         ],
         "dependencies": {
@@ -18870,14 +19382,14 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "emulators",
-        "path": "emulators/16373346",
-        "revision": "37.1.3",
+        "path": "emulators/16680254",
+        "revision": "37.1.6",
         "revision-details": {
           "major:0": "37",
-          "micro:2": "3",
+          "micro:2": "6",
           "minor:1": "1"
         },
         "type-details": {
@@ -18928,7 +19440,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 16.1.4479499",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/16.1.4479499",
@@ -18983,7 +19495,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 17.2.4988734",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/17.2.4988734",
@@ -19038,7 +19550,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 18.1.5063045",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/18.1.5063045",
@@ -19093,7 +19605,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 19.0.5232133",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "obsolete": "true",
@@ -19149,7 +19661,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 19.2.5345600",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/19.2.5345600",
@@ -19204,7 +19716,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.0.5392854",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -19261,7 +19773,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.0.5471264",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -19318,7 +19830,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.0.5594570",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.0.5594570",
@@ -19373,7 +19885,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.1.5948944",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.1.5948944",
@@ -19414,7 +19926,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.0.6011959",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.0.6011959",
@@ -19456,7 +19968,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.0.6113669",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.0.6113669",
@@ -19497,7 +20009,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6210238",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6210238",
@@ -19546,7 +20058,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6273396",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6273396",
@@ -19595,7 +20107,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6352462",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.1.6352462",
@@ -19643,7 +20155,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6363665",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6363665",
@@ -19692,7 +20204,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.2.6472646",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.2.6472646",
@@ -19740,7 +20252,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.3.6528147",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.3.6528147",
@@ -19788,7 +20300,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.4.7075529",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.4.7075529",
@@ -19836,7 +20348,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 22.0.6917172",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/22.0.6917172",
@@ -19885,7 +20397,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 22.0.7026061",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.0.7026061",
@@ -19933,7 +20445,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 22.1.7171670",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.1.7171670",
@@ -19981,7 +20493,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7123448",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7123448",
@@ -20030,7 +20542,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7196353",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7196353",
@@ -20079,7 +20591,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7272597",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7272597",
@@ -20128,7 +20640,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7344513",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7344513",
@@ -20170,7 +20682,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7421159",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7421159",
@@ -20212,7 +20724,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7530507",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7530507",
@@ -20254,7 +20766,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7599858",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.0.7599858",
@@ -20295,7 +20807,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.1.7779620",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.1.7779620",
@@ -20336,7 +20848,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.2.8568313",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.2.8568313",
@@ -20377,7 +20889,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.7856742",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7856742",
@@ -20419,7 +20931,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.7956693",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7956693",
@@ -20461,7 +20973,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.8079956",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.8079956",
@@ -20503,7 +21015,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.8215888",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/24.0.8215888",
@@ -20544,7 +21056,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8151533",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8151533",
@@ -20586,7 +21098,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8221429",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8221429",
@@ -20628,7 +21140,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8355429",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8355429",
@@ -20670,7 +21182,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8528842",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8528842",
@@ -20712,7 +21224,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8775105",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.0.8775105",
@@ -20753,7 +21265,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.1.8937393",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.1.8937393",
@@ -20794,7 +21306,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.2.9519653",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.2.9519653",
@@ -20835,7 +21347,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10404224",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10404224",
@@ -20877,7 +21389,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10636728",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10636728",
@@ -20919,7 +21431,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10792818",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.0.10792818",
@@ -20960,7 +21472,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.1.10909125",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.1.10909125",
@@ -21001,7 +21513,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.2.11394342",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.2.11394342",
@@ -21042,7 +21554,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.3.11579264",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.3.11579264",
@@ -21083,7 +21595,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11718014",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11718014",
@@ -21125,7 +21637,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11902837",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11902837",
@@ -21167,7 +21679,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.12077973",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.0.12077973",
@@ -21208,7 +21720,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.1.12297006",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.1.12297006",
@@ -21249,7 +21761,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.2.12479018",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.2.12479018",
@@ -21290,7 +21802,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.3.13750724",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.3.13750724",
@@ -21331,7 +21843,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12433566",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12433566",
@@ -21373,7 +21885,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12674087",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12674087",
@@ -21415,7 +21927,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12916984",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12916984",
@@ -21457,7 +21969,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.13004108",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.0.13004108",
@@ -21498,7 +22010,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.1.13356709",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.1.13356709",
@@ -21539,7 +22051,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.2.13676358",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.2.13676358",
@@ -21580,7 +22092,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13113456",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13113456",
@@ -21622,7 +22134,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13599879",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13599879",
@@ -21664,7 +22176,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13846066",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13846066",
@@ -21706,7 +22218,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14033849",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.14033849",
@@ -21748,7 +22260,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14206865",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/29.0.14206865",
@@ -21789,7 +22301,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.14904198",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.14904198",
@@ -21831,7 +22343,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.15729638",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.15729638",
@@ -21873,7 +22385,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.16138531",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.16138531",
@@ -21915,7 +22427,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.16248370",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/30.0.16248370",
@@ -21972,7 +22484,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22027,7 +22539,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22082,7 +22594,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22137,7 +22649,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -22193,7 +22705,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22248,7 +22760,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -22305,7 +22817,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -22362,7 +22874,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22417,7 +22929,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22458,7 +22970,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22500,7 +23012,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22541,7 +23053,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22590,7 +23102,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22639,7 +23151,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22687,7 +23199,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22736,7 +23248,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22784,7 +23296,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22832,7 +23344,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22880,7 +23392,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22929,7 +23441,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22977,7 +23489,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23025,7 +23537,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23074,7 +23586,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23123,7 +23635,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23172,7 +23684,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23217,7 +23729,7 @@
           }
         ],
         "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platform-tools",
         "path": "platform-tools",
@@ -23246,7 +23758,7 @@
           }
         ],
         "displayName": "Android SDK Platform 10",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-10",
@@ -23279,7 +23791,7 @@
           }
         ],
         "displayName": "Android SDK Platform 11",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-11",
@@ -23312,7 +23824,7 @@
           }
         ],
         "displayName": "Android SDK Platform 12",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-12",
@@ -23345,7 +23857,7 @@
           }
         ],
         "displayName": "Android SDK Platform 13",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-13",
@@ -23378,7 +23890,7 @@
           }
         ],
         "displayName": "Android SDK Platform 14",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-14",
@@ -23411,7 +23923,7 @@
           }
         ],
         "displayName": "Android SDK Platform 15",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-15",
@@ -23444,7 +23956,7 @@
           }
         ],
         "displayName": "Android SDK Platform 16",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-16",
@@ -23477,7 +23989,7 @@
           }
         ],
         "displayName": "Android SDK Platform 17",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-17",
@@ -23510,7 +24022,7 @@
           }
         ],
         "displayName": "Android SDK Platform 18",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-18",
@@ -23543,7 +24055,7 @@
           }
         ],
         "displayName": "Android SDK Platform 19",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-19",
@@ -23590,7 +24102,7 @@
           }
         ],
         "displayName": "Android SDK Platform 2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -23624,7 +24136,7 @@
           }
         ],
         "displayName": "Android SDK Platform 20",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-20",
@@ -23657,7 +24169,7 @@
           }
         ],
         "displayName": "Android SDK Platform 21",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-21",
@@ -23690,7 +24202,7 @@
           }
         ],
         "displayName": "Android SDK Platform 22",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-22",
@@ -23723,7 +24235,7 @@
           }
         ],
         "displayName": "Android SDK Platform 23",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-23",
@@ -23756,7 +24268,7 @@
           }
         ],
         "displayName": "Android SDK Platform 24",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-24",
@@ -23789,7 +24301,7 @@
           }
         ],
         "displayName": "Android SDK Platform 25",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-25",
@@ -23822,7 +24334,7 @@
           }
         ],
         "displayName": "Android SDK Platform 26",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-26",
@@ -23855,7 +24367,7 @@
           }
         ],
         "displayName": "Android SDK Platform 27",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-27",
@@ -23888,7 +24400,7 @@
           }
         ],
         "displayName": "Android SDK Platform 28",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-28",
@@ -23921,7 +24433,7 @@
           }
         ],
         "displayName": "Android SDK Platform 29",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-29",
@@ -23968,7 +24480,7 @@
           }
         ],
         "displayName": "Android SDK Platform 3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -24002,7 +24514,7 @@
           }
         ],
         "displayName": "Android SDK Platform 30",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-30",
@@ -24035,7 +24547,7 @@
           }
         ],
         "displayName": "Android SDK Platform 31",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-31",
@@ -24068,7 +24580,7 @@
           }
         ],
         "displayName": "Android SDK Platform 32",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-32",
@@ -24101,7 +24613,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33",
@@ -24135,7 +24647,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33-ext5",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33-ext5",
@@ -24169,7 +24681,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -24204,7 +24716,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34-ext12",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-34-ext12",
@@ -24237,7 +24749,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35",
@@ -24270,7 +24782,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35-ext15",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35-ext15",
@@ -24303,7 +24815,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36",
@@ -24336,7 +24848,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36.1",
@@ -24369,7 +24881,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36-ext19",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36-ext19",
@@ -24402,7 +24914,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.0",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.0",
@@ -24436,7 +24948,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.1",
@@ -24464,19 +24976,19 @@
           {
             "arch": "all",
             "os": "all",
-            "sha1": "4bec12a02162ff6852df50b5fcf8ee762b050966",
-            "size": 68056472,
-            "url": "https://dl.google.com/android/repository/platform-37.2_r01.zip"
+            "sha1": "d52b3062af96f7c4dfdca5a479cd1db33ae83762",
+            "size": 68094624,
+            "url": "https://dl.google.com/android/repository/platform-37.2_r02.zip"
           }
         ],
         "displayName": "Android SDK Platform 37.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.2",
         "revision": "37.2",
         "revision-details": {
-          "major:0": "1"
+          "major:0": "2"
         },
         "type-details": {
           "api-level:0": "37.2",
@@ -24518,7 +25030,7 @@
           }
         ],
         "displayName": "Android SDK Platform 4",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -24566,7 +25078,7 @@
           }
         ],
         "displayName": "Android SDK Platform 5",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -24614,7 +25126,7 @@
           }
         ],
         "displayName": "Android SDK Platform 6",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -24648,7 +25160,7 @@
           }
         ],
         "displayName": "Android SDK Platform 7",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-7",
@@ -24681,7 +25193,7 @@
           }
         ],
         "displayName": "Android SDK Platform 8",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-8",
@@ -24714,7 +25226,7 @@
           }
         ],
         "displayName": "Android SDK Platform 9",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-9",
@@ -24747,7 +25259,7 @@
           }
         ],
         "displayName": "Android SDK Platform canary-20261007",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-canary-20261007",
@@ -24781,7 +25293,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.2-beta1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.2-beta1",
@@ -24815,7 +25327,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.2-beta3",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.2-beta3",
@@ -24849,7 +25361,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCake",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -24900,7 +25412,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API S",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/2",
@@ -24939,7 +25451,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 29-30",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/1",
@@ -24985,7 +25497,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 31-36",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/3",
@@ -25012,7 +25524,7 @@
           }
         ],
         "displayName": "Sources for Android 14",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "obsolete": "true",
@@ -25041,7 +25553,7 @@
           }
         ],
         "displayName": "Sources for Android 15",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-15",
@@ -25069,7 +25581,7 @@
           }
         ],
         "displayName": "Sources for Android 16",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-16",
@@ -25097,7 +25609,7 @@
           }
         ],
         "displayName": "Sources for Android 17",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-17",
@@ -25125,7 +25637,7 @@
           }
         ],
         "displayName": "Sources for Android 18",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-18",
@@ -25153,7 +25665,7 @@
           }
         ],
         "displayName": "Sources for Android 19",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-19",
@@ -25181,7 +25693,7 @@
           }
         ],
         "displayName": "Sources for Android 20",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-20",
@@ -25209,7 +25721,7 @@
           }
         ],
         "displayName": "Sources for Android 21",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-21",
@@ -25237,7 +25749,7 @@
           }
         ],
         "displayName": "Sources for Android 22",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-22",
@@ -25265,7 +25777,7 @@
           }
         ],
         "displayName": "Sources for Android 23",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-23",
@@ -25293,7 +25805,7 @@
           }
         ],
         "displayName": "Sources for Android 24",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-24",
@@ -25321,7 +25833,7 @@
           }
         ],
         "displayName": "Sources for Android 25",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-25",
@@ -25349,7 +25861,7 @@
           }
         ],
         "displayName": "Sources for Android 26",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-26",
@@ -25377,7 +25889,7 @@
           }
         ],
         "displayName": "Sources for Android 27",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-27",
@@ -25405,7 +25917,7 @@
           }
         ],
         "displayName": "Sources for Android 28",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-28",
@@ -25433,7 +25945,7 @@
           }
         ],
         "displayName": "Sources for Android 29",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-29",
@@ -25461,7 +25973,7 @@
           }
         ],
         "displayName": "Sources for Android 30",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-30",
@@ -25489,7 +26001,7 @@
           }
         ],
         "displayName": "Sources for Android 31",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-31",
@@ -25517,7 +26029,7 @@
           }
         ],
         "displayName": "Sources for Android 32",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-32",
@@ -25545,7 +26057,7 @@
           }
         ],
         "displayName": "Sources for Android 33",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-33",
@@ -25574,7 +26086,7 @@
           }
         ],
         "displayName": "Sources for Android 34",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-34",
@@ -25603,7 +26115,7 @@
           }
         ],
         "displayName": "Sources for Android 35",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-35",
@@ -25632,7 +26144,7 @@
           }
         ],
         "displayName": "Sources for Android 36",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36",
@@ -25660,7 +26172,7 @@
           }
         ],
         "displayName": "Sources for Android 36.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36.1",
@@ -25688,7 +26200,7 @@
           }
         ],
         "displayName": "Sources for Android 37.0",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.0",
@@ -25717,7 +26229,7 @@
           }
         ],
         "displayName": "Sources for Android 37.1",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.1",
@@ -25746,7 +26258,7 @@
           }
         ],
         "displayName": "Sources for Android 37.2",
-        "last-available-day": 20735,
+        "last-available-day": 20758,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.2",
