From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv.test-suite: bf983fbce7b915ee -> 96adc7d16ae7f971
Date: Wed, 22 Jul 2026 13:45:14 +0000
Message-ID: <544560.patch.16a6e26bf0b8@nixpkgs.nixlore.dev>
In-Reply-To: <544560@nixpkgs.nixlore.dev>
References: <544560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544560/commits/16a6e26bf0b8629112d953285c732e10dfc4f7b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/repo.json | 1375 ++++++++++--------
 1 file changed, 759 insertions(+), 616 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index 3f56fa6db65e..302189efe7e6 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -12,7 +12,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-10",
@@ -90,7 +90,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-11",
@@ -154,7 +154,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-12",
@@ -230,7 +230,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-12",
@@ -276,7 +276,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-13",
@@ -352,7 +352,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-13",
@@ -398,7 +398,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-14",
@@ -476,7 +476,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-15",
@@ -568,7 +568,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-16",
@@ -660,7 +660,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-17",
@@ -752,7 +752,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-18",
@@ -844,7 +844,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-19",
@@ -936,7 +936,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-21",
@@ -1028,7 +1028,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-22",
@@ -1212,7 +1212,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-24",
@@ -1304,7 +1304,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-25",
@@ -1396,7 +1396,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-3",
@@ -1460,7 +1460,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-4",
@@ -1524,7 +1524,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-5",
@@ -1588,7 +1588,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-6",
@@ -1652,7 +1652,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-7",
@@ -1716,7 +1716,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-8",
@@ -1780,7 +1780,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-9",
@@ -1845,7 +1845,7 @@
         }
       ],
       "displayName": "Android Support Repository",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-android-m2repository",
       "path": "extras/android/m2repository",
@@ -1876,7 +1876,7 @@
         }
       ],
       "displayName": "Android Emulator hypervisor driver (installer)",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-Android_Emulator_Hypervisor_Driver",
       "path": "extras/google/Android_Emulator_Hypervisor_Driver",
@@ -1907,7 +1907,7 @@
         }
       ],
       "displayName": "Google AdMob Ads SDK",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-admob_ads_sdk",
       "path": "extras/google/admob_ads_sdk",
@@ -1936,7 +1936,7 @@
         }
       ],
       "displayName": "Google Analytics App Tracking SDK",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-analytics_sdk_v2",
       "path": "extras/google/analytics_sdk_v2",
@@ -1986,7 +1986,7 @@
         }
       ],
       "displayName": "Android Auto Desktop Head Unit Emulator",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-auto",
       "path": "extras/google/auto",
@@ -2012,7 +2012,7 @@
         }
       ],
       "displayName": "Google Cloud Messaging for Android Library",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-gcm",
       "path": "extras/google/gcm",
@@ -2048,7 +2048,7 @@
         }
       },
       "displayName": "Google Play services",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services",
       "path": "extras/google/google_play_services",
@@ -2077,7 +2077,7 @@
         }
       ],
       "displayName": "Google Play services for Froyo",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services_froyo",
       "path": "extras/google/google_play_services_froyo",
@@ -2106,7 +2106,7 @@
         }
       ],
       "displayName": "Google Play Instant Development SDK (Deprecated)",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-instantapps",
       "path": "extras/google/instantapps",
@@ -2144,7 +2144,7 @@
         }
       },
       "displayName": "Google Repository",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-m2repository",
       "path": "extras/google/m2repository",
@@ -2173,7 +2173,7 @@
         }
       ],
       "displayName": "Google Play APK Expansion library",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-market_apk_expansion",
       "path": "extras/google/market_apk_expansion",
@@ -2202,7 +2202,7 @@
         }
       ],
       "displayName": "Google Play Licensing Library",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-market_licensing",
       "path": "extras/google/market_licensing",
@@ -2231,7 +2231,7 @@
         }
       ],
       "displayName": "Android Auto API Simulators",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-simulators",
       "path": "extras/google/simulators",
@@ -2260,7 +2260,7 @@
         }
       ],
       "displayName": "Google USB Driver",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-usb_driver",
       "path": "extras/google/usb_driver",
@@ -2289,7 +2289,7 @@
         }
       ],
       "displayName": "Google Web Driver",
-      "last-available-day": 20647,
+      "last-available-day": 20656,
       "license": "android-sdk-license",
       "name": "extras-google-webdriver",
       "path": "extras/google/webdriver",
@@ -2329,7 +2329,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-10-default-armeabi-v7a",
           "path": "system-images/android-10/default/armeabi-v7a",
@@ -2373,7 +2373,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-10-default-x86",
           "path": "system-images/android-10/default/x86",
@@ -2419,7 +2419,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-armeabi-v7a",
           "path": "system-images/android-10/google_apis/armeabi-v7a",
@@ -2471,7 +2471,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-x86",
           "path": "system-images/android-10/google_apis/x86",
@@ -2520,7 +2520,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-14-default-armeabi-v7a",
           "path": "system-images/android-14/default/armeabi-v7a",
@@ -2568,7 +2568,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-15-default-armeabi-v7a",
           "path": "system-images/android-15/default/armeabi-v7a",
@@ -2612,7 +2612,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-15-default-x86",
           "path": "system-images/android-15/default/x86",
@@ -2658,7 +2658,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-armeabi-v7a",
           "path": "system-images/android-15/google_apis/armeabi-v7a",
@@ -2710,7 +2710,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-x86",
           "path": "system-images/android-15/google_apis/x86",
@@ -2766,7 +2766,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-16-default-armeabi-v7a",
           "path": "system-images/android-16/default/armeabi-v7a",
@@ -2803,7 +2803,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "mips-android-sysimage-license",
           "name": "system-image-16-default-mips",
           "path": "system-images/android-16/default/mips",
@@ -2847,7 +2847,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-16-default-x86",
           "path": "system-images/android-16/default/x86",
@@ -2893,7 +2893,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-armeabi-v7a",
           "path": "system-images/android-16/google_apis/armeabi-v7a",
@@ -2945,7 +2945,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-x86",
           "path": "system-images/android-16/google_apis/x86",
@@ -3001,7 +3001,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-17-default-armeabi-v7a",
           "path": "system-images/android-17/default/armeabi-v7a",
@@ -3038,7 +3038,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "mips-android-sysimage-license",
           "name": "system-image-17-default-mips",
           "path": "system-images/android-17/default/mips",
@@ -3082,7 +3082,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-17-default-x86",
           "path": "system-images/android-17/default/x86",
@@ -3136,7 +3136,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-armeabi-v7a",
           "path": "system-images/android-17/google_apis/armeabi-v7a",
@@ -3188,7 +3188,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-x86",
           "path": "system-images/android-17/google_apis/x86",
@@ -3244,7 +3244,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-18-default-armeabi-v7a",
           "path": "system-images/android-18/default/armeabi-v7a",
@@ -3288,7 +3288,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-18-default-x86",
           "path": "system-images/android-18/default/x86",
@@ -3334,7 +3334,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-armeabi-v7a",
           "path": "system-images/android-18/google_apis/armeabi-v7a",
@@ -3386,7 +3386,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-x86",
           "path": "system-images/android-18/google_apis/x86",
@@ -3442,7 +3442,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-19-default-armeabi-v7a",
           "path": "system-images/android-19/default/armeabi-v7a",
@@ -3486,7 +3486,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-19-default-x86",
           "path": "system-images/android-19/default/x86",
@@ -3532,7 +3532,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-armeabi-v7a",
           "path": "system-images/android-19/google_apis/armeabi-v7a",
@@ -3584,7 +3584,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-x86",
           "path": "system-images/android-19/google_apis/x86",
@@ -3633,7 +3633,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-armeabi-v7a",
           "path": "system-images/android-21/android-tv/armeabi-v7a",
@@ -3670,7 +3670,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-x86",
           "path": "system-images/android-21/android-tv/x86",
@@ -3709,7 +3709,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-21-default-arm64-v8a",
           "path": "system-images/android-21/default/arm64-v8a",
@@ -3753,7 +3753,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-21-default-armeabi-v7a",
           "path": "system-images/android-21/default/armeabi-v7a",
@@ -3797,7 +3797,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86",
           "path": "system-images/android-21/default/x86",
@@ -3841,7 +3841,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86_64",
           "path": "system-images/android-21/default/x86_64",
@@ -3880,7 +3880,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-arm64-v8a",
           "path": "system-images/android-21/google_apis/arm64-v8a",
@@ -3932,7 +3932,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-armeabi-v7a",
           "path": "system-images/android-21/google_apis/armeabi-v7a",
@@ -3984,7 +3984,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86",
           "path": "system-images/android-21/google_apis/x86",
@@ -4036,7 +4036,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86_64",
           "path": "system-images/android-21/google_apis/x86_64",
@@ -4085,7 +4085,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-22-android-tv-x86",
           "path": "system-images/android-22/android-tv/x86",
@@ -4124,7 +4124,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-22-default-arm64-v8a",
           "path": "system-images/android-22/default/arm64-v8a",
@@ -4168,7 +4168,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-22-default-armeabi-v7a",
           "path": "system-images/android-22/default/armeabi-v7a",
@@ -4212,7 +4212,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86",
           "path": "system-images/android-22/default/x86",
@@ -4256,7 +4256,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86_64",
           "path": "system-images/android-22/default/x86_64",
@@ -4295,7 +4295,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-arm64-v8a",
           "path": "system-images/android-22/google_apis/arm64-v8a",
@@ -4347,7 +4347,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-armeabi-v7a",
           "path": "system-images/android-22/google_apis/armeabi-v7a",
@@ -4399,7 +4399,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86",
           "path": "system-images/android-22/google_apis/x86",
@@ -4451,7 +4451,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86_64",
           "path": "system-images/android-22/google_apis/x86_64",
@@ -4500,7 +4500,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-armeabi-v7a",
           "path": "system-images/android-23/android-tv/armeabi-v7a",
@@ -4544,7 +4544,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-x86",
           "path": "system-images/android-23/android-tv/x86",
@@ -4583,7 +4583,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-23-default-arm64-v8a",
           "path": "system-images/android-23/default/arm64-v8a",
@@ -4627,7 +4627,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-23-default-armeabi-v7a",
           "path": "system-images/android-23/default/armeabi-v7a",
@@ -4671,7 +4671,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86",
           "path": "system-images/android-23/default/x86",
@@ -4715,7 +4715,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86_64",
           "path": "system-images/android-23/default/x86_64",
@@ -4754,7 +4754,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-arm64-v8a",
           "path": "system-images/android-23/google_apis/arm64-v8a",
@@ -4806,7 +4806,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-armeabi-v7a",
           "path": "system-images/android-23/google_apis/armeabi-v7a",
@@ -4858,7 +4858,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86",
           "path": "system-images/android-23/google_apis/x86",
@@ -4910,7 +4910,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86_64",
           "path": "system-images/android-23/google_apis/x86_64",
@@ -4966,7 +4966,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-24-android-tv-x86",
           "path": "system-images/android-24/android-tv/x86",
@@ -5005,7 +5005,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-24-default-arm64-v8a",
           "path": "system-images/android-24/default/arm64-v8a",
@@ -5049,7 +5049,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-24-default-armeabi-v7a",
           "path": "system-images/android-24/default/armeabi-v7a",
@@ -5093,7 +5093,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86",
           "path": "system-images/android-24/default/x86",
@@ -5137,7 +5137,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86_64",
           "path": "system-images/android-24/default/x86_64",
@@ -5183,7 +5183,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-arm64-v8a",
           "path": "system-images/android-24/google_apis/arm64-v8a",
@@ -5235,7 +5235,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86",
           "path": "system-images/android-24/google_apis/x86",
@@ -5287,7 +5287,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86_64",
           "path": "system-images/android-24/google_apis/x86_64",
@@ -5341,7 +5341,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis_playstore-x86",
           "path": "system-images/android-24/google_apis_playstore/x86",
@@ -5397,7 +5397,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-25-android-tv-x86",
           "path": "system-images/android-25/android-tv/x86",
@@ -5443,7 +5443,7 @@
             }
           },
           "displayName": "Android Wear ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-armeabi-v7a",
           "path": "system-images/android-25/android-wear/armeabi-v7a",
@@ -5487,7 +5487,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-x86",
           "path": "system-images/android-25/android-wear/x86",
@@ -5526,7 +5526,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-25-default-arm64-v8a",
           "path": "system-images/android-25/default/arm64-v8a",
@@ -5570,7 +5570,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86",
           "path": "system-images/android-25/default/x86",
@@ -5614,7 +5614,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86_64",
           "path": "system-images/android-25/default/x86_64",
@@ -5653,7 +5653,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-arm64-v8a",
           "path": "system-images/android-25/google_apis/arm64-v8a",
@@ -5705,7 +5705,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-armeabi-v7a",
           "path": "system-images/android-25/google_apis/armeabi-v7a",
@@ -5757,7 +5757,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86",
           "path": "system-images/android-25/google_apis/x86",
@@ -5809,7 +5809,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86_64",
           "path": "system-images/android-25/google_apis/x86_64",
@@ -5863,7 +5863,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis_playstore-x86",
           "path": "system-images/android-25/google_apis_playstore/x86",
@@ -5934,7 +5934,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-android-tv-x86",
           "path": "system-images/android-26/android-tv/x86",
@@ -5980,7 +5980,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-26-android-wear-x86",
           "path": "system-images/android-26/android-wear/x86",
@@ -6031,7 +6031,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-26-default-arm64-v8a",
           "path": "system-images/android-26/default/arm64-v8a",
@@ -6075,7 +6075,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86",
           "path": "system-images/android-26/default/x86",
@@ -6119,7 +6119,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86_64",
           "path": "system-images/android-26/default/x86_64",
@@ -6170,7 +6170,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-arm64-v8a",
           "path": "system-images/android-26/google_apis/arm64-v8a",
@@ -6237,7 +6237,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86",
           "path": "system-images/android-26/google_apis/x86",
@@ -6304,7 +6304,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86_64",
           "path": "system-images/android-26/google_apis/x86_64",
@@ -6373,7 +6373,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-google_apis_playstore-x86",
           "path": "system-images/android-26/google_apis_playstore/x86",
@@ -6429,7 +6429,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-27-android-tv-x86",
           "path": "system-images/android-27/android-tv/x86",
@@ -6480,7 +6480,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-27-default-arm64-v8a",
           "path": "system-images/android-27/default/arm64-v8a",
@@ -6524,7 +6524,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86",
           "path": "system-images/android-27/default/x86",
@@ -6568,7 +6568,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86_64",
           "path": "system-images/android-27/default/x86_64",
@@ -6619,7 +6619,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-arm64-v8a",
           "path": "system-images/android-27/google_apis/arm64-v8a",
@@ -6686,7 +6686,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-x86",
           "path": "system-images/android-27/google_apis/x86",
@@ -6755,7 +6755,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis_playstore-x86",
           "path": "system-images/android-27/google_apis_playstore/x86",
@@ -6816,7 +6816,7 @@
             }
           },
           "displayName": "Automotive Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-28-android-automotive-playstore-x86",
           "path": "system-images/android-28/android-automotive-playstore/x86",
@@ -6861,7 +6861,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-android-tv-x86",
           "path": "system-images/android-28/android-tv/x86",
@@ -6907,7 +6907,7 @@
             }
           },
           "displayName": "Wear OS Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-28-android-wear-x86",
           "path": "system-images/android-28/android-wear/x86",
@@ -6958,7 +6958,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-28-default-arm64-v8a",
           "path": "system-images/android-28/default/arm64-v8a",
@@ -6995,7 +6995,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86",
           "path": "system-images/android-28/default/x86",
@@ -7032,7 +7032,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86_64",
           "path": "system-images/android-28/default/x86_64",
@@ -7083,7 +7083,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-arm64-v8a",
           "path": "system-images/android-28/google_apis/arm64-v8a",
@@ -7150,7 +7150,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis-x86",
           "path": "system-images/android-28/google_apis/x86",
@@ -7217,7 +7217,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-x86_64",
           "path": "system-images/android-28/google_apis/x86_64",
@@ -7276,7 +7276,7 @@
             }
           },
           "displayName": "Google ARM64-V8a Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-28/google_apis_playstore/arm64-v8a",
@@ -7343,7 +7343,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86",
           "path": "system-images/android-28/google_apis_playstore/x86",
@@ -7410,7 +7410,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86_64",
           "path": "system-images/android-28/google_apis_playstore/x86_64",
@@ -7471,7 +7471,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-29-android-automotive-playstore-x86",
           "path": "system-images/android-29/android-automotive-playstore/x86",
@@ -7531,7 +7531,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-29-android-tv-x86",
           "path": "system-images/android-29/android-tv/x86",
@@ -7570,7 +7570,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-29-default-arm64-v8a",
           "path": "system-images/android-29/default/arm64-v8a",
@@ -7633,7 +7633,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86",
           "path": "system-images/android-29/default/x86",
@@ -7696,7 +7696,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86_64",
           "path": "system-images/android-29/default/x86_64",
@@ -7747,7 +7747,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis-arm64-v8a",
           "path": "system-images/android-29/google_apis/arm64-v8a",
@@ -7804,7 +7804,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86",
           "path": "system-images/android-29/google_apis/x86",
@@ -7861,7 +7861,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86_64",
           "path": "system-images/android-29/google_apis/x86_64",
@@ -7920,7 +7920,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-29/google_apis_playstore/arm64-v8a",
@@ -8001,7 +8001,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86",
           "path": "system-images/android-29/google_apis_playstore/x86",
@@ -8082,7 +8082,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86_64",
           "path": "system-images/android-29/google_apis_playstore/x86_64",
@@ -8143,7 +8143,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-30-android-automotive-playstore-x86_64",
           "path": "system-images/android-30/android-automotive-playstore/x86_64",
@@ -8203,7 +8203,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-android-tv-x86",
           "path": "system-images/android-30/android-tv/x86",
@@ -8249,7 +8249,7 @@
             }
           },
           "displayName": "China version of Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-arm64-v8a",
           "path": "system-images/android-30/android-wear-cn/arm64-v8a",
@@ -8293,7 +8293,7 @@
             }
           },
           "displayName": "China version of Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-x86",
           "path": "system-images/android-30/android-wear-cn/x86",
@@ -8332,7 +8332,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-30-default-arm64-v8a",
           "path": "system-images/android-30/default/arm64-v8a",
@@ -8381,7 +8381,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-30-default-x86_64",
           "path": "system-images/android-30/default/x86_64",
@@ -8432,7 +8432,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis-arm64-v8a",
           "path": "system-images/android-30/google_apis/arm64-v8a",
@@ -8499,7 +8499,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86",
           "path": "system-images/android-30/google_apis/x86",
@@ -8566,7 +8566,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86_64",
           "path": "system-images/android-30/google_apis/x86_64",
@@ -8632,7 +8632,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-30/google_apis_playstore/arm64-v8a",
@@ -8713,7 +8713,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis_playstore-x86",
           "path": "system-images/android-30/google_apis_playstore/x86",
@@ -8794,7 +8794,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-x86_64",
           "path": "system-images/android-30/google_apis_playstore/x86_64",
@@ -8865,7 +8865,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-arm64-v8a",
           "path": "system-images/android-31/android-tv/arm64-v8a",
@@ -8924,7 +8924,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-x86",
           "path": "system-images/android-31/android-tv/x86",
@@ -8975,7 +8975,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-31-default-arm64-v8a",
           "path": "system-images/android-31/default/arm64-v8a",
@@ -9024,7 +9024,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-31-default-x86_64",
           "path": "system-images/android-31/default/x86_64",
@@ -9085,7 +9085,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis-arm64-v8a",
           "path": "system-images/android-31/google_apis/arm64-v8a",
@@ -9152,7 +9152,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-31-google_apis-x86_64",
           "path": "system-images/android-31/google_apis/x86_64",
@@ -9228,7 +9228,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-31/google_apis_playstore/arm64-v8a",
@@ -9295,7 +9295,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-x86_64",
           "path": "system-images/android-31/google_apis_playstore/x86_64",
@@ -9356,7 +9356,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-32/android-automotive-playstore/arm64-v8a",
@@ -9409,7 +9409,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-x86_64",
           "path": "system-images/android-32/android-automotive-playstore/x86_64",
@@ -9464,7 +9464,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-32-default-arm64-v8a",
           "path": "system-images/android-32/default/arm64-v8a",
@@ -9513,7 +9513,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-32-default-x86_64",
           "path": "system-images/android-32/default/x86_64",
@@ -9574,7 +9574,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis-arm64-v8a",
           "path": "system-images/android-32/google_apis/arm64-v8a",
@@ -9641,7 +9641,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis-x86_64",
           "path": "system-images/android-32/google_apis/x86_64",
@@ -9717,7 +9717,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-32/google_apis_playstore/arm64-v8a",
@@ -9798,7 +9798,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis_playstore-x86_64",
           "path": "system-images/android-32/google_apis_playstore/x86_64",
@@ -9859,7 +9859,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-arm64-v8a",
           "path": "system-images/android-33/android-automotive/arm64-v8a",
@@ -9912,7 +9912,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-x86_64",
           "path": "system-images/android-33/android-automotive/x86_64",
@@ -9977,7 +9977,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-arm64-v8a",
           "path": "system-images/android-33/android-tv/arm64-v8a",
@@ -10036,7 +10036,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-x86",
           "path": "system-images/android-33/android-tv/x86",
@@ -10082,7 +10082,7 @@
             }
           },
           "displayName": "Wear OS 4 ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-arm64-v8a",
           "path": "system-images/android-33/android-wear/arm64-v8a",
@@ -10126,7 +10126,7 @@
             }
           },
           "displayName": "Wear OS 4 Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-x86_64",
           "path": "system-images/android-33/android-wear/x86_64",
@@ -10177,7 +10177,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-33-default-arm64-v8a",
           "path": "system-images/android-33/default/arm64-v8a",
@@ -10226,7 +10226,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-33-default-x86_64",
           "path": "system-images/android-33/default/x86_64",
@@ -10287,7 +10287,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis-arm64-v8a",
           "path": "system-images/android-33/google_apis/arm64-v8a",
@@ -10354,7 +10354,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis-x86_64",
           "path": "system-images/android-33/google_apis/x86_64",
@@ -10423,7 +10423,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33/google_apis_playstore/arm64-v8a",
@@ -10490,7 +10490,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis_playstore-x86_64",
           "path": "system-images/android-33/google_apis_playstore/x86_64",
@@ -10565,7 +10565,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33-ext4/google_apis_playstore/arm64-v8a",
@@ -10614,7 +10614,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-33x-google_apis_playstore-x86_64",
           "path": "system-images/android-33-ext4/google_apis_playstore/x86_64",
@@ -10677,7 +10677,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-arm64-v8a",
           "path": "system-images/android-34/android-tv/arm64-v8a",
@@ -10737,7 +10737,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-x86",
           "path": "system-images/android-34/android-tv/x86",
@@ -10777,7 +10777,7 @@
             }
           ],
           "displayName": "Wear OS 5 ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-arm64-v8a",
           "path": "system-images/android-34/android-wear/arm64-v8a",
@@ -10814,7 +10814,7 @@
             }
           ],
           "displayName": "Wear OS 5 Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-x86_64",
           "path": "system-images/android-34/android-wear/x86_64",
@@ -10865,7 +10865,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-34-default-arm64-v8a",
           "path": "system-images/android-34/default/arm64-v8a",
@@ -10914,7 +10914,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-34-default-x86_64",
           "path": "system-images/android-34/default/x86_64",
@@ -10975,7 +10975,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis-arm64-v8a",
           "path": "system-images/android-34/google_apis/arm64-v8a",
@@ -11043,7 +11043,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis-x86_64",
           "path": "system-images/android-34/google_apis/x86_64",
@@ -11113,7 +11113,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34/google_apis_playstore/arm64-v8a",
@@ -11182,7 +11182,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis_playstore-x86_64",
           "path": "system-images/android-34/google_apis_playstore/x86_64",
@@ -11245,7 +11245,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive/arm64-v8a",
@@ -11298,7 +11298,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-x86_64",
           "path": "system-images/android-34-ext9/android-automotive/x86_64",
@@ -11367,7 +11367,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34-ext12/google_apis_playstore/arm64-v8a",
@@ -11416,7 +11416,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-34x-google_apis_playstore-x86_64",
           "path": "system-images/android-34-ext12/google_apis_playstore/x86_64",
@@ -11457,7 +11457,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-arm64-v8a",
           "path": "system-images/android-35/android-wear/arm64-v8a",
@@ -11489,7 +11489,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-x86_64",
           "path": "system-images/android-35/android-wear/x86_64",
@@ -11535,7 +11535,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-35-default-arm64-v8a",
           "path": "system-images/android-35/default/arm64-v8a",
@@ -11580,7 +11580,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-35-default-x86_64",
           "path": "system-images/android-35/default/x86_64",
@@ -11627,7 +11627,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis-arm64-v8a",
           "path": "system-images/android-35/google_apis/arm64-v8a",
@@ -11685,7 +11685,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis-x86_64",
           "path": "system-images/android-35/google_apis/x86_64",
@@ -11745,7 +11745,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore/arm64-v8a",
@@ -11803,7 +11803,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore-x86_64",
           "path": "system-images/android-35/google_apis_playstore/x86_64",
@@ -11863,7 +11863,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-page_size_16kb-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore_ps16k/arm64-v8a",
@@ -11925,7 +11925,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-35-page_size_16kb-x86_64",
           "path": "system-images/android-35/google_apis_playstore_ps16k/x86_64",
@@ -11991,7 +11991,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-arm64-v8a",
           "path": "system-images/android-35-ext15/android-automotive/arm64-v8a",
@@ -12044,7 +12044,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-x86_64",
           "path": "system-images/android-35-ext15/android-automotive/x86_64",
@@ -12087,7 +12087,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-arm64-v8a",
           "path": "system-images/android-35-ext15/android-wear/arm64-v8a",
@@ -12120,7 +12120,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-x86_64",
           "path": "system-images/android-35-ext15/android-wear/x86_64",
@@ -12167,7 +12167,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis/arm64-v8a",
@@ -12216,7 +12216,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis-x86_64",
           "path": "system-images/android-35-ext15/google_apis/x86_64",
@@ -12267,7 +12267,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis_playstore/arm64-v8a",
@@ -12316,7 +12316,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis_playstore-x86_64",
           "path": "system-images/android-35-ext15/google_apis_playstore/x86_64",
@@ -12369,7 +12369,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-arm64-v8a",
           "path": "system-images/android-36/android-tv/arm64-v8a",
@@ -12414,7 +12414,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-x86",
           "path": "system-images/android-36/android-tv/x86",
@@ -12459,7 +12459,7 @@
             }
           },
           "displayName": "Android TV Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-x86_64",
           "path": "system-images/android-36/android-tv/x86_64",
@@ -12494,7 +12494,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-arm64-v8a",
           "path": "system-images/android-36/android-wear-signed/arm64-v8a",
@@ -12527,7 +12527,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-x86_64",
           "path": "system-images/android-36/android-wear-signed/x86_64",
@@ -12574,7 +12574,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36-default-arm64-v8a",
           "path": "system-images/android-36/default/arm64-v8a",
@@ -12619,7 +12619,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36-default-x86_64",
           "path": "system-images/android-36/default/x86_64",
@@ -12666,7 +12666,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis-arm64-v8a",
           "path": "system-images/android-36/google_apis/arm64-v8a",
@@ -12715,7 +12715,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis-x86_64",
           "path": "system-images/android-36/google_apis/x86_64",
@@ -12766,7 +12766,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore/arm64-v8a",
@@ -12815,7 +12815,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_playstore-x86_64",
           "path": "system-images/android-36/google_apis_playstore/x86_64",
@@ -12866,7 +12866,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-page_size_16kb-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore_ps16k/arm64-v8a",
@@ -12919,7 +12919,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36-page_size_16kb-x86_64",
           "path": "system-images/android-36/google_apis_playstore_ps16k/x86_64",
@@ -12964,7 +12964,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-arm64-v8a",
           "path": "system-images/android-36.1/android-wear-signed/arm64-v8a",
@@ -12997,7 +12997,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-x86_64",
           "path": "system-images/android-36.1/android-wear-signed/x86_64",
@@ -13044,7 +13044,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_ps16k/arm64-v8a",
@@ -13102,7 +13102,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis-x86_64",
           "path": "system-images/android-36.1/google_apis_ps16k/x86_64",
@@ -13162,7 +13162,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/arm64-v8a",
@@ -13220,7 +13220,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_playstore-x86_64",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/x86_64",
@@ -13390,7 +13390,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis/arm64-v8a",
@@ -13439,7 +13439,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis-x86_64",
           "path": "system-images/android-36-ext19/google_apis/x86_64",
@@ -13490,7 +13490,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis_playstore/arm64-v8a",
@@ -13539,7 +13539,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis_playstore-x86_64",
           "path": "system-images/android-36-ext19/google_apis_playstore/x86_64",
@@ -13580,7 +13580,7 @@
             }
           ],
           "displayName": "Wear OS 7.0 - Preview ARM 64 v8a System Image (signed)",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-37.0-android-wear-arm64-v8a",
           "path": "system-images/android-37.0/android-wear-signed/arm64-v8a",
@@ -13613,7 +13613,7 @@
             }
           ],
           "displayName": "Wear OS 7.0 - Preview Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-preview-license",
           "name": "system-image-37.0-android-wear-x86_64",
           "path": "system-images/android-37.0/android-wear-signed/x86_64",
@@ -13660,7 +13660,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_ps16k/arm64-v8a",
@@ -13722,7 +13722,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis-x86_64",
           "path": "system-images/android-37.0/google_apis_ps16k/x86_64",
@@ -13786,7 +13786,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/arm64-v8a",
@@ -13848,7 +13848,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_playstore-x86_64",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/x86_64",
@@ -13896,9 +13896,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "a30cd0035f1f195455e2f863c8a6c35f0f589834",
-              "size": 2092733202,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.1_r06.zip"
+              "sha1": "d4785e29b1930b657ee1cde117cb237ef5710925",
+              "size": 2097078633,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.1_r07.zip"
             }
           ],
           "dependencies": {
@@ -13914,13 +13914,13 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.1-google_apis-arm64-v8a",
           "path": "system-images/android-37.1/google_apis_ps16k/arm64-v8a",
           "revision": "37.1-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "7"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -13949,9 +13949,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "724c0f206e8c4d8a2b45080e438ece5009d2debe",
-              "size": 2172594682,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.1_r06.zip"
+              "sha1": "88e208a83a5f0b18958275b7c1a047e931395f3f",
+              "size": 2176688306,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.1_r07.zip"
             }
           ],
           "dependencies": {
@@ -13967,13 +13967,13 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-37.1-google_apis-x86_64",
           "path": "system-images/android-37.1/google_apis_ps16k/x86_64",
           "revision": "37.1-google_apis-x86_64",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "7"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -14004,9 +14004,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "f2d225e0b569dfd8c993ca9eac794ca6655820b9",
-              "size": 2120238345,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.1_r06.zip"
+              "sha1": "53d2a5e3b6427d4b3c732cb8b03afe308a12a434",
+              "size": 2124630403,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.1_r07.zip"
             }
           ],
           "dependencies": {
@@ -14022,13 +14022,13 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.1-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-37.1/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "37.1-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "7"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -14057,9 +14057,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "15fcda0d15335414cabefbefa7d875a12e62861d",
-              "size": 2190215543,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.1_r06.zip"
+              "sha1": "19b91b705b5d4908b7dc84ea9d1411d86cb7a699",
+              "size": 2194317666,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.1_r07.zip"
             }
           ],
           "dependencies": {
@@ -14075,13 +14075,13 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-37.1-google_apis_playstore-x86_64",
           "path": "system-images/android-37.1/google_apis_playstore_ps16k/x86_64",
           "revision": "37.1-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "7"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -14448,7 +14448,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis-arm64-v8a",
           "path": "system-images/android-CANARY/google_apis_ps16k/arm64-v8a",
@@ -14511,7 +14511,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis-x86_64",
           "path": "system-images/android-CANARY/google_apis_ps16k/x86_64",
@@ -14576,7 +14576,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-CANARY/google_apis_playstore_ps16k/arm64-v8a",
@@ -14639,7 +14639,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis_playstore-x86_64",
           "path": "system-images/android-CANARY/google_apis_playstore_ps16k/x86_64",
@@ -14798,9 +14798,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "d40b3a56fab1d15b280000a04be4dde8050e5fd3",
-              "size": 2094864739,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-CinnamonBun_r05.zip"
+              "sha1": "5bc2a62ef9885fefaff8c98b9fa739a97b45f577",
+              "size": 2324480545,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.2-beta1_r01.zip"
             }
           ],
           "dependencies": {
@@ -14816,24 +14816,24 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis-arm64-v8a",
-          "path": "system-images/android-CinnamonBun/google_apis_ps16k/arm64-v8a",
+          "path": "system-images/android-37.2-beta1/google_apis_ps16k/arm64-v8a",
           "revision": "CinnamonBun-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "5"
+            "major:0": "1"
           },
           "type-details": {
             "abi:7": "arm64-v8a",
             "abi:8": "arm64-v8a",
-            "api-level:0": "37.0",
+            "api-level:0": "37.1",
             "base-extension:3": "true",
             "codename:1": "CinnamonBun",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "22",
+            "extension-level:2": "23",
             "tag:4": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
@@ -14861,9 +14861,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "d879c8113d89d202f1cbc2796c2372fa737ab565",
-              "size": 2169610681,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-CinnamonBun_r05.zip"
+              "sha1": "12ad6acabf3ab7a51f618776b94713665f5a3e18",
+              "size": 2404586110,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.2-beta1_r01.zip"
             }
           ],
           "dependencies": {
@@ -14879,24 +14879,24 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis-x86_64",
-          "path": "system-images/android-CinnamonBun/google_apis_ps16k/x86_64",
+          "path": "system-images/android-37.2-beta1/google_apis_ps16k/x86_64",
           "revision": "CinnamonBun-google_apis-x86_64",
           "revision-details": {
-            "major:0": "5"
+            "major:0": "1"
           },
           "type-details": {
             "abi:7": "x86_64",
             "abi:8": "x86_64",
-            "api-level:0": "37.0",
+            "api-level:0": "37.1",
             "base-extension:3": "true",
             "codename:1": "CinnamonBun",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "22",
+            "extension-level:2": "23",
             "tag:4": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
@@ -14926,9 +14926,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "a7609b48a497a992e87bdeb94a945cf92993f1bb",
-              "size": 2206834051,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-CinnamonBun_r05.zip"
+              "sha1": "a9bb45a77b7254f3aba40fac1a332e6e569d5f37",
+              "size": 2355653329,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.2-beta1_r01.zip"
             }
           ],
           "dependencies": {
@@ -14944,24 +14944,24 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis_playstore-arm64-v8a",
-          "path": "system-images/android-CinnamonBun/google_apis_playstore_ps16k/arm64-v8a",
+          "path": "system-images/android-37.2-beta1/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "CinnamonBun-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "5"
+            "major:0": "1"
           },
           "type-details": {
             "abi:7": "arm64-v8a",
             "abi:8": "arm64-v8a",
-            "api-level:0": "37.0",
+            "api-level:0": "37.1",
             "base-extension:3": "true",
             "codename:1": "CinnamonBun",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "22",
+            "extension-level:2": "23",
             "tag:4": {
               "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
@@ -14989,9 +14989,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "cdf42021f5938c76ce368cee7674d8dc34bd7fce",
-              "size": 2296198717,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-CinnamonBun_r05.zip"
+              "sha1": "52fd1982de4a4cef933fe1a90467daeb58ba876a",
+              "size": 2424909110,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.2-beta1_r01.zip"
             }
           ],
           "dependencies": {
@@ -15007,24 +15007,24 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20647,
+          "last-available-day": 20656,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis_playstore-x86_64",
-          "path": "system-images/android-CinnamonBun/google_apis_playstore_ps16k/x86_64",
+          "path": "system-images/android-37.2-beta1/google_apis_playstore_ps16k/x86_64",
           "revision": "CinnamonBun-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "5"
+            "major:0": "1"
           },
           "type-details": {
             "abi:7": "x86_64",
             "abi:8": "x86_64",
-            "api-level:0": "37.0",
+            "api-level:0": "37.1",
             "base-extension:3": "true",
             "codename:1": "CinnamonBun",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "22",
+            "extension-level:2": "23",
             "tag:4": {
               "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
@@ -15624,8 +15624,8 @@
     "build": "0.1.1",
     "build-tools": "37.0.0",
     "cmake": "4.1.2",
-    "cmdline-tools": "21.0",
-    "emulator": "36.6.11",
+    "cmdline-tools": "22.0",
+    "emulator": "37.1.10",
     "ndk": "29.0.14206865",
     "ndk-bundle": "22.1.7171670",
     "platform-tools": "37.0.0",
@@ -15633,7 +15633,7 @@
     "skiaparser": "8",
     "sources": "37.1",
     "tools": "26.1.1",
-    "fingerprint": "bf983fbce7b915ee"
+    "fingerprint": "96adc7d16ae7f971"
   },
   "licenses": {
     "android-googletv-license": [
@@ -15701,7 +15701,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build",
         "path": "build/lightbuild/0.0.10-alpha01",
@@ -15756,7 +15756,7 @@
           }
         ],
         "displayName": "Android Project Templates",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build",
         "path": "build/templates",
@@ -15806,7 +15806,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 17",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15855,7 +15855,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15904,7 +15904,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15953,7 +15953,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16002,7 +16002,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16051,7 +16051,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16100,7 +16100,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16149,7 +16149,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16198,7 +16198,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/19.1.0",
@@ -16246,7 +16246,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 20",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/20.0.0",
@@ -16294,7 +16294,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16343,7 +16343,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16392,7 +16392,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16441,7 +16441,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16490,7 +16490,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16539,7 +16539,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/21.1.2",
@@ -16587,7 +16587,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16636,7 +16636,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/22.0.1",
@@ -16684,7 +16684,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16733,7 +16733,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.1",
@@ -16781,7 +16781,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.2",
@@ -16829,7 +16829,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.3",
@@ -16877,7 +16877,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.0",
@@ -16925,7 +16925,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.1",
@@ -16973,7 +16973,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.2",
@@ -17021,7 +17021,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.3",
@@ -17069,7 +17069,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.0",
@@ -17117,7 +17117,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.1",
@@ -17165,7 +17165,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.2",
@@ -17213,7 +17213,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.3",
@@ -17261,7 +17261,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.0",
@@ -17309,7 +17309,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.1",
@@ -17357,7 +17357,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.2",
@@ -17405,7 +17405,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.3",
@@ -17453,7 +17453,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.0",
@@ -17501,7 +17501,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.1",
@@ -17549,7 +17549,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.2",
@@ -17597,7 +17597,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.3",
@@ -17645,7 +17645,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.0",
@@ -17693,7 +17693,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17743,7 +17743,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17793,7 +17793,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.1",
@@ -17841,7 +17841,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.2",
@@ -17889,7 +17889,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.3",
@@ -17937,7 +17937,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.0",
@@ -17985,7 +17985,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -18035,7 +18035,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -18085,7 +18085,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -18135,7 +18135,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.1",
@@ -18183,7 +18183,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.2",
@@ -18231,7 +18231,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.3",
@@ -18279,7 +18279,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.0",
@@ -18327,7 +18327,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.1",
@@ -18375,7 +18375,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.2",
@@ -18423,7 +18423,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.3",
@@ -18464,7 +18464,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 31",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/31.0.0",
@@ -18505,7 +18505,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/32.0.0",
@@ -18546,7 +18546,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32.1-rc1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/32.1.0-rc1",
@@ -18588,7 +18588,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.0",
@@ -18629,7 +18629,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.1",
@@ -18670,7 +18670,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.2",
@@ -18711,7 +18711,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.3",
@@ -18752,7 +18752,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0",
@@ -18793,7 +18793,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc1",
@@ -18835,7 +18835,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc2",
@@ -18877,7 +18877,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc3",
@@ -18919,7 +18919,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0",
@@ -18960,7 +18960,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc1",
@@ -19002,7 +19002,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc2",
@@ -19044,7 +19044,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc3",
@@ -19086,7 +19086,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc4",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc4",
@@ -19128,7 +19128,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35.0.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.1",
@@ -19169,7 +19169,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0",
@@ -19210,7 +19210,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc1",
@@ -19252,7 +19252,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc3",
@@ -19294,7 +19294,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc4",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc4",
@@ -19336,7 +19336,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc5",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc5",
@@ -19378,7 +19378,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0",
@@ -19419,7 +19419,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1-rc1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0-rc1",
@@ -19461,7 +19461,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0",
@@ -19502,7 +19502,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc1",
@@ -19544,7 +19544,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc2",
@@ -19595,7 +19595,7 @@
           }
         ],
         "displayName": "CMake 3.10.2.4988404",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.10.2.4988404",
@@ -19636,7 +19636,7 @@
           }
         ],
         "displayName": "CMake 3.18.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.18.1",
@@ -19677,7 +19677,7 @@
           }
         ],
         "displayName": "CMake 3.22.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.22.1",
@@ -19718,7 +19718,7 @@
           }
         ],
         "displayName": "CMake 3.30.3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.3",
@@ -19759,7 +19759,7 @@
           }
         ],
         "displayName": "CMake 3.30.4",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.4",
@@ -19800,7 +19800,7 @@
           }
         ],
         "displayName": "CMake 3.30.5",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.5",
@@ -19841,7 +19841,7 @@
           }
         ],
         "displayName": "CMake 3.31.0",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.0",
@@ -19882,7 +19882,7 @@
           }
         ],
         "displayName": "CMake 3.31.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.1",
@@ -19923,7 +19923,7 @@
           }
         ],
         "displayName": "CMake 3.31.4",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.4",
@@ -19964,7 +19964,7 @@
           }
         ],
         "displayName": "CMake 3.31.5",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.5",
@@ -20005,7 +20005,7 @@
           }
         ],
         "displayName": "CMake 3.31.6",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.6",
@@ -20053,7 +20053,7 @@
           }
         ],
         "displayName": "CMake 3.6.4111459",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.6.4111459",
@@ -20094,7 +20094,7 @@
           }
         ],
         "displayName": "CMake 4.0.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.2",
@@ -20135,7 +20135,7 @@
           }
         ],
         "displayName": "CMake 4.0.3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.3",
@@ -20176,7 +20176,7 @@
           }
         ],
         "displayName": "CMake 4.1.0",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.0",
@@ -20217,7 +20217,7 @@
           }
         ],
         "displayName": "CMake 4.1.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.1",
@@ -20258,7 +20258,7 @@
           }
         ],
         "displayName": "CMake 4.1.2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.2",
@@ -20301,7 +20301,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/1.0",
@@ -20341,7 +20341,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/10.0",
@@ -20381,7 +20381,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/11.0",
@@ -20421,7 +20421,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/12.0",
@@ -20461,7 +20461,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0",
@@ -20501,7 +20501,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0-rc01",
@@ -20542,7 +20542,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/14.0-alpha01",
@@ -20583,7 +20583,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0",
@@ -20623,7 +20623,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0-alpha01",
@@ -20664,7 +20664,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/17.0",
@@ -20704,7 +20704,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0",
@@ -20744,7 +20744,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0-alpha01",
@@ -20785,7 +20785,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "obsolete": "true",
@@ -20826,7 +20826,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/2.1",
@@ -20866,7 +20866,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/20.0",
@@ -20906,7 +20906,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/21.0",
@@ -20921,6 +20921,53 @@
           }
         }
       },
+      "22.0": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "040d3996a65543d22ec4bf73e4c37aa37a8d4af4",
+            "size": 181833628,
+            "url": "https://dl.google.com/android/repository/commandlinetools-linux-15859902_latest.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "1a79e61677b99cb0ce622792713cbea7ff2dc5de",
+            "size": 156281494,
+            "url": "https://dl.google.com/android/repository/commandlinetools-mac_x86_64-15859902_latest.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "c4e0dbc53f1a4ce04fc2b11d4e2c4675001a95af",
+            "size": 156083281,
+            "url": "https://dl.google.com/android/repository/commandlinetools-mac_arm64-15859902_latest.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "b9862337a13e2809a5159dc3a08d058091bd59f6",
+            "size": 155655386,
+            "url": "https://dl.google.com/android/repository/commandlinetools-win-15859902_latest.zip"
+          }
+        ],
+        "displayName": "Android SDK Command-line Tools",
+        "last-available-day": 20656,
+        "license": "android-sdk-license",
+        "name": "cmdline-tools",
+        "path": "cmdline-tools/22.0",
+        "revision": "22.0",
+        "revision-details": {
+          "major:0": "22",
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
@@ -20946,7 +20993,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/3.0",
@@ -20986,7 +21033,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/4.0",
@@ -21026,7 +21073,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/5.0",
@@ -21066,7 +21113,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/6.0",
@@ -21106,7 +21153,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/7.0",
@@ -21146,7 +21193,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/8.0",
@@ -21186,7 +21233,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/9.0",
@@ -22549,7 +22596,7 @@
           }
         ],
         "displayName": "Android Emulator",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "emulator",
         "path": "emulator",
@@ -22805,6 +22852,54 @@
           }
         }
       },
+      "37.1.10": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "489e57e560e310f9dfadf098951a713bf5651cd2",
+            "size": 334377561,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-15888535.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "ae3192d0a814168fca6317f02e45417602d8a9f5",
+            "size": 465774014,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-15888535.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "31fd5016927f1f513d1f7630b79a9f288c367d1a",
+            "size": 394553854,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-15888535.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "982681268eb1703ee285fb174c7f5b7d4d7d70c8",
+            "size": 441928380,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-15888535.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20656,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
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
@@ -22948,6 +23043,54 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "37.2.1": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "1c39ceb4bca042b973344d252a051189d367ab83",
+            "size": 346539649,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-15875889.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "92a0e64420eb712b5ccaef526894478455dee4aa",
+            "size": 477610243,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-15875889.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "b959066bf27e9262d74ee81d33fd1a9f6bc9c72c",
+            "size": 405538040,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-15875889.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "467df0f9c597df052991d8e22c422749bb354a43",
+            "size": 453554579,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-15875889.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20656,
+        "license": "android-sdk-preview-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "37.2.1",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "1",
+          "minor:1": "2"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "extras": {
@@ -23073,7 +23216,7 @@
           }
         },
         "displayName": "NDK (Side by side) 16.1.4479499",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/16.1.4479499",
@@ -23135,7 +23278,7 @@
           }
         },
         "displayName": "NDK (Side by side) 17.2.4988734",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/17.2.4988734",
@@ -23197,7 +23340,7 @@
           }
         },
         "displayName": "NDK (Side by side) 18.1.5063045",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/18.1.5063045",
@@ -23259,7 +23402,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.0.5232133",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "obsolete": "true",
@@ -23322,7 +23465,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.2.5345600",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/19.2.5345600",
@@ -23384,7 +23527,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5392854",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -23448,7 +23591,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5471264",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -23512,7 +23655,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5594570",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.0.5594570",
@@ -23574,7 +23717,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.1.5948944",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.1.5948944",
@@ -23622,7 +23765,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6011959",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.0.6011959",
@@ -23671,7 +23814,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6113669",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.0.6113669",
@@ -23719,7 +23862,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6210238",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6210238",
@@ -23775,7 +23918,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6273396",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6273396",
@@ -23831,7 +23974,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6352462",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.1.6352462",
@@ -23886,7 +24029,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6363665",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6363665",
@@ -23942,7 +24085,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.2.6472646",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.2.6472646",
@@ -23997,7 +24140,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.3.6528147",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.3.6528147",
@@ -24052,7 +24195,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.4.7075529",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.4.7075529",
@@ -24107,7 +24250,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.6917172",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/22.0.6917172",
@@ -24163,7 +24306,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.7026061",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.0.7026061",
@@ -24218,7 +24361,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.1.7171670",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.1.7171670",
@@ -24273,7 +24416,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7123448",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7123448",
@@ -24329,7 +24472,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7196353",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7196353",
@@ -24385,7 +24528,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7272597",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7272597",
@@ -24441,7 +24584,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7344513",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7344513",
@@ -24490,7 +24633,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7421159",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7421159",
@@ -24539,7 +24682,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7530507",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7530507",
@@ -24588,7 +24731,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7599858",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.0.7599858",
@@ -24636,7 +24779,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.1.7779620",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.1.7779620",
@@ -24684,7 +24827,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.2.8568313",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.2.8568313",
@@ -24732,7 +24875,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7856742",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7856742",
@@ -24781,7 +24924,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7956693",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7956693",
@@ -24830,7 +24973,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8079956",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.8079956",
@@ -24879,7 +25022,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8215888",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/24.0.8215888",
@@ -24927,7 +25070,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8151533",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8151533",
@@ -24976,7 +25119,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8221429",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8221429",
@@ -25025,7 +25168,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8355429",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8355429",
@@ -25074,7 +25217,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8528842",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8528842",
@@ -25123,7 +25266,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8775105",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.0.8775105",
@@ -25171,7 +25314,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.1.8937393",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.1.8937393",
@@ -25219,7 +25362,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.2.9519653",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.2.9519653",
@@ -25267,7 +25410,7 @@
           }
         },
         "displayName": "NDK (Side by side) 26.0.10404224",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10404224",
@@ -25309,7 +25452,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10636728",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10636728",
@@ -25351,7 +25494,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10792818",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.0.10792818",
@@ -25392,7 +25535,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.1.10909125",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.1.10909125",
@@ -25433,7 +25576,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.2.11394342",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.2.11394342",
@@ -25474,7 +25617,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.3.11579264",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.3.11579264",
@@ -25515,7 +25658,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11718014",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11718014",
@@ -25557,7 +25700,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11902837",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11902837",
@@ -25599,7 +25742,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.12077973",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.0.12077973",
@@ -25640,7 +25783,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.1.12297006",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.1.12297006",
@@ -25681,7 +25824,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.2.12479018",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.2.12479018",
@@ -25722,7 +25865,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.3.13750724",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.3.13750724",
@@ -25763,7 +25906,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12433566",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12433566",
@@ -25805,7 +25948,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12674087",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12674087",
@@ -25847,7 +25990,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12916984",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12916984",
@@ -25889,7 +26032,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.13004108",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.0.13004108",
@@ -25930,7 +26073,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.1.13356709",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.1.13356709",
@@ -25971,7 +26114,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.2.13676358",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.2.13676358",
@@ -26012,7 +26155,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13113456",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13113456",
@@ -26054,7 +26197,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13599879",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13599879",
@@ -26096,7 +26239,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13846066",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13846066",
@@ -26138,7 +26281,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14033849",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.14033849",
@@ -26180,7 +26323,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14206865",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/29.0.14206865",
@@ -26221,7 +26364,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.14904198",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.14904198",
@@ -26263,7 +26406,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.15729638",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.15729638",
@@ -26328,7 +26471,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26390,7 +26533,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26452,7 +26595,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26514,7 +26657,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -26577,7 +26720,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26639,7 +26782,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -26703,7 +26846,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -26767,7 +26910,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26829,7 +26972,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26877,7 +27020,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26926,7 +27069,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26974,7 +27117,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27030,7 +27173,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27086,7 +27229,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27141,7 +27284,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27197,7 +27340,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27252,7 +27395,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27307,7 +27450,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27362,7 +27505,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27418,7 +27561,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27473,7 +27616,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27528,7 +27671,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27584,7 +27727,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27640,7 +27783,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27696,7 +27839,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27905,7 +28048,7 @@
           }
         ],
         "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platform-tools",
         "path": "platform-tools",
@@ -27946,7 +28089,7 @@
           }
         ],
         "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-preview-license",
         "name": "platform-tools",
         "path": "platform-tools",
@@ -27975,7 +28118,7 @@
           }
         ],
         "displayName": "Android SDK Platform 10",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-10",
@@ -28013,7 +28156,7 @@
           }
         ],
         "displayName": "Android SDK Platform 11",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-11",
@@ -28051,7 +28194,7 @@
           }
         ],
         "displayName": "Android SDK Platform 12",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-12",
@@ -28089,7 +28232,7 @@
           }
         ],
         "displayName": "Android SDK Platform 13",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-13",
@@ -28127,7 +28270,7 @@
           }
         ],
         "displayName": "Android SDK Platform 14",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-14",
@@ -28165,7 +28308,7 @@
           }
         ],
         "displayName": "Android SDK Platform 15",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-15",
@@ -28203,7 +28346,7 @@
           }
         ],
         "displayName": "Android SDK Platform 16",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-16",
@@ -28241,7 +28384,7 @@
           }
         ],
         "displayName": "Android SDK Platform 17",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-17",
@@ -28279,7 +28422,7 @@
           }
         ],
         "displayName": "Android SDK Platform 18",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-18",
@@ -28317,7 +28460,7 @@
           }
         ],
         "displayName": "Android SDK Platform 19",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-19",
@@ -28369,7 +28512,7 @@
           }
         ],
         "displayName": "Android SDK Platform 2",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -28408,7 +28551,7 @@
           }
         ],
         "displayName": "Android SDK Platform 20",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-20",
@@ -28446,7 +28589,7 @@
           }
         ],
         "displayName": "Android SDK Platform 21",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-21",
@@ -28484,7 +28627,7 @@
           }
         ],
         "displayName": "Android SDK Platform 22",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-22",
@@ -28522,7 +28665,7 @@
           }
         ],
         "displayName": "Android SDK Platform 23",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-23",
@@ -28560,7 +28703,7 @@
           }
         ],
         "displayName": "Android SDK Platform 24",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-24",
@@ -28598,7 +28741,7 @@
           }
         ],
         "displayName": "Android SDK Platform 25",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-25",
@@ -28636,7 +28779,7 @@
           }
         ],
         "displayName": "Android SDK Platform 26",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-26",
@@ -28674,7 +28817,7 @@
           }
         ],
         "displayName": "Android SDK Platform 27",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-27",
@@ -28712,7 +28855,7 @@
           }
         ],
         "displayName": "Android SDK Platform 28",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-28",
@@ -28750,7 +28893,7 @@
           }
         ],
         "displayName": "Android SDK Platform 29",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-29",
@@ -28802,7 +28945,7 @@
           }
         ],
         "displayName": "Android SDK Platform 3",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -28841,7 +28984,7 @@
           }
         ],
         "displayName": "Android SDK Platform 30",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-30",
@@ -28879,7 +29022,7 @@
           }
         ],
         "displayName": "Android SDK Platform 31",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-31",
@@ -28917,7 +29060,7 @@
           }
         ],
         "displayName": "Android SDK Platform 32",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-32",
@@ -28955,7 +29098,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33",
@@ -28994,7 +29137,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33-ext5",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33-ext5",
@@ -29028,7 +29171,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29073,7 +29216,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34-ext12",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-34-ext12",
@@ -29106,7 +29249,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35",
@@ -29144,7 +29287,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35-ext15",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35-ext15",
@@ -29177,7 +29320,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36",
@@ -29210,7 +29353,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36.1",
@@ -29243,7 +29386,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36-ext19",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36-ext19",
@@ -29276,7 +29419,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.0",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.0",
@@ -29310,7 +29453,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.1",
@@ -29358,7 +29501,7 @@
           }
         ],
         "displayName": "Android SDK Platform 4",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29411,7 +29554,7 @@
           }
         ],
         "displayName": "Android SDK Platform 5",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29464,7 +29607,7 @@
           }
         ],
         "displayName": "Android SDK Platform 6",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29503,7 +29646,7 @@
           }
         ],
         "displayName": "Android SDK Platform 7",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-7",
@@ -29541,7 +29684,7 @@
           }
         ],
         "displayName": "Android SDK Platform 8",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-8",
@@ -29579,7 +29722,7 @@
           }
         ],
         "displayName": "Android SDK Platform 9",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-9",
@@ -29651,7 +29794,7 @@
           }
         ],
         "displayName": "Android SDK Platform CANARY",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-CANARY",
@@ -29679,23 +29822,23 @@
           {
             "arch": "all",
             "os": "all",
-            "sha1": "e2b204742c79147f694281af9e30fa8d8b7e96eb",
-            "size": 67558105,
-            "url": "https://dl.google.com/android/repository/platform-CinnamonBun_r05.zip"
+            "sha1": "ea5c02c184a299263943047fb6b83fa21654ce60",
+            "size": 67734125,
+            "url": "https://dl.google.com/android/repository/platform-37.2-beta1_r01.zip"
           }
         ],
-        "displayName": "Android SDK Platform CinnamonBun-ext23",
-        "last-available-day": 20647,
+        "displayName": "Android SDK Platform 37.2-beta1",
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
-        "path": "platforms/android-CinnamonBun-ext23",
+        "path": "platforms/android-37.2-beta1",
         "revision": "CinnamonBun",
         "revision-details": {
-          "major:0": "3"
+          "major:0": "1"
         },
         "type-details": {
-          "api-level:0": "37.0x",
-          "base-extension:3": "false",
+          "api-level:0": "37.1",
+          "base-extension:3": "true",
           "codename:1": "CinnamonBun",
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
@@ -29750,7 +29893,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCake",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29868,7 +30011,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API S",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/2",
@@ -29989,7 +30132,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 29-30",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/1",
@@ -30081,7 +30224,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 31-36",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/3",
@@ -30108,7 +30251,7 @@
           }
         ],
         "displayName": "Sources for Android 14",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "obsolete": "true",
@@ -30137,7 +30280,7 @@
           }
         ],
         "displayName": "Sources for Android 15",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-15",
@@ -30165,7 +30308,7 @@
           }
         ],
         "displayName": "Sources for Android 16",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-16",
@@ -30193,7 +30336,7 @@
           }
         ],
         "displayName": "Sources for Android 17",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-17",
@@ -30221,7 +30364,7 @@
           }
         ],
         "displayName": "Sources for Android 18",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-18",
@@ -30249,7 +30392,7 @@
           }
         ],
         "displayName": "Sources for Android 19",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-19",
@@ -30277,7 +30420,7 @@
           }
         ],
         "displayName": "Sources for Android 20",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-20",
@@ -30305,7 +30448,7 @@
           }
         ],
         "displayName": "Sources for Android 21",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-21",
@@ -30333,7 +30476,7 @@
           }
         ],
         "displayName": "Sources for Android 22",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-22",
@@ -30361,7 +30504,7 @@
           }
         ],
         "displayName": "Sources for Android 23",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-23",
@@ -30389,7 +30532,7 @@
           }
         ],
         "displayName": "Sources for Android 24",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-24",
@@ -30417,7 +30560,7 @@
           }
         ],
         "displayName": "Sources for Android 25",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-25",
@@ -30445,7 +30588,7 @@
           }
         ],
         "displayName": "Sources for Android 26",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-26",
@@ -30473,7 +30616,7 @@
           }
         ],
         "displayName": "Sources for Android 27",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-27",
@@ -30501,7 +30644,7 @@
           }
         ],
         "displayName": "Sources for Android 28",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-28",
@@ -30529,7 +30672,7 @@
           }
         ],
         "displayName": "Sources for Android 29",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-29",
@@ -30557,7 +30700,7 @@
           }
         ],
         "displayName": "Sources for Android 30",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-30",
@@ -30585,7 +30728,7 @@
           }
         ],
         "displayName": "Sources for Android 31",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-31",
@@ -30613,7 +30756,7 @@
           }
         ],
         "displayName": "Sources for Android 32",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-32",
@@ -30641,7 +30784,7 @@
           }
         ],
         "displayName": "Sources for Android 33",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-33",
@@ -30670,7 +30813,7 @@
           }
         ],
         "displayName": "Sources for Android 34",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-34",
@@ -30699,7 +30842,7 @@
           }
         ],
         "displayName": "Sources for Android 35",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-35",
@@ -30728,7 +30871,7 @@
           }
         ],
         "displayName": "Sources for Android 36",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36",
@@ -30756,7 +30899,7 @@
           }
         ],
         "displayName": "Sources for Android 36.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36.1",
@@ -30784,7 +30927,7 @@
           }
         ],
         "displayName": "Sources for Android 37.0",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.0",
@@ -30813,7 +30956,7 @@
           }
         ],
         "displayName": "Sources for Android 37.1",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.1",
@@ -30881,7 +31024,7 @@
           }
         },
         "displayName": "Android SDK Tools",
-        "last-available-day": 20647,
+        "last-available-day": 20656,
         "license": "android-sdk-license",
         "name": "tools",
         "obsolete": "true",
