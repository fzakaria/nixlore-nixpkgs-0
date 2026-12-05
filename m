From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv.test-suite: 1e05e30fd47f1544 -> bf7428801d4911f6
Date: Sat, 05 Dec 2026 03:39:40 +0000
Message-ID: <597784.patch.ed48b8b5c583@nixpkgs.nixlore.dev>
In-Reply-To: <597784@nixpkgs.nixlore.dev>
References: <597784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597784/commits/ed48b8b5c58340e894d998df5f095f2c633ffb5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/repo.json | 1642 ++++++++++--------
 1 file changed, 924 insertions(+), 718 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index 7a6bdf8e0f9d..153d40bd7e2d 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -12,7 +12,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-10",
@@ -66,7 +66,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-11",
@@ -113,7 +113,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-12",
@@ -165,7 +165,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-12",
@@ -203,7 +203,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-13",
@@ -255,7 +255,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-13",
@@ -293,7 +293,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-14",
@@ -347,7 +347,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-15",
@@ -408,7 +408,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-16",
@@ -469,7 +469,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-17",
@@ -530,7 +530,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-18",
@@ -591,7 +591,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-19",
@@ -652,7 +652,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-21",
@@ -713,7 +713,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-22",
@@ -775,7 +775,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-24",
@@ -836,7 +836,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-25",
@@ -897,7 +897,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-3",
@@ -944,7 +944,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-4",
@@ -991,7 +991,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-5",
@@ -1038,7 +1038,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-6",
@@ -1085,7 +1085,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-7",
@@ -1132,7 +1132,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-8",
@@ -1179,7 +1179,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-9",
@@ -1227,7 +1227,7 @@
         }
       ],
       "displayName": "Android Support Repository",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-android-m2repository",
       "path": "extras/android/m2repository",
@@ -1289,7 +1289,7 @@
         }
       ],
       "displayName": "Google AdMob Ads SDK",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-admob_ads_sdk",
       "path": "extras/google/admob_ads_sdk",
@@ -1318,7 +1318,7 @@
         }
       ],
       "displayName": "Google Analytics App Tracking SDK",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-analytics_sdk_v2",
       "path": "extras/google/analytics_sdk_v2",
@@ -1368,7 +1368,7 @@
         }
       ],
       "displayName": "Android Auto Desktop Head Unit Emulator",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-auto",
       "path": "extras/google/auto",
@@ -1394,7 +1394,7 @@
         }
       ],
       "displayName": "Google Cloud Messaging for Android Library",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-gcm",
       "path": "extras/google/gcm",
@@ -1423,7 +1423,7 @@
         }
       ],
       "displayName": "Google Play services",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services",
       "path": "extras/google/google_play_services",
@@ -1452,7 +1452,7 @@
         }
       ],
       "displayName": "Google Play services for Froyo",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services_froyo",
       "path": "extras/google/google_play_services_froyo",
@@ -1481,7 +1481,7 @@
         }
       ],
       "displayName": "Google Play Instant Development SDK (Deprecated)",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-instantapps",
       "path": "extras/google/instantapps",
@@ -1512,7 +1512,7 @@
         }
       ],
       "displayName": "Google Repository",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-m2repository",
       "path": "extras/google/m2repository",
@@ -1541,7 +1541,7 @@
         }
       ],
       "displayName": "Google Play APK Expansion library",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-market_apk_expansion",
       "path": "extras/google/market_apk_expansion",
@@ -1570,7 +1570,7 @@
         }
       ],
       "displayName": "Google Play Licensing Library",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-market_licensing",
       "path": "extras/google/market_licensing",
@@ -1599,7 +1599,7 @@
         }
       ],
       "displayName": "Android Auto API Simulators",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-simulators",
       "path": "extras/google/simulators",
@@ -1628,7 +1628,7 @@
         }
       ],
       "displayName": "Google USB Driver",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-usb_driver",
       "path": "extras/google/usb_driver",
@@ -1657,7 +1657,7 @@
         }
       ],
       "displayName": "Google Web Driver",
-      "last-available-day": 20782,
+      "last-available-day": 20792,
       "license": "android-sdk-license",
       "name": "extras-google-webdriver",
       "path": "extras/google/webdriver",
@@ -1690,7 +1690,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-10-default-armeabi-v7a",
           "path": "system-images/android-10/default/armeabi-v7a",
@@ -1722,7 +1722,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-10-default-x86",
           "path": "system-images/android-10/default/x86",
@@ -1756,7 +1756,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-armeabi-v7a",
           "path": "system-images/android-10/google_apis/armeabi-v7a",
@@ -1792,7 +1792,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-x86",
           "path": "system-images/android-10/google_apis/x86",
@@ -1832,7 +1832,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-14-default-armeabi-v7a",
           "path": "system-images/android-14/default/armeabi-v7a",
@@ -1868,7 +1868,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-15-default-armeabi-v7a",
           "path": "system-images/android-15/default/armeabi-v7a",
@@ -1900,7 +1900,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-15-default-x86",
           "path": "system-images/android-15/default/x86",
@@ -1934,7 +1934,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-armeabi-v7a",
           "path": "system-images/android-15/google_apis/armeabi-v7a",
@@ -1970,7 +1970,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-x86",
           "path": "system-images/android-15/google_apis/x86",
@@ -2010,7 +2010,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-16-default-armeabi-v7a",
           "path": "system-images/android-16/default/armeabi-v7a",
@@ -2042,7 +2042,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "mips-android-sysimage-license",
           "name": "system-image-16-default-mips",
           "path": "system-images/android-16/default/mips",
@@ -2074,7 +2074,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-16-default-x86",
           "path": "system-images/android-16/default/x86",
@@ -2108,7 +2108,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-armeabi-v7a",
           "path": "system-images/android-16/google_apis/armeabi-v7a",
@@ -2144,7 +2144,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-x86",
           "path": "system-images/android-16/google_apis/x86",
@@ -2184,7 +2184,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-17-default-armeabi-v7a",
           "path": "system-images/android-17/default/armeabi-v7a",
@@ -2216,7 +2216,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "mips-android-sysimage-license",
           "name": "system-image-17-default-mips",
           "path": "system-images/android-17/default/mips",
@@ -2248,7 +2248,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-17-default-x86",
           "path": "system-images/android-17/default/x86",
@@ -2286,7 +2286,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-armeabi-v7a",
           "path": "system-images/android-17/google_apis/armeabi-v7a",
@@ -2322,7 +2322,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-x86",
           "path": "system-images/android-17/google_apis/x86",
@@ -2362,7 +2362,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-18-default-armeabi-v7a",
           "path": "system-images/android-18/default/armeabi-v7a",
@@ -2394,7 +2394,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-18-default-x86",
           "path": "system-images/android-18/default/x86",
@@ -2428,7 +2428,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-armeabi-v7a",
           "path": "system-images/android-18/google_apis/armeabi-v7a",
@@ -2464,7 +2464,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-x86",
           "path": "system-images/android-18/google_apis/x86",
@@ -2504,7 +2504,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-19-default-armeabi-v7a",
           "path": "system-images/android-19/default/armeabi-v7a",
@@ -2536,7 +2536,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-19-default-x86",
           "path": "system-images/android-19/default/x86",
@@ -2570,7 +2570,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-armeabi-v7a",
           "path": "system-images/android-19/google_apis/armeabi-v7a",
@@ -2606,7 +2606,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-x86",
           "path": "system-images/android-19/google_apis/x86",
@@ -2646,7 +2646,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-armeabi-v7a",
           "path": "system-images/android-21/android-tv/armeabi-v7a",
@@ -2678,7 +2678,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-x86",
           "path": "system-images/android-21/android-tv/x86",
@@ -2712,7 +2712,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-21-default-arm64-v8a",
           "path": "system-images/android-21/default/arm64-v8a",
@@ -2744,7 +2744,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-21-default-armeabi-v7a",
           "path": "system-images/android-21/default/armeabi-v7a",
@@ -2776,7 +2776,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86",
           "path": "system-images/android-21/default/x86",
@@ -2808,7 +2808,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86_64",
           "path": "system-images/android-21/default/x86_64",
@@ -2842,7 +2842,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-arm64-v8a",
           "path": "system-images/android-21/google_apis/arm64-v8a",
@@ -2878,7 +2878,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-armeabi-v7a",
           "path": "system-images/android-21/google_apis/armeabi-v7a",
@@ -2914,7 +2914,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86",
           "path": "system-images/android-21/google_apis/x86",
@@ -2950,7 +2950,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86_64",
           "path": "system-images/android-21/google_apis/x86_64",
@@ -2990,7 +2990,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-22-android-tv-x86",
           "path": "system-images/android-22/android-tv/x86",
@@ -3024,7 +3024,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-22-default-arm64-v8a",
           "path": "system-images/android-22/default/arm64-v8a",
@@ -3056,7 +3056,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-22-default-armeabi-v7a",
           "path": "system-images/android-22/default/armeabi-v7a",
@@ -3088,7 +3088,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86",
           "path": "system-images/android-22/default/x86",
@@ -3120,7 +3120,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86_64",
           "path": "system-images/android-22/default/x86_64",
@@ -3154,7 +3154,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-arm64-v8a",
           "path": "system-images/android-22/google_apis/arm64-v8a",
@@ -3190,7 +3190,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-armeabi-v7a",
           "path": "system-images/android-22/google_apis/armeabi-v7a",
@@ -3226,7 +3226,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86",
           "path": "system-images/android-22/google_apis/x86",
@@ -3262,7 +3262,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86_64",
           "path": "system-images/android-22/google_apis/x86_64",
@@ -3302,7 +3302,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-armeabi-v7a",
           "path": "system-images/android-23/android-tv/armeabi-v7a",
@@ -3334,7 +3334,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-x86",
           "path": "system-images/android-23/android-tv/x86",
@@ -3368,7 +3368,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-23-default-arm64-v8a",
           "path": "system-images/android-23/default/arm64-v8a",
@@ -3400,7 +3400,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-23-default-armeabi-v7a",
           "path": "system-images/android-23/default/armeabi-v7a",
@@ -3432,7 +3432,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86",
           "path": "system-images/android-23/default/x86",
@@ -3464,7 +3464,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86_64",
           "path": "system-images/android-23/default/x86_64",
@@ -3498,7 +3498,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-arm64-v8a",
           "path": "system-images/android-23/google_apis/arm64-v8a",
@@ -3534,7 +3534,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-armeabi-v7a",
           "path": "system-images/android-23/google_apis/armeabi-v7a",
@@ -3570,7 +3570,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86",
           "path": "system-images/android-23/google_apis/x86",
@@ -3606,7 +3606,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86_64",
           "path": "system-images/android-23/google_apis/x86_64",
@@ -3646,7 +3646,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-24-android-tv-x86",
           "path": "system-images/android-24/android-tv/x86",
@@ -3680,7 +3680,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-24-default-arm64-v8a",
           "path": "system-images/android-24/default/arm64-v8a",
@@ -3712,7 +3712,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-24-default-armeabi-v7a",
           "path": "system-images/android-24/default/armeabi-v7a",
@@ -3744,7 +3744,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86",
           "path": "system-images/android-24/default/x86",
@@ -3776,7 +3776,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86_64",
           "path": "system-images/android-24/default/x86_64",
@@ -3810,7 +3810,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-arm64-v8a",
           "path": "system-images/android-24/google_apis/arm64-v8a",
@@ -3846,7 +3846,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86",
           "path": "system-images/android-24/google_apis/x86",
@@ -3882,7 +3882,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86_64",
           "path": "system-images/android-24/google_apis/x86_64",
@@ -3920,7 +3920,7 @@
             }
           ],
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis_playstore-x86",
           "path": "system-images/android-24/google_apis_playstore/x86",
@@ -3960,7 +3960,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-25-android-tv-x86",
           "path": "system-images/android-25/android-tv/x86",
@@ -3994,7 +3994,7 @@
             }
           ],
           "displayName": "Android Wear ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-armeabi-v7a",
           "path": "system-images/android-25/android-wear/armeabi-v7a",
@@ -4026,7 +4026,7 @@
             }
           ],
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-x86",
           "path": "system-images/android-25/android-wear/x86",
@@ -4060,7 +4060,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-25-default-arm64-v8a",
           "path": "system-images/android-25/default/arm64-v8a",
@@ -4092,7 +4092,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86",
           "path": "system-images/android-25/default/x86",
@@ -4124,7 +4124,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86_64",
           "path": "system-images/android-25/default/x86_64",
@@ -4158,7 +4158,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-arm64-v8a",
           "path": "system-images/android-25/google_apis/arm64-v8a",
@@ -4194,7 +4194,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-armeabi-v7a",
           "path": "system-images/android-25/google_apis/armeabi-v7a",
@@ -4230,7 +4230,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86",
           "path": "system-images/android-25/google_apis/x86",
@@ -4266,7 +4266,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86_64",
           "path": "system-images/android-25/google_apis/x86_64",
@@ -4304,7 +4304,7 @@
             }
           ],
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis_playstore-x86",
           "path": "system-images/android-25/google_apis_playstore/x86",
@@ -4356,7 +4356,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-android-tv-x86",
           "path": "system-images/android-26/android-tv/x86",
@@ -4390,7 +4390,7 @@
             }
           ],
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-26-android-wear-x86",
           "path": "system-images/android-26/android-wear/x86",
@@ -4436,7 +4436,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-26-default-arm64-v8a",
           "path": "system-images/android-26/default/arm64-v8a",
@@ -4468,7 +4468,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86",
           "path": "system-images/android-26/default/x86",
@@ -4500,7 +4500,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86_64",
           "path": "system-images/android-26/default/x86_64",
@@ -4546,7 +4546,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-arm64-v8a",
           "path": "system-images/android-26/google_apis/arm64-v8a",
@@ -4594,7 +4594,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86",
           "path": "system-images/android-26/google_apis/x86",
@@ -4642,7 +4642,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86_64",
           "path": "system-images/android-26/google_apis/x86_64",
@@ -4692,7 +4692,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-google_apis_playstore-x86",
           "path": "system-images/android-26/google_apis_playstore/x86",
@@ -4732,7 +4732,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-27-android-tv-x86",
           "path": "system-images/android-27/android-tv/x86",
@@ -4778,7 +4778,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-27-default-arm64-v8a",
           "path": "system-images/android-27/default/arm64-v8a",
@@ -4810,7 +4810,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86",
           "path": "system-images/android-27/default/x86",
@@ -4842,7 +4842,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86_64",
           "path": "system-images/android-27/default/x86_64",
@@ -4888,7 +4888,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-arm64-v8a",
           "path": "system-images/android-27/google_apis/arm64-v8a",
@@ -4936,7 +4936,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-x86",
           "path": "system-images/android-27/google_apis/x86",
@@ -4986,7 +4986,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis_playstore-x86",
           "path": "system-images/android-27/google_apis_playstore/x86",
@@ -5038,7 +5038,7 @@
             }
           },
           "displayName": "Automotive Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-28-android-automotive-playstore-x86",
           "path": "system-images/android-28/android-automotive-playstore/x86",
@@ -5076,7 +5076,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-android-tv-x86",
           "path": "system-images/android-28/android-tv/x86",
@@ -5110,7 +5110,7 @@
             }
           ],
           "displayName": "Wear OS Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-28-android-wear-x86",
           "path": "system-images/android-28/android-wear/x86",
@@ -5156,7 +5156,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-28-default-arm64-v8a",
           "path": "system-images/android-28/default/arm64-v8a",
@@ -5188,7 +5188,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86",
           "path": "system-images/android-28/default/x86",
@@ -5220,7 +5220,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86_64",
           "path": "system-images/android-28/default/x86_64",
@@ -5266,7 +5266,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-arm64-v8a",
           "path": "system-images/android-28/google_apis/arm64-v8a",
@@ -5314,7 +5314,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis-x86",
           "path": "system-images/android-28/google_apis/x86",
@@ -5362,7 +5362,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-x86_64",
           "path": "system-images/android-28/google_apis/x86_64",
@@ -5412,7 +5412,7 @@
             }
           },
           "displayName": "Google ARM64-V8a Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-28/google_apis_playstore/arm64-v8a",
@@ -5460,7 +5460,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86",
           "path": "system-images/android-28/google_apis_playstore/x86",
@@ -5508,7 +5508,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86_64",
           "path": "system-images/android-28/google_apis_playstore/x86_64",
@@ -5560,7 +5560,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-29-android-automotive-playstore-x86",
           "path": "system-images/android-29/android-automotive-playstore/x86",
@@ -5610,7 +5610,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-29-android-tv-x86",
           "path": "system-images/android-29/android-tv/x86",
@@ -5644,7 +5644,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-29-default-arm64-v8a",
           "path": "system-images/android-29/default/arm64-v8a",
@@ -5702,7 +5702,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86",
           "path": "system-images/android-29/default/x86",
@@ -5760,7 +5760,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86_64",
           "path": "system-images/android-29/default/x86_64",
@@ -5806,7 +5806,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis-arm64-v8a",
           "path": "system-images/android-29/google_apis/arm64-v8a",
@@ -5854,7 +5854,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86",
           "path": "system-images/android-29/google_apis/x86",
@@ -5902,7 +5902,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86_64",
           "path": "system-images/android-29/google_apis/x86_64",
@@ -5952,7 +5952,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-29/google_apis_playstore/arm64-v8a",
@@ -6014,7 +6014,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86",
           "path": "system-images/android-29/google_apis_playstore/x86",
@@ -6076,7 +6076,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86_64",
           "path": "system-images/android-29/google_apis_playstore/x86_64",
@@ -6128,7 +6128,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-30-android-automotive-playstore-x86_64",
           "path": "system-images/android-30/android-automotive-playstore/x86_64",
@@ -6178,7 +6178,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-android-tv-x86",
           "path": "system-images/android-30/android-tv/x86",
@@ -6212,7 +6212,7 @@
             }
           ],
           "displayName": "Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-arm64-v8a",
           "path": "system-images/android-30/android-wear/arm64-v8a",
@@ -6244,7 +6244,7 @@
             }
           ],
           "displayName": "Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-x86",
           "path": "system-images/android-30/android-wear/x86",
@@ -6278,7 +6278,7 @@
             }
           ],
           "displayName": "China version of Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-cn-arm64-v8a",
           "path": "system-images/android-30/android-wear-cn/arm64-v8a",
@@ -6310,7 +6310,7 @@
             }
           ],
           "displayName": "China version of Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-cn-x86",
           "path": "system-images/android-30/android-wear-cn/x86",
@@ -6356,7 +6356,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-aosp_atd-arm64-v8a",
           "path": "system-images/android-30/aosp_atd/arm64-v8a",
@@ -6404,7 +6404,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-aosp_atd-x86",
           "path": "system-images/android-30/aosp_atd/x86",
@@ -6452,7 +6452,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-30-aosp_atd-x86_64",
           "path": "system-images/android-30/aosp_atd/x86_64",
@@ -6490,7 +6490,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-30-default-arm64-v8a",
           "path": "system-images/android-30/default/arm64-v8a",
@@ -6534,7 +6534,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-30-default-x86_64",
           "path": "system-images/android-30/default/x86_64",
@@ -6580,7 +6580,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis-arm64-v8a",
           "path": "system-images/android-30/google_apis/arm64-v8a",
@@ -6628,7 +6628,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86",
           "path": "system-images/android-30/google_apis/x86",
@@ -6676,7 +6676,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86_64",
           "path": "system-images/android-30/google_apis/x86_64",
@@ -6733,7 +6733,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-30/google_apis_playstore/arm64-v8a",
@@ -6795,7 +6795,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis_playstore-x86",
           "path": "system-images/android-30/google_apis_playstore/x86",
@@ -6857,7 +6857,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-x86_64",
           "path": "system-images/android-30/google_apis_playstore/x86_64",
@@ -6907,7 +6907,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_atd-arm64-v8a",
           "path": "system-images/android-30/google_atd/arm64-v8a",
@@ -6955,7 +6955,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-google_atd-x86",
           "path": "system-images/android-30/google_atd/x86",
@@ -7003,7 +7003,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-30-google_atd-x86_64",
           "path": "system-images/android-30/google_atd/x86_64",
@@ -7055,7 +7055,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-arm64-v8a",
           "path": "system-images/android-31/android-tv/arm64-v8a",
@@ -7099,7 +7099,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-x86",
           "path": "system-images/android-31/android-tv/x86",
@@ -7145,7 +7145,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-aosp_atd-arm64-v8a",
           "path": "system-images/android-31/aosp_atd/arm64-v8a",
@@ -7193,7 +7193,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-31-aosp_atd-x86_64",
           "path": "system-images/android-31/aosp_atd/x86_64",
@@ -7243,7 +7243,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-31-default-arm64-v8a",
           "path": "system-images/android-31/default/arm64-v8a",
@@ -7287,7 +7287,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-31-default-x86_64",
           "path": "system-images/android-31/default/x86_64",
@@ -7333,7 +7333,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis-arm64-v8a",
           "path": "system-images/android-31/google_apis/arm64-v8a",
@@ -7381,7 +7381,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-31-google_apis-x86_64",
           "path": "system-images/android-31/google_apis/x86_64",
@@ -7438,7 +7438,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-31/google_apis_playstore/arm64-v8a",
@@ -7486,7 +7486,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-x86_64",
           "path": "system-images/android-31/google_apis_playstore/x86_64",
@@ -7536,7 +7536,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_atd-arm64-v8a",
           "path": "system-images/android-31/google_atd/arm64-v8a",
@@ -7584,7 +7584,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-31-google_atd-x86_64",
           "path": "system-images/android-31/google_atd/x86_64",
@@ -7636,7 +7636,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-32/android-automotive-playstore/arm64-v8a",
@@ -7689,7 +7689,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-x86_64",
           "path": "system-images/android-32/android-automotive-playstore/x86_64",
@@ -7744,7 +7744,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-aosp_atd-arm64-v8a",
           "path": "system-images/android-32/aosp_atd/arm64-v8a",
@@ -7792,7 +7792,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-32-aosp_atd-x86_64",
           "path": "system-images/android-32/aosp_atd/x86_64",
@@ -7842,7 +7842,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-32-default-arm64-v8a",
           "path": "system-images/android-32/default/arm64-v8a",
@@ -7886,7 +7886,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-32-default-x86_64",
           "path": "system-images/android-32/default/x86_64",
@@ -7932,7 +7932,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis-arm64-v8a",
           "path": "system-images/android-32/google_apis/arm64-v8a",
@@ -7980,7 +7980,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis-x86_64",
           "path": "system-images/android-32/google_apis/x86_64",
@@ -8037,7 +8037,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-32/google_apis_playstore/arm64-v8a",
@@ -8099,7 +8099,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis_playstore-x86_64",
           "path": "system-images/android-32/google_apis_playstore/x86_64",
@@ -8149,7 +8149,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_atd-arm64-v8a",
           "path": "system-images/android-32/google_atd/arm64-v8a",
@@ -8197,7 +8197,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_atd-x86_64",
           "path": "system-images/android-32/google_atd/x86_64",
@@ -8249,7 +8249,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-arm64-v8a",
           "path": "system-images/android-33/android-automotive/arm64-v8a",
@@ -8302,7 +8302,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-x86_64",
           "path": "system-images/android-33/android-automotive/x86_64",
@@ -8357,7 +8357,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-arm64-v8a",
           "path": "system-images/android-33/android-tv/arm64-v8a",
@@ -8401,7 +8401,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-x86",
           "path": "system-images/android-33/android-tv/x86",
@@ -8435,7 +8435,7 @@
             }
           ],
           "displayName": "Wear OS 4 ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-arm64-v8a",
           "path": "system-images/android-33/android-wear/arm64-v8a",
@@ -8467,7 +8467,7 @@
             }
           ],
           "displayName": "Wear OS 4 Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-x86_64",
           "path": "system-images/android-33/android-wear/x86_64",
@@ -8513,7 +8513,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-aosp_atd-arm64-v8a",
           "path": "system-images/android-33/aosp_atd/arm64-v8a",
@@ -8561,7 +8561,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-33-aosp_atd-x86_64",
           "path": "system-images/android-33/aosp_atd/x86_64",
@@ -8611,7 +8611,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-33-default-arm64-v8a",
           "path": "system-images/android-33/default/arm64-v8a",
@@ -8655,7 +8655,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-33-default-x86_64",
           "path": "system-images/android-33/default/x86_64",
@@ -8701,7 +8701,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis-arm64-v8a",
           "path": "system-images/android-33/google_apis/arm64-v8a",
@@ -8749,7 +8749,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis-x86_64",
           "path": "system-images/android-33/google_apis/x86_64",
@@ -8799,7 +8799,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33/google_apis_playstore/arm64-v8a",
@@ -8847,7 +8847,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis_playstore-x86_64",
           "path": "system-images/android-33/google_apis_playstore/x86_64",
@@ -8897,7 +8897,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_atd-arm64-v8a",
           "path": "system-images/android-33/google_atd/arm64-v8a",
@@ -8945,7 +8945,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-33-google_atd-x86_64",
           "path": "system-images/android-33/google_atd/x86_64",
@@ -9011,7 +9011,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33-ext4/google_apis_playstore/arm64-v8a",
@@ -9060,7 +9060,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-33x-google_apis_playstore-x86_64",
           "path": "system-images/android-33-ext4/google_apis_playstore/x86_64",
@@ -9113,7 +9113,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-arm64-v8a",
           "path": "system-images/android-34/android-tv/arm64-v8a",
@@ -9158,7 +9158,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-x86",
           "path": "system-images/android-34/android-tv/x86",
@@ -9193,7 +9193,7 @@
             }
           ],
           "displayName": "Wear OS 5 ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-arm64-v8a",
           "path": "system-images/android-34/android-wear/arm64-v8a",
@@ -9225,7 +9225,7 @@
             }
           ],
           "displayName": "Wear OS 5 Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-x86_64",
           "path": "system-images/android-34/android-wear/x86_64",
@@ -9271,7 +9271,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-aosp_atd-arm64-v8a",
           "path": "system-images/android-34/aosp_atd/arm64-v8a",
@@ -9319,7 +9319,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34-aosp_atd-x86_64",
           "path": "system-images/android-34/aosp_atd/x86_64",
@@ -9369,7 +9369,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34-default-arm64-v8a",
           "path": "system-images/android-34/default/arm64-v8a",
@@ -9413,7 +9413,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34-default-x86_64",
           "path": "system-images/android-34/default/x86_64",
@@ -9459,7 +9459,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis-arm64-v8a",
           "path": "system-images/android-34/google_apis/arm64-v8a",
@@ -9508,7 +9508,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis-x86_64",
           "path": "system-images/android-34/google_apis/x86_64",
@@ -9559,7 +9559,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34/google_apis_playstore/arm64-v8a",
@@ -9608,7 +9608,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis_playstore-x86_64",
           "path": "system-images/android-34/google_apis_playstore/x86_64",
@@ -9659,7 +9659,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_atd-arm64-v8a",
           "path": "system-images/android-34/google_atd/arm64-v8a",
@@ -9704,7 +9704,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34-google_atd-x86_64",
           "path": "system-images/android-34/google_atd/x86_64",
@@ -9735,9 +9735,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "898559aa3c3ec2f276866e998ba074dc32c10405",
-              "size": 1337707768,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-34-ext9_r05.zip"
+              "sha1": "04e35f8719b4c50f8827fb5fb8d530f112c74796",
+              "size": 1337706545,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-34-ext9_r06.zip"
             }
           ],
           "dependencies": {
@@ -9753,13 +9753,13 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive/arm64-v8a",
           "revision": "34x-android-automotive-arm64-v8a",
           "revision-details": {
-            "major:0": "5"
+            "major:0": "6"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -9788,9 +9788,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "a24cc4b1fb8aa31d50663b2b681ae7493a31106c",
-              "size": 1367927843,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-34-ext9_r05.zip"
+              "sha1": "5d31ff6ef6d522ba3428f0acc41eea6655a4d741",
+              "size": 1367926734,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-34-ext9_r06.zip"
             }
           ],
           "dependencies": {
@@ -9806,13 +9806,13 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-x86_64",
           "path": "system-images/android-34-ext9/android-automotive/x86_64",
           "revision": "34x-android-automotive-x86_64",
           "revision-details": {
-            "major:0": "5"
+            "major:0": "6"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -9843,9 +9843,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "ce75a3152c34862f8092e31be13024693564cfa5",
-              "size": 1409602624,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-34-ext9_playstore_r04.zip"
+              "sha1": "8cc872c770720ce9123d0e28582b95bd2592364e",
+              "size": 1409599754,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-34-ext9_playstore_r05.zip"
             }
           ],
           "dependencies": {
@@ -9861,13 +9861,13 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive-playstore/arm64-v8a",
           "revision": "34x-android-automotive-playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -9896,9 +9896,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "1a52bb3dc6a1b0e7ac19b1f512047df9d0b93c1b",
-              "size": 1451722407,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-34-ext9_playstore_r04.zip"
+              "sha1": "06ed06ff88581d80f4fe6b458fdcfacd2d112e6a",
+              "size": 1451719692,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-34-ext9_playstore_r05.zip"
             }
           ],
           "dependencies": {
@@ -9914,13 +9914,13 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-playstore-x86_64",
           "path": "system-images/android-34-ext9/android-automotive-playstore/x86_64",
           "revision": "34x-android-automotive-playstore-x86_64",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -9983,7 +9983,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34-ext12/google_apis_playstore/arm64-v8a",
@@ -10032,7 +10032,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-34x-google_apis_playstore-x86_64",
           "path": "system-images/android-34-ext12/google_apis_playstore/x86_64",
@@ -10073,7 +10073,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-arm64-v8a",
           "path": "system-images/android-35/android-wear/arm64-v8a",
@@ -10105,7 +10105,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-x86_64",
           "path": "system-images/android-35/android-wear/x86_64",
@@ -10151,7 +10151,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-aosp_atd-arm64-v8a",
           "path": "system-images/android-35/aosp_atd/arm64-v8a",
@@ -10199,7 +10199,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35-aosp_atd-x86_64",
           "path": "system-images/android-35/aosp_atd/x86_64",
@@ -10249,7 +10249,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35-default-arm64-v8a",
           "path": "system-images/android-35/default/arm64-v8a",
@@ -10294,7 +10294,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35-default-x86_64",
           "path": "system-images/android-35/default/x86_64",
@@ -10341,7 +10341,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis-arm64-v8a",
           "path": "system-images/android-35/google_apis/arm64-v8a",
@@ -10390,7 +10390,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis-x86_64",
           "path": "system-images/android-35/google_apis/x86_64",
@@ -10441,7 +10441,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore/arm64-v8a",
@@ -10490,7 +10490,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore-x86_64",
           "path": "system-images/android-35/google_apis_playstore/x86_64",
@@ -10541,7 +10541,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore_ps16k/arm64-v8a",
@@ -10594,7 +10594,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-35/google_apis_playstore_ps16k/x86_64",
@@ -10649,7 +10649,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-35/google_apis_ps16k/arm64-v8a",
@@ -10702,7 +10702,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_ps16k-x86_64",
           "path": "system-images/android-35/google_apis_ps16k/x86_64",
@@ -10757,7 +10757,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_atd-arm64-v8a",
           "path": "system-images/android-35/google_atd/arm64-v8a",
@@ -10806,7 +10806,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35-google_atd-x86_64",
           "path": "system-images/android-35/google_atd/x86_64",
@@ -10841,9 +10841,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "c09e314f49e53b23721147480db60de7dd903399",
-              "size": 1363609651,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-35-ext15_r04.zip"
+              "sha1": "101e01db9342c946a9331de8f226a5d3866618ca",
+              "size": 1363608852,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-35-ext15_r05.zip"
             }
           ],
           "dependencies": {
@@ -10859,13 +10859,13 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-arm64-v8a",
           "path": "system-images/android-35-ext15/android-automotive/arm64-v8a",
           "revision": "35x-android-automotive-arm64-v8a",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -10894,9 +10894,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "0ddb2dd3cf225407000c32e5d73a3f3529c6e94c",
-              "size": 1402295681,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-35-ext15_r04.zip"
+              "sha1": "cb469de4ec5c2d531b6ee7a3cabd3acb6ef12505",
+              "size": 1402295686,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-35-ext15_r05.zip"
             }
           ],
           "dependencies": {
@@ -10912,13 +10912,13 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-x86_64",
           "path": "system-images/android-35-ext15/android-automotive/x86_64",
           "revision": "35x-android-automotive-x86_64",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -10949,9 +10949,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "08d5c7d0f73d9f9622dbb5f5f54c3213d2c8c73d",
-              "size": 1438069622,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-35-ext15_playstore_r04.zip"
+              "sha1": "ad02e69e5f8c0e2f9522b75316f52110c3f64f72",
+              "size": 1438068332,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-35-ext15_playstore_r05.zip"
             }
           ],
           "dependencies": {
@@ -10967,13 +10967,13 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-35-ext15/android-automotive-playstore/arm64-v8a",
           "revision": "35x-android-automotive-playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -11002,9 +11002,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "1b6fb39b3b4e891af03fca425e5e6bd625c3cc2e",
-              "size": 1489450896,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-35-ext15_playstore_r04.zip"
+              "sha1": "04d759d02ef847c7c1e400d0b39d8f622f56c71b",
+              "size": 1489457354,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-35-ext15_playstore_r05.zip"
             }
           ],
           "dependencies": {
@@ -11020,13 +11020,13 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-playstore-x86_64",
           "path": "system-images/android-35-ext15/android-automotive-playstore/x86_64",
           "revision": "35x-android-automotive-playstore-x86_64",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -11063,7 +11063,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-arm64-v8a",
           "path": "system-images/android-35-ext15/android-wear/arm64-v8a",
@@ -11096,7 +11096,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-x86_64",
           "path": "system-images/android-35-ext15/android-wear/x86_64",
@@ -11143,7 +11143,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis/arm64-v8a",
@@ -11192,7 +11192,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis-x86_64",
           "path": "system-images/android-35-ext15/google_apis/x86_64",
@@ -11243,7 +11243,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis_playstore/arm64-v8a",
@@ -11292,7 +11292,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis_playstore-x86_64",
           "path": "system-images/android-35-ext15/google_apis_playstore/x86_64",
@@ -11345,7 +11345,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-arm64-v8a",
           "path": "system-images/android-36/android-tv/arm64-v8a",
@@ -11390,7 +11390,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-x86",
           "path": "system-images/android-36/android-tv/x86",
@@ -11435,7 +11435,7 @@
             }
           },
           "displayName": "Android TV Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-x86_64",
           "path": "system-images/android-36/android-tv/x86_64",
@@ -11470,7 +11470,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-signed-arm64-v8a",
           "path": "system-images/android-36/android-wear-signed/arm64-v8a",
@@ -11503,7 +11503,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-signed-x86_64",
           "path": "system-images/android-36/android-wear-signed/x86_64",
@@ -11550,7 +11550,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-aosp_atd-arm64-v8a",
           "path": "system-images/android-36/aosp_atd/arm64-v8a",
@@ -11599,7 +11599,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-aosp_atd-x86_64",
           "path": "system-images/android-36/aosp_atd/x86_64",
@@ -11650,7 +11650,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-default-arm64-v8a",
           "path": "system-images/android-36/default/arm64-v8a",
@@ -11695,7 +11695,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-default-x86_64",
           "path": "system-images/android-36/default/x86_64",
@@ -11742,7 +11742,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis-arm64-v8a",
           "path": "system-images/android-36/google_apis/arm64-v8a",
@@ -11791,7 +11791,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis-x86_64",
           "path": "system-images/android-36/google_apis/x86_64",
@@ -11842,7 +11842,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore/arm64-v8a",
@@ -11891,7 +11891,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_playstore-x86_64",
           "path": "system-images/android-36/google_apis_playstore/x86_64",
@@ -11942,7 +11942,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore_ps16k/arm64-v8a",
@@ -11995,7 +11995,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-36/google_apis_playstore_ps16k/x86_64",
@@ -12050,7 +12050,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-36/google_apis_ps16k/arm64-v8a",
@@ -12103,7 +12103,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_ps16k-x86_64",
           "path": "system-images/android-36/google_apis_ps16k/x86_64",
@@ -12158,7 +12158,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_atd-arm64-v8a",
           "path": "system-images/android-36/google_atd/arm64-v8a",
@@ -12207,7 +12207,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36-google_atd-x86_64",
           "path": "system-images/android-36/google_atd/x86_64",
@@ -12242,9 +12242,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "ac278b4d775ae66d7a5968ccc83f9561d3d4f8d9",
-              "size": 1488333461,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-36.1_r01.zip"
+              "sha1": "532d20bcdd1196b1938d395a78eda8fe44da5d88",
+              "size": 1488356452,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-36.1_r02.zip"
             }
           ],
           "dependencies": {
@@ -12260,13 +12260,13 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-36.1-android-automotive-arm64-v8a",
           "path": "system-images/android-36.1/android-automotive/arm64-v8a",
           "revision": "36.1-android-automotive-arm64-v8a",
           "revision-details": {
-            "major:0": "1"
+            "major:0": "2"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -12295,9 +12295,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "29338babe8f39b3ccbfbf01b954b003a28b1255b",
-              "size": 1536952393,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-36.1_r01.zip"
+              "sha1": "a326708cbc1def327b1bd69c3fc6da6d4f855d4b",
+              "size": 1536986492,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-36.1_r02.zip"
             }
           ],
           "dependencies": {
@@ -12313,13 +12313,13 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-36.1-android-automotive-x86_64",
           "path": "system-images/android-36.1/android-automotive/x86_64",
           "revision": "36.1-android-automotive-x86_64",
           "revision-details": {
-            "major:0": "1"
+            "major:0": "2"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -12350,9 +12350,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "878e41029adf8ea6c137a87d4dbadb1a19eb9148",
-              "size": 1478834095,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-36.1_playstore_r01.zip"
+              "sha1": "a571dd6eaf76f1cbc8478218a270c6a2d4648417",
+              "size": 1478862133,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-36.1_playstore_r02.zip"
             }
           ],
           "dependencies": {
@@ -12368,13 +12368,13 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-36.1-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-36.1/android-automotive-playstore/arm64-v8a",
           "revision": "36.1-android-automotive-playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "1"
+            "major:0": "2"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -12403,9 +12403,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "5bfd9673ba42a2aa11cc7a2ffd142bc80a955987",
-              "size": 1539797758,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-36.1_playstore_r01.zip"
+              "sha1": "63124c81bf84428f7ac328919503179e519840ad",
+              "size": 1539848300,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-36.1_playstore_r02.zip"
             }
           ],
           "dependencies": {
@@ -12421,13 +12421,13 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-36.1-android-automotive-playstore-x86_64",
           "path": "system-images/android-36.1/android-automotive-playstore/x86_64",
           "revision": "36.1-android-automotive-playstore-x86_64",
           "revision-details": {
-            "major:0": "1"
+            "major:0": "2"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -12464,7 +12464,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-signed-arm64-v8a",
           "path": "system-images/android-36.1/android-wear-signed/arm64-v8a",
@@ -12497,7 +12497,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-signed-x86_64",
           "path": "system-images/android-36.1/android-wear-signed/x86_64",
@@ -12544,7 +12544,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis-arm64-v8a",
           "path": "system-images/android-36.1/google_apis/arm64-v8a",
@@ -12593,7 +12593,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis-x86_64",
           "path": "system-images/android-36.1/google_apis/x86_64",
@@ -12644,7 +12644,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_playstore/arm64-v8a",
@@ -12693,7 +12693,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_playstore-x86_64",
           "path": "system-images/android-36.1/google_apis_playstore/x86_64",
@@ -12744,7 +12744,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/arm64-v8a",
@@ -12797,7 +12797,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/x86_64",
@@ -12852,7 +12852,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_ps16k/arm64-v8a",
@@ -12905,7 +12905,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_ps16k-x86_64",
           "path": "system-images/android-36.1/google_apis_ps16k/x86_64",
@@ -12962,7 +12962,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis/arm64-v8a",
@@ -13011,7 +13011,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis-x86_64",
           "path": "system-images/android-36-ext19/google_apis/x86_64",
@@ -13062,7 +13062,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis_playstore/arm64-v8a",
@@ -13111,7 +13111,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis_playstore-x86_64",
           "path": "system-images/android-36-ext19/google_apis_playstore/x86_64",
@@ -13152,7 +13152,7 @@
             }
           ],
           "displayName": "Wear OS 7.0 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.0-android-wear-signed-arm64-v8a",
           "path": "system-images/android-37.0/android-wear-signed/arm64-v8a",
@@ -13185,7 +13185,7 @@
             }
           ],
           "displayName": "Wear OS 7.0 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.0-android-wear-signed-x86_64",
           "path": "system-images/android-37.0/android-wear-signed/x86_64",
@@ -13232,7 +13232,7 @@
             }
           },
           "displayName": "AOSP ATD ARM 64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-aosp_atd-arm64-v8a",
           "path": "system-images/android-37.0/aosp_atd/arm64-v8a",
@@ -13281,7 +13281,7 @@
             }
           },
           "displayName": "AOSP ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.0-aosp_atd-x86_64",
           "path": "system-images/android-37.0/aosp_atd/x86_64",
@@ -13332,7 +13332,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.0-default-arm64-v8a",
           "path": "system-images/android-37.0/default/arm64-v8a",
@@ -13377,7 +13377,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.0-default-x86_64",
           "path": "system-images/android-37.0/default/x86_64",
@@ -13424,7 +13424,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis-arm64-v8a",
           "path": "system-images/android-37.0/google_apis/arm64-v8a",
@@ -13482,7 +13482,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis-x86_64",
           "path": "system-images/android-37.0/google_apis/x86_64",
@@ -13542,7 +13542,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_playstore/arm64-v8a",
@@ -13600,7 +13600,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_playstore-x86_64",
           "path": "system-images/android-37.0/google_apis_playstore/x86_64",
@@ -13660,7 +13660,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/arm64-v8a",
@@ -13722,7 +13722,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/x86_64",
@@ -13786,7 +13786,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_ps16k/arm64-v8a",
@@ -13848,7 +13848,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.0/google_apis_ps16k/x86_64",
@@ -13912,7 +13912,7 @@
             }
           },
           "displayName": "Google APIs ATD ARM 64 System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_atd-arm64-v8a",
           "path": "system-images/android-37.0/google_atd/arm64-v8a",
@@ -13961,7 +13961,7 @@
             }
           },
           "displayName": "Google APIs ATD Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_atd-x86_64",
           "path": "system-images/android-37.0/google_atd/x86_64",
@@ -14014,7 +14014,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.1-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.1/google_apis_playstore_ps16k/arm64-v8a",
@@ -14067,7 +14067,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.1-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.1/google_apis_playstore_ps16k/x86_64",
@@ -14122,7 +14122,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.1-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.1/google_apis_ps16k/arm64-v8a",
@@ -14175,7 +14175,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.1-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.1/google_apis_ps16k/x86_64",
@@ -14208,6 +14208,74 @@
       }
     },
     "37.2": {
+      "android-wear-signed": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "8e0d938e4c8fc6670b5072a42ecd76e1adbb8763",
+              "size": 1312812553,
+              "url": "https://dl.google.com/android/repository/sys-img/android-wear/arm64-v8a-37.2_signed_r01.zip"
+            }
+          ],
+          "displayName": "Wear OS 7.1 ARM 64 v8a System Image (signed)",
+          "last-available-day": 20792,
+          "license": "android-sdk-license",
+          "name": "system-image-37.2-android-wear-signed-arm64-v8a",
+          "path": "system-images/android-37.2/android-wear-signed/arm64-v8a",
+          "revision": "37.2-android-wear-signed-arm64-v8a",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:4": "arm64-v8a",
+            "api-level:0": "37.2",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "24",
+            "tag:3": {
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
+              "sha1": "2d1ec48da8cf97ce334fe60cf8588597141cc79f",
+              "size": 1345149548,
+              "url": "https://dl.google.com/android/repository/sys-img/android-wear/x86_64-37.2_signed_r01.zip"
+            }
+          ],
+          "displayName": "Wear OS 7.1 Intel x86_64 Atom System Image (signed)",
+          "last-available-day": 20792,
+          "license": "android-sdk-license",
+          "name": "system-image-37.2-android-wear-signed-x86_64",
+          "path": "system-images/android-37.2/android-wear-signed/x86_64",
+          "revision": "37.2-android-wear-signed-x86_64",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:4": "x86_64",
+            "api-level:0": "37.2",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "24",
+            "tag:3": {
+              "display:1": "Wear OS 7.1",
+              "id:0": "android-wear"
+            }
+          }
+        }
+      },
       "google_apis_playstore_ps16k": {
         "arm64-v8a": {
           "archives": [
@@ -14232,7 +14300,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.2-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.2/google_apis_playstore_ps16k/arm64-v8a",
@@ -14285,7 +14353,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.2-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.2/google_apis_playstore_ps16k/x86_64",
@@ -14340,7 +14408,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.2-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.2/google_apis_ps16k/arm64-v8a",
@@ -14393,7 +14461,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-37.2-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.2/google_apis_ps16k/x86_64",
@@ -14450,7 +14518,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-canary-20261104/google_apis_playstore_ps16k/arm64-v8a",
@@ -14508,7 +14576,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-canary-20261104/google_apis_playstore_ps16k/x86_64",
@@ -14568,7 +14636,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-canary-20261104/google_apis_ps16k/arm64-v8a",
@@ -14626,7 +14694,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis_ps16k-x86_64",
           "path": "system-images/android-canary-20261104/google_apis_ps16k/x86_64",
@@ -14688,7 +14756,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.2-beta1/google_apis_playstore_ps16k/arm64-v8a",
@@ -14742,7 +14810,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.2-beta1/google_apis_playstore_ps16k/x86_64",
@@ -14798,7 +14866,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.2-beta1/google_apis_ps16k/arm64-v8a",
@@ -14852,7 +14920,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.2-beta1/google_apis_ps16k/x86_64",
@@ -14898,7 +14966,7 @@
             }
           ],
           "displayName": "Wear OS 7.1 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-DEV-android-wear-signed-arm64-v8a",
           "path": "system-images/android-37.2-beta1/android-wear-signed/arm64-v8a",
@@ -14932,7 +15000,7 @@
             }
           ],
           "displayName": "Wear OS 7.1 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-preview-license",
           "name": "system-image-DEV-android-wear-signed-x86_64",
           "path": "system-images/android-37.2-beta1/android-wear-signed/x86_64",
@@ -14980,23 +15048,23 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-DEV-google_apis_playstore_ps16k-arm64-v8a",
-          "path": "system-images/android-37.2-beta3/google_apis_playstore_ps16k/arm64-v8a",
+          "path": "system-images/android-38.0-beta1/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "DEV-google_apis_playstore_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "1"
           },
           "type-details": {
             "abi:7": "arm64-v8a",
-            "api-level:0": "37.1",
+            "api-level:0": "37.2",
             "base-extension:3": "true",
             "codename:1": "DEV",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "23",
+            "extension-level:2": "25",
             "tag:4": {
               "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
@@ -15034,23 +15102,23 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-DEV-google_apis_playstore_ps16k-x86_64",
-          "path": "system-images/android-37.2-beta3/google_apis_playstore_ps16k/x86_64",
+          "path": "system-images/android-38.0-beta1/google_apis_playstore_ps16k/x86_64",
           "revision": "DEV-google_apis_playstore_ps16k-x86_64",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "1"
           },
           "type-details": {
             "abi:7": "x86_64",
-            "api-level:0": "37.1",
+            "api-level:0": "37.2",
             "base-extension:3": "true",
             "codename:1": "DEV",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "23",
+            "extension-level:2": "25",
             "tag:4": {
               "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
@@ -15090,23 +15158,23 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-DEV-google_apis_ps16k-arm64-v8a",
-          "path": "system-images/android-37.2-beta3/google_apis_ps16k/arm64-v8a",
+          "path": "system-images/android-38.0-beta1/google_apis_ps16k/arm64-v8a",
           "revision": "DEV-google_apis_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "1"
           },
           "type-details": {
             "abi:7": "arm64-v8a",
-            "api-level:0": "37.1",
+            "api-level:0": "37.2",
             "base-extension:3": "true",
             "codename:1": "DEV",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "23",
+            "extension-level:2": "25",
             "tag:4": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
@@ -15144,23 +15212,23 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20782,
+          "last-available-day": 20792,
           "license": "android-sdk-license",
           "name": "system-image-DEV-google_apis_ps16k-x86_64",
-          "path": "system-images/android-37.2-beta3/google_apis_ps16k/x86_64",
+          "path": "system-images/android-38.0-beta1/google_apis_ps16k/x86_64",
           "revision": "DEV-google_apis_ps16k-x86_64",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "1"
           },
           "type-details": {
             "abi:7": "x86_64",
-            "api-level:0": "37.1",
+            "api-level:0": "37.2",
             "base-extension:3": "true",
             "codename:1": "DEV",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "23",
+            "extension-level:2": "25",
             "tag:4": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
@@ -15197,7 +15265,7 @@
     "build": "0.1.3",
     "build-tools": "37.0.0",
     "cmake": "4.1.2",
-    "cmdline-tools": "23.0",
+    "cmdline-tools": "24.0",
     "emulator": "37.3.10",
     "emulators": "0",
     "ndk": "30.0.16248370",
@@ -15207,7 +15275,7 @@
     "skiaparser": "8",
     "sources": "37.2",
     "tools": "26.1.1",
-    "fingerprint": "1e05e30fd47f1544"
+    "fingerprint": "bf7428801d4911f6"
   },
   "licenses": {
     "android-googletv-license": [
@@ -15275,7 +15343,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build",
         "path": "build/lightbuild/0.0.10-alpha01",
@@ -15324,7 +15392,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build",
         "path": "build/lightbuild/0.0.20-alpha01",
@@ -15373,7 +15441,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build",
         "path": "build/lightbuild/0.0.20-alpha02",
@@ -15422,7 +15490,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build",
         "path": "build/lightbuild/0.0.30",
@@ -15476,7 +15544,7 @@
           }
         ],
         "displayName": "Android Project Templates",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build",
         "path": "build/templates",
@@ -15519,7 +15587,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 17",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15561,7 +15629,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 18.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15603,7 +15671,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 18.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15645,7 +15713,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 18.1.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15687,7 +15755,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15729,7 +15797,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15771,7 +15839,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.0.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15813,7 +15881,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.0.3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15855,7 +15923,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/19.1.0",
@@ -15896,7 +15964,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 20",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/20.0.0",
@@ -15937,7 +16005,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15979,7 +16047,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16021,7 +16089,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.0.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16063,7 +16131,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16105,7 +16173,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.1.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16147,7 +16215,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.1.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/21.1.2",
@@ -16188,7 +16256,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 22",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16230,7 +16298,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 22.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/22.0.1",
@@ -16271,7 +16339,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16313,7 +16381,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.1",
@@ -16354,7 +16422,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23.0.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.2",
@@ -16395,7 +16463,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23.0.3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.3",
@@ -16436,7 +16504,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.0",
@@ -16477,7 +16545,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.1",
@@ -16518,7 +16586,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24.0.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.2",
@@ -16559,7 +16627,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24.0.3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.3",
@@ -16600,7 +16668,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.0",
@@ -16641,7 +16709,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.1",
@@ -16682,7 +16750,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25.0.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.2",
@@ -16723,7 +16791,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25.0.3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.3",
@@ -16764,7 +16832,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.0",
@@ -16805,7 +16873,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.1",
@@ -16846,7 +16914,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26.0.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.2",
@@ -16887,7 +16955,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26.0.3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.3",
@@ -16928,7 +16996,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.0",
@@ -16969,7 +17037,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.1",
@@ -17010,7 +17078,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27.0.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.2",
@@ -17051,7 +17119,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27.0.3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.3",
@@ -17092,7 +17160,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.0",
@@ -17133,7 +17201,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28-rc1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17176,7 +17244,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28-rc2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17219,7 +17287,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.1",
@@ -17260,7 +17328,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28.0.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.2",
@@ -17301,7 +17369,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28.0.3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.3",
@@ -17342,7 +17410,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.0",
@@ -17383,7 +17451,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29-rc1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17426,7 +17494,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29-rc2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17469,7 +17537,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29-rc3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17512,7 +17580,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.1",
@@ -17553,7 +17621,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29.0.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.2",
@@ -17594,7 +17662,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29.0.3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.3",
@@ -17635,7 +17703,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.0",
@@ -17676,7 +17744,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.1",
@@ -17717,7 +17785,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30.0.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.2",
@@ -17758,7 +17826,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30.0.3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.3",
@@ -17799,7 +17867,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 31",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/31.0.0",
@@ -17840,7 +17908,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/32.0.0",
@@ -17881,7 +17949,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32.1-rc1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/32.1.0-rc1",
@@ -17923,7 +17991,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.0",
@@ -17964,7 +18032,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.1",
@@ -18005,7 +18073,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.2",
@@ -18046,7 +18114,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.3",
@@ -18087,7 +18155,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0",
@@ -18128,7 +18196,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc1",
@@ -18170,7 +18238,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc2",
@@ -18212,7 +18280,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc3",
@@ -18254,7 +18322,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0",
@@ -18295,7 +18363,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc1",
@@ -18337,7 +18405,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc2",
@@ -18379,7 +18447,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc3",
@@ -18421,7 +18489,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc4",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc4",
@@ -18463,7 +18531,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35.0.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.1",
@@ -18504,7 +18572,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0",
@@ -18545,7 +18613,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc1",
@@ -18587,7 +18655,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc3",
@@ -18629,7 +18697,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc4",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc4",
@@ -18671,7 +18739,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc5",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc5",
@@ -18713,7 +18781,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0",
@@ -18754,7 +18822,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1-rc1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0-rc1",
@@ -18796,7 +18864,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0",
@@ -18837,7 +18905,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc1",
@@ -18879,7 +18947,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc2",
@@ -18895,6 +18963,48 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "38.0.0-rc1": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "4bf823dfab75009ba857253f01a45c7a9362b91d",
+            "size": 69477448,
+            "url": "https://dl.google.com/android/repository/build-tools_r38-rc1_linux.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "f350275e0108c0933a922357f74a6e2728db6753",
+            "size": 62769249,
+            "url": "https://dl.google.com/android/repository/build-tools_r38-rc1_windows.zip"
+          },
+          {
+            "arch": "all",
+            "os": "macosx",
+            "sha1": "de81e64928b5587dcfa7c20bd24095d18fdeaeb4",
+            "size": 84603693,
+            "url": "https://dl.google.com/android/repository/build-tools_r38-rc1_macosx.zip"
+          }
+        ],
+        "displayName": "Android SDK Build-Tools 38-rc1",
+        "last-available-day": 20792,
+        "license": "android-sdk-preview-license",
+        "name": "build-tools",
+        "path": "build-tools/38.0.0-rc1",
+        "revision": "38.0.0-rc1",
+        "revision-details": {
+          "major:0": "38",
+          "micro:2": "0",
+          "minor:1": "0",
+          "preview:3": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "cmake": {
@@ -18930,7 +19040,7 @@
           }
         ],
         "displayName": "CMake 3.10.2.4988404",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.10.2.4988404",
@@ -18971,7 +19081,7 @@
           }
         ],
         "displayName": "CMake 3.18.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.18.1",
@@ -19012,7 +19122,7 @@
           }
         ],
         "displayName": "CMake 3.22.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.22.1",
@@ -19053,7 +19163,7 @@
           }
         ],
         "displayName": "CMake 3.30.3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.3",
@@ -19094,7 +19204,7 @@
           }
         ],
         "displayName": "CMake 3.30.4",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.4",
@@ -19135,7 +19245,7 @@
           }
         ],
         "displayName": "CMake 3.30.5",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.5",
@@ -19176,7 +19286,7 @@
           }
         ],
         "displayName": "CMake 3.31.0",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.0",
@@ -19217,7 +19327,7 @@
           }
         ],
         "displayName": "CMake 3.31.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.1",
@@ -19258,7 +19368,7 @@
           }
         ],
         "displayName": "CMake 3.31.4",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.4",
@@ -19299,7 +19409,7 @@
           }
         ],
         "displayName": "CMake 3.31.5",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.5",
@@ -19340,7 +19450,7 @@
           }
         ],
         "displayName": "CMake 3.31.6",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.6",
@@ -19388,7 +19498,7 @@
           }
         ],
         "displayName": "CMake 3.6.4111459",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.6.4111459",
@@ -19429,7 +19539,7 @@
           }
         ],
         "displayName": "CMake 4.0.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.2",
@@ -19470,7 +19580,7 @@
           }
         ],
         "displayName": "CMake 4.0.3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.3",
@@ -19511,7 +19621,7 @@
           }
         ],
         "displayName": "CMake 4.1.0",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.0",
@@ -19552,7 +19662,7 @@
           }
         ],
         "displayName": "CMake 4.1.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.1",
@@ -19593,7 +19703,7 @@
           }
         ],
         "displayName": "CMake 4.1.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.2",
@@ -19636,7 +19746,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/1.0",
@@ -19676,7 +19786,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/10.0",
@@ -19716,7 +19826,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/11.0",
@@ -19756,7 +19866,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/12.0",
@@ -19796,7 +19906,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0",
@@ -19836,7 +19946,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0-rc01",
@@ -19877,7 +19987,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/14.0-alpha01",
@@ -19918,7 +20028,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0",
@@ -19958,7 +20068,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0-alpha01",
@@ -19999,7 +20109,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/17.0",
@@ -20039,7 +20149,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0",
@@ -20079,7 +20189,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0-alpha01",
@@ -20120,7 +20230,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "obsolete": "true",
@@ -20161,7 +20271,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/2.1",
@@ -20201,7 +20311,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/20.0",
@@ -20241,7 +20351,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/21.0",
@@ -20288,7 +20398,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/22.0",
@@ -20335,7 +20445,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/23.0",
@@ -20350,6 +20460,53 @@
           }
         }
       },
+      "24.0": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "004febf4fc1c08a429c3a8bb9811ce5b48c69652",
+            "size": 172115615,
+            "url": "https://dl.google.com/android/repository/commandlinetools-linux-17093898_latest.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "cb496b3939f2e07eb999cf766d5201641c485d2f",
+            "size": 149016571,
+            "url": "https://dl.google.com/android/repository/commandlinetools-mac_x86_64-17093898_latest.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "5b48dd166df0f8c1fd468a2420f1b763df069a9c",
+            "size": 148818148,
+            "url": "https://dl.google.com/android/repository/commandlinetools-mac_arm64-17093898_latest.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "967ec3b35648fec8bb5720e2745b04073767a1ce",
+            "size": 148405829,
+            "url": "https://dl.google.com/android/repository/commandlinetools-win-17093898_latest.zip"
+          }
+        ],
+        "displayName": "Android SDK Command-line Tools",
+        "last-available-day": 20792,
+        "license": "android-sdk-license",
+        "name": "cmdline-tools",
+        "path": "cmdline-tools/24.0",
+        "revision": "24.0",
+        "revision-details": {
+          "major:0": "24",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "3.0": {
         "archives": [
           {
@@ -20375,7 +20532,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/3.0",
@@ -20415,7 +20572,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/4.0",
@@ -20455,7 +20612,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/5.0",
@@ -20495,7 +20652,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/6.0",
@@ -20535,7 +20692,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/7.0",
@@ -20575,7 +20732,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/8.0",
@@ -20615,7 +20772,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/9.0",
@@ -20856,7 +21013,7 @@
           }
         ],
         "displayName": "Android Emulator",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "emulator",
         "path": "emulator",
@@ -21096,7 +21253,7 @@
           }
         ],
         "displayName": "Android Emulator",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "emulator",
         "path": "emulator",
@@ -21193,7 +21350,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16013376",
@@ -21253,7 +21410,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16969890",
@@ -21306,7 +21463,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16173978",
@@ -21359,7 +21516,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16373346",
@@ -21412,7 +21569,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16551869",
@@ -21465,7 +21622,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16606167",
@@ -21518,7 +21675,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16680254",
@@ -21578,7 +21735,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16783918",
@@ -21638,7 +21795,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16833367",
@@ -21698,7 +21855,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16926674",
@@ -21756,7 +21913,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 16.1.4479499",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/16.1.4479499",
@@ -21811,7 +21968,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 17.2.4988734",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/17.2.4988734",
@@ -21866,7 +22023,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 18.1.5063045",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/18.1.5063045",
@@ -21921,7 +22078,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 19.0.5232133",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "obsolete": "true",
@@ -21977,7 +22134,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 19.2.5345600",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/19.2.5345600",
@@ -22032,7 +22189,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.0.5392854",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -22089,7 +22246,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.0.5471264",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -22146,7 +22303,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.0.5594570",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.0.5594570",
@@ -22201,7 +22358,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.1.5948944",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.1.5948944",
@@ -22242,7 +22399,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.0.6011959",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.0.6011959",
@@ -22284,7 +22441,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.0.6113669",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.0.6113669",
@@ -22325,7 +22482,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6210238",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6210238",
@@ -22374,7 +22531,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6273396",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6273396",
@@ -22423,7 +22580,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6352462",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.1.6352462",
@@ -22471,7 +22628,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6363665",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6363665",
@@ -22520,7 +22677,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.2.6472646",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.2.6472646",
@@ -22568,7 +22725,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.3.6528147",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.3.6528147",
@@ -22616,7 +22773,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.4.7075529",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.4.7075529",
@@ -22664,7 +22821,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 22.0.6917172",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/22.0.6917172",
@@ -22713,7 +22870,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 22.0.7026061",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.0.7026061",
@@ -22761,7 +22918,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 22.1.7171670",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.1.7171670",
@@ -22809,7 +22966,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7123448",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7123448",
@@ -22858,7 +23015,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7196353",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7196353",
@@ -22907,7 +23064,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7272597",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7272597",
@@ -22956,7 +23113,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7344513",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7344513",
@@ -22998,7 +23155,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7421159",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7421159",
@@ -23040,7 +23197,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7530507",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7530507",
@@ -23082,7 +23239,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7599858",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.0.7599858",
@@ -23123,7 +23280,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.1.7779620",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.1.7779620",
@@ -23164,7 +23321,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.2.8568313",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.2.8568313",
@@ -23205,7 +23362,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.7856742",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7856742",
@@ -23247,7 +23404,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.7956693",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7956693",
@@ -23289,7 +23446,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.8079956",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.8079956",
@@ -23331,7 +23488,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.8215888",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/24.0.8215888",
@@ -23372,7 +23529,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8151533",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8151533",
@@ -23414,7 +23571,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8221429",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8221429",
@@ -23456,7 +23613,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8355429",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8355429",
@@ -23498,7 +23655,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8528842",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8528842",
@@ -23540,7 +23697,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8775105",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.0.8775105",
@@ -23581,7 +23738,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.1.8937393",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.1.8937393",
@@ -23622,7 +23779,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.2.9519653",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.2.9519653",
@@ -23663,7 +23820,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10404224",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10404224",
@@ -23705,7 +23862,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10636728",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10636728",
@@ -23747,7 +23904,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10792818",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.0.10792818",
@@ -23788,7 +23945,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.1.10909125",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.1.10909125",
@@ -23829,7 +23986,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.2.11394342",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.2.11394342",
@@ -23870,7 +24027,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.3.11579264",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.3.11579264",
@@ -23911,7 +24068,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11718014",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11718014",
@@ -23953,7 +24110,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11902837",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11902837",
@@ -23995,7 +24152,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.12077973",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.0.12077973",
@@ -24036,7 +24193,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.1.12297006",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.1.12297006",
@@ -24077,7 +24234,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.2.12479018",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.2.12479018",
@@ -24118,7 +24275,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.3.13750724",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.3.13750724",
@@ -24159,7 +24316,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12433566",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12433566",
@@ -24201,7 +24358,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12674087",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12674087",
@@ -24243,7 +24400,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12916984",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12916984",
@@ -24285,7 +24442,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.13004108",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.0.13004108",
@@ -24326,7 +24483,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.1.13356709",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.1.13356709",
@@ -24367,7 +24524,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.2.13676358",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.2.13676358",
@@ -24408,7 +24565,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13113456",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13113456",
@@ -24450,7 +24607,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13599879",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13599879",
@@ -24492,7 +24649,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13846066",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13846066",
@@ -24534,7 +24691,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14033849",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.14033849",
@@ -24576,7 +24733,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14206865",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/29.0.14206865",
@@ -24617,7 +24774,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.14904198",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.14904198",
@@ -24659,7 +24816,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.15729638",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.15729638",
@@ -24701,7 +24858,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.16138531",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.16138531",
@@ -24743,7 +24900,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.16248370",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/30.0.16248370",
@@ -24758,6 +24915,55 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "31.0.16996043-rc1": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "2447e89ff0cba8cfd78a8d9cc5030a8fb9c20c40",
+            "size": 790644945,
+            "url": "https://dl.google.com/android/repository/android-ndk-r31-beta1-linux-x86_64.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "linux",
+            "sha1": "be1d2d5505fcee614bb81e43b77abf06b8751be3",
+            "size": 687475634,
+            "url": "https://dl.google.com/android/repository/android-ndk-r31-beta1-linux-arm64.zip"
+          },
+          {
+            "arch": "all",
+            "os": "macosx",
+            "sha1": "6e7e5dde6e0b7c3fe7c4ef8fa8a4958ac59a99b5",
+            "size": 1029546866,
+            "url": "https://dl.google.com/android/repository/android-ndk-r31-beta1-darwin.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "e2881e9df4ef2b150c5aeb01a7a310ee36d301cb",
+            "size": 763406116,
+            "url": "https://dl.google.com/android/repository/android-ndk-r31-beta1-windows.zip"
+          }
+        ],
+        "displayName": "NDK (Side by side) 31.0.16996043",
+        "last-available-day": 20792,
+        "license": "android-sdk-preview-license",
+        "name": "ndk",
+        "path": "ndk/31.0.16996043",
+        "revision": "31.0.16996043-rc1",
+        "revision-details": {
+          "major:0": "31",
+          "micro:2": "16996043",
+          "minor:1": "0",
+          "preview:3": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "ndk-bundle": {
@@ -24800,7 +25006,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24855,7 +25061,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24910,7 +25116,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24965,7 +25171,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -25021,7 +25227,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25076,7 +25282,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -25133,7 +25339,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -25190,7 +25396,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25245,7 +25451,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25286,7 +25492,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25328,7 +25534,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25369,7 +25575,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25418,7 +25624,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25467,7 +25673,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25515,7 +25721,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25564,7 +25770,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25612,7 +25818,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25660,7 +25866,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25708,7 +25914,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25757,7 +25963,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25805,7 +26011,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25853,7 +26059,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25902,7 +26108,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25951,7 +26157,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26000,7 +26206,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26127,7 +26333,7 @@
           }
         ],
         "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platform-tools",
         "path": "platform-tools",
@@ -26156,7 +26362,7 @@
           }
         ],
         "displayName": "Android SDK Platform 10",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-10",
@@ -26189,7 +26395,7 @@
           }
         ],
         "displayName": "Android SDK Platform 11",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-11",
@@ -26222,7 +26428,7 @@
           }
         ],
         "displayName": "Android SDK Platform 12",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-12",
@@ -26255,7 +26461,7 @@
           }
         ],
         "displayName": "Android SDK Platform 13",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-13",
@@ -26288,7 +26494,7 @@
           }
         ],
         "displayName": "Android SDK Platform 14",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-14",
@@ -26321,7 +26527,7 @@
           }
         ],
         "displayName": "Android SDK Platform 15",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-15",
@@ -26354,7 +26560,7 @@
           }
         ],
         "displayName": "Android SDK Platform 16",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-16",
@@ -26387,7 +26593,7 @@
           }
         ],
         "displayName": "Android SDK Platform 17",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-17",
@@ -26420,7 +26626,7 @@
           }
         ],
         "displayName": "Android SDK Platform 18",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-18",
@@ -26453,7 +26659,7 @@
           }
         ],
         "displayName": "Android SDK Platform 19",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-19",
@@ -26500,7 +26706,7 @@
           }
         ],
         "displayName": "Android SDK Platform 2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26534,7 +26740,7 @@
           }
         ],
         "displayName": "Android SDK Platform 20",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-20",
@@ -26567,7 +26773,7 @@
           }
         ],
         "displayName": "Android SDK Platform 21",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-21",
@@ -26600,7 +26806,7 @@
           }
         ],
         "displayName": "Android SDK Platform 22",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-22",
@@ -26633,7 +26839,7 @@
           }
         ],
         "displayName": "Android SDK Platform 23",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-23",
@@ -26666,7 +26872,7 @@
           }
         ],
         "displayName": "Android SDK Platform 24",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-24",
@@ -26699,7 +26905,7 @@
           }
         ],
         "displayName": "Android SDK Platform 25",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-25",
@@ -26732,7 +26938,7 @@
           }
         ],
         "displayName": "Android SDK Platform 26",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-26",
@@ -26765,7 +26971,7 @@
           }
         ],
         "displayName": "Android SDK Platform 27",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-27",
@@ -26798,7 +27004,7 @@
           }
         ],
         "displayName": "Android SDK Platform 28",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-28",
@@ -26831,7 +27037,7 @@
           }
         ],
         "displayName": "Android SDK Platform 29",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-29",
@@ -26878,7 +27084,7 @@
           }
         ],
         "displayName": "Android SDK Platform 3",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26912,7 +27118,7 @@
           }
         ],
         "displayName": "Android SDK Platform 30",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-30",
@@ -26945,7 +27151,7 @@
           }
         ],
         "displayName": "Android SDK Platform 31",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-31",
@@ -26978,7 +27184,7 @@
           }
         ],
         "displayName": "Android SDK Platform 32",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-32",
@@ -27011,7 +27217,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33",
@@ -27045,7 +27251,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33-ext5",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33-ext5",
@@ -27079,7 +27285,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -27114,7 +27320,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34-ext12",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-34-ext12",
@@ -27147,7 +27353,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35",
@@ -27180,7 +27386,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35-ext15",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35-ext15",
@@ -27213,7 +27419,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36",
@@ -27246,7 +27452,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36.1",
@@ -27279,7 +27485,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36-ext19",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36-ext19",
@@ -27312,7 +27518,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.0",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.0",
@@ -27346,7 +27552,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.1",
@@ -27380,7 +27586,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.2",
@@ -27428,7 +27634,7 @@
           }
         ],
         "displayName": "Android SDK Platform 4",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -27476,7 +27682,7 @@
           }
         ],
         "displayName": "Android SDK Platform 5",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -27524,7 +27730,7 @@
           }
         ],
         "displayName": "Android SDK Platform 6",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -27558,7 +27764,7 @@
           }
         ],
         "displayName": "Android SDK Platform 7",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-7",
@@ -27591,7 +27797,7 @@
           }
         ],
         "displayName": "Android SDK Platform 8",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-8",
@@ -27624,7 +27830,7 @@
           }
         ],
         "displayName": "Android SDK Platform 9",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-9",
@@ -27657,7 +27863,7 @@
           }
         ],
         "displayName": "Android SDK Platform canary-20261104",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-canary-20261104",
@@ -27691,7 +27897,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.2-beta1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.2-beta1",
@@ -27724,23 +27930,23 @@
             "url": "https://dl.google.com/android/repository/platform-37.2-beta2_r02.zip"
           }
         ],
-        "displayName": "Android SDK Platform 37.2-beta3",
-        "last-available-day": 20782,
+        "displayName": "Android SDK Platform 38.0-beta1",
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
-        "path": "platforms/android-37.2-beta3",
+        "path": "platforms/android-38.0-beta1",
         "revision": "DEV",
         "revision-details": {
-          "major:0": "3"
+          "major:0": "1"
         },
         "type-details": {
-          "api-level:0": "37.1",
+          "api-level:0": "37.2",
           "base-extension:3": "true",
           "codename:1": "DEV",
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
-          "extension-level:2": "23",
+          "extension-level:2": "25",
           "layoutlib:4": {
             "element-attributes": {
               "api": "15"
@@ -27759,7 +27965,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCake",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -27810,7 +28016,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API S",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/2",
@@ -27849,7 +28055,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 29-30",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/1",
@@ -27895,7 +28101,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 31-36",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/3",
@@ -27922,7 +28128,7 @@
           }
         ],
         "displayName": "Sources for Android 14",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "obsolete": "true",
@@ -27951,7 +28157,7 @@
           }
         ],
         "displayName": "Sources for Android 15",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-15",
@@ -27979,7 +28185,7 @@
           }
         ],
         "displayName": "Sources for Android 16",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-16",
@@ -28007,7 +28213,7 @@
           }
         ],
         "displayName": "Sources for Android 17",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-17",
@@ -28035,7 +28241,7 @@
           }
         ],
         "displayName": "Sources for Android 18",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-18",
@@ -28063,7 +28269,7 @@
           }
         ],
         "displayName": "Sources for Android 19",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-19",
@@ -28091,7 +28297,7 @@
           }
         ],
         "displayName": "Sources for Android 20",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-20",
@@ -28119,7 +28325,7 @@
           }
         ],
         "displayName": "Sources for Android 21",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-21",
@@ -28147,7 +28353,7 @@
           }
         ],
         "displayName": "Sources for Android 22",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-22",
@@ -28175,7 +28381,7 @@
           }
         ],
         "displayName": "Sources for Android 23",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-23",
@@ -28203,7 +28409,7 @@
           }
         ],
         "displayName": "Sources for Android 24",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-24",
@@ -28231,7 +28437,7 @@
           }
         ],
         "displayName": "Sources for Android 25",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-25",
@@ -28259,7 +28465,7 @@
           }
         ],
         "displayName": "Sources for Android 26",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-26",
@@ -28287,7 +28493,7 @@
           }
         ],
         "displayName": "Sources for Android 27",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-27",
@@ -28315,7 +28521,7 @@
           }
         ],
         "displayName": "Sources for Android 28",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-28",
@@ -28343,7 +28549,7 @@
           }
         ],
         "displayName": "Sources for Android 29",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-29",
@@ -28371,7 +28577,7 @@
           }
         ],
         "displayName": "Sources for Android 30",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-30",
@@ -28399,7 +28605,7 @@
           }
         ],
         "displayName": "Sources for Android 31",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-31",
@@ -28427,7 +28633,7 @@
           }
         ],
         "displayName": "Sources for Android 32",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-32",
@@ -28455,7 +28661,7 @@
           }
         ],
         "displayName": "Sources for Android 33",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-33",
@@ -28484,7 +28690,7 @@
           }
         ],
         "displayName": "Sources for Android 34",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-34",
@@ -28513,7 +28719,7 @@
           }
         ],
         "displayName": "Sources for Android 35",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-35",
@@ -28542,7 +28748,7 @@
           }
         ],
         "displayName": "Sources for Android 36",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36",
@@ -28570,7 +28776,7 @@
           }
         ],
         "displayName": "Sources for Android 36.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36.1",
@@ -28598,7 +28804,7 @@
           }
         ],
         "displayName": "Sources for Android 37.0",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.0",
@@ -28627,7 +28833,7 @@
           }
         ],
         "displayName": "Sources for Android 37.1",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.1",
@@ -28656,7 +28862,7 @@
           }
         ],
         "displayName": "Sources for Android 37.2",
-        "last-available-day": 20782,
+        "last-available-day": 20792,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.2",
