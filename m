From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv.test-suite: 7fb1f87547f5d4c6 -> 46e2779744ab55bb
Date: Sun, 26 Apr 2026 01:12:16 +0000
Message-ID: <513545.patch.de08959e422a@nixpkgs.nixlore.dev>
In-Reply-To: <513545@nixpkgs.nixlore.dev>
References: <513545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513545/commits/de08959e422a100730b3ec26d9b5ba7f7092bd9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/repo.json | 2164 ++++++------------
 1 file changed, 739 insertions(+), 1425 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index 58a1311e91de..52edb004c401 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -12,7 +12,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-10",
@@ -90,7 +90,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-11",
@@ -154,7 +154,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-12",
@@ -230,7 +230,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-12",
@@ -276,7 +276,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-13",
@@ -352,7 +352,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-13",
@@ -398,7 +398,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-14",
@@ -476,7 +476,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-15",
@@ -568,7 +568,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-16",
@@ -660,7 +660,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-17",
@@ -752,7 +752,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-18",
@@ -844,7 +844,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-19",
@@ -936,7 +936,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-21",
@@ -1028,7 +1028,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-22",
@@ -1212,7 +1212,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-24",
@@ -1304,7 +1304,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-25",
@@ -1396,7 +1396,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-3",
@@ -1460,7 +1460,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-4",
@@ -1524,7 +1524,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-5",
@@ -1588,7 +1588,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-6",
@@ -1652,7 +1652,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-7",
@@ -1716,7 +1716,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-8",
@@ -1780,7 +1780,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-9",
@@ -1845,7 +1845,7 @@
         }
       ],
       "displayName": "Android Support Repository",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-android-m2repository",
       "path": "extras/android/m2repository",
@@ -1876,7 +1876,7 @@
         }
       ],
       "displayName": "Android Emulator hypervisor driver (installer)",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-Android_Emulator_Hypervisor_Driver",
       "path": "extras/google/Android_Emulator_Hypervisor_Driver",
@@ -1907,7 +1907,7 @@
         }
       ],
       "displayName": "Google AdMob Ads SDK",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-admob_ads_sdk",
       "path": "extras/google/admob_ads_sdk",
@@ -1936,7 +1936,7 @@
         }
       ],
       "displayName": "Google Analytics App Tracking SDK",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-analytics_sdk_v2",
       "path": "extras/google/analytics_sdk_v2",
@@ -1986,7 +1986,7 @@
         }
       ],
       "displayName": "Android Auto Desktop Head Unit Emulator",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-auto",
       "path": "extras/google/auto",
@@ -2012,7 +2012,7 @@
         }
       ],
       "displayName": "Google Cloud Messaging for Android Library",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-gcm",
       "path": "extras/google/gcm",
@@ -2048,7 +2048,7 @@
         }
       },
       "displayName": "Google Play services",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services",
       "path": "extras/google/google_play_services",
@@ -2077,7 +2077,7 @@
         }
       ],
       "displayName": "Google Play services for Froyo",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services_froyo",
       "path": "extras/google/google_play_services_froyo",
@@ -2106,7 +2106,7 @@
         }
       ],
       "displayName": "Google Play Instant Development SDK (Deprecated)",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-instantapps",
       "path": "extras/google/instantapps",
@@ -2144,7 +2144,7 @@
         }
       },
       "displayName": "Google Repository",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-m2repository",
       "path": "extras/google/m2repository",
@@ -2173,7 +2173,7 @@
         }
       ],
       "displayName": "Google Play APK Expansion library",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-market_apk_expansion",
       "path": "extras/google/market_apk_expansion",
@@ -2202,7 +2202,7 @@
         }
       ],
       "displayName": "Google Play Licensing Library",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-market_licensing",
       "path": "extras/google/market_licensing",
@@ -2231,7 +2231,7 @@
         }
       ],
       "displayName": "Android Auto API Simulators",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-simulators",
       "path": "extras/google/simulators",
@@ -2260,7 +2260,7 @@
         }
       ],
       "displayName": "Google USB Driver",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-usb_driver",
       "path": "extras/google/usb_driver",
@@ -2289,7 +2289,7 @@
         }
       ],
       "displayName": "Google Web Driver",
-      "last-available-day": 20552,
+      "last-available-day": 20569,
       "license": "android-sdk-license",
       "name": "extras-google-webdriver",
       "path": "extras/google/webdriver",
@@ -2306,636 +2306,6 @@
           "id:0": "google"
         }
       }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "b621b9d5adf273bb0725948589863e60e96eeaf1",
-          "size": 91207,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-solver-1.0.0.zip"
-        }
-      ],
-      "displayName": "Solver for ConstraintLayout 1.0.0",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-solver-1.0.0",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout-solver/1.0.0",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-alpha4": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "2aa2aceecc6ba172742d0af0b43f11d03924eeb8",
-          "size": 95406,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-solver-1.0.0-alpha4.zip"
-        }
-      ],
-      "displayName": "com.android.support.constraint:constraint-layout-solver:1.0.0-alpha4",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-solver-1.0.0-alpha4",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout-solver/1.0.0-alpha4",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-alpha8": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "cd13d16a8f0198c1d6040ec8b1d0d4e5bb7feb6a",
-          "size": 97549,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-solver-1.0.0-alpha8.zip"
-        }
-      ],
-      "displayName": "Solver for ConstraintLayout 1.0.0-alpha8",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-solver-1.0.0-alpha8",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout-solver/1.0.0-alpha8",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-beta1": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "042c25575e7650e96f0f5f5d1d3c54ed38eb821a",
-          "size": 104706,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-solver-1.0.0-beta1.zip"
-        }
-      ],
-      "displayName": "Solver for ConstraintLayout 1.0.0-beta1",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-solver-1.0.0-beta1",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout-solver/1.0.0-beta1",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-beta2": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "28492fd42b20ae1586591ff906556d459cfdaae8",
-          "size": 107335,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-solver-1.0.0-beta2.zip"
-        }
-      ],
-      "displayName": "Solver for ConstraintLayout 1.0.0-beta2",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-solver-1.0.0-beta2",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout-solver/1.0.0-beta2",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-beta3": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "268e763fa64bd217d8d830e59ce76be19aaba631",
-          "size": 107593,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-solver-1.0.0-beta3.zip"
-        }
-      ],
-      "displayName": "Solver for ConstraintLayout 1.0.0-beta3",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-solver-1.0.0-beta3",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout-solver/1.0.0-beta3",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-beta4": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "2213bf37e7a2869db2635895b8e90ca6841e79d2",
-          "size": 109361,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-solver-1.0.0-beta4.zip"
-        }
-      ],
-      "displayName": "Solver for ConstraintLayout 1.0.0-beta4",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-solver-1.0.0-beta4",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout-solver/1.0.0-beta4",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-beta5": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "3918cfef73e64048d0b3e048068e208b414e7e91",
-          "size": 92284,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-solver-1.0.0-beta5.zip"
-        }
-      ],
-      "displayName": "Solver for ConstraintLayout 1.0.0-beta5",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-solver-1.0.0-beta5",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout-solver/1.0.0-beta5",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.1": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "76f8823def9a6da8954a54737762a6820bc1d043",
-          "size": 91823,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-solver-1.0.1.zip"
-        }
-      ],
-      "displayName": "Solver for ConstraintLayout 1.0.1",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-solver-1.0.1",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout-solver/1.0.1",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.2": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "96d7ff669f0e808e9833b2c2e320702826ccc8be",
-          "size": 91961,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-solver-1.0.2.zip"
-        }
-      ],
-      "displayName": "Solver for ConstraintLayout 1.0.2",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-solver-1.0.2",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout-solver/1.0.2",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout;1.0.0": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "70acf99689b933bc6735645d5c3d92b91954b6cb",
-          "size": 39153,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-1.0.0.zip"
-        }
-      ],
-      "dependencies": {
-        "dependency:0": {
-          "element-attributes": {
-            "path": "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0"
-          }
-        }
-      },
-      "displayName": "ConstraintLayout for Android 1.0.0",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-1.0.0",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout/1.0.0",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout;1.0.0-alpha4": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "645a9be1f0c1177301e71cd0ddccf1dd67c554fe",
-          "size": 15554,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-1.0.0-alpha4.zip"
-        }
-      ],
-      "dependencies": {
-        "dependency:0": {
-          "element-attributes": {
-            "path": "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-alpha4"
-          }
-        }
-      },
-      "displayName": "com.android.support.constraint:constraint-layout:1.0.0-alpha4",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-1.0.0-alpha4",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout/1.0.0-alpha4",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout;1.0.0-alpha8": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "7912ba03b04831f918f523648f118c4ee4da7604",
-          "size": 24797,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-1.0.0-alpha8.zip"
-        }
-      ],
-      "dependencies": {
-        "dependency:0": {
-          "element-attributes": {
-            "path": "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-alpha8"
-          }
-        }
-      },
-      "displayName": "ConstraintLayout for Android 1.0.0-alpha8",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-1.0.0-alpha8",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout/1.0.0-alpha8",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout;1.0.0-beta1": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "11f2f5cec4ff02986bad75435e5be77b704b4c64",
-          "size": 31750,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-1.0.0-beta1.zip"
-        }
-      ],
-      "dependencies": {
-        "dependency:0": {
-          "element-attributes": {
-            "path": "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-beta1"
-          }
-        }
-      },
-      "displayName": "ConstraintLayout for Android 1.0.0-beta1",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-1.0.0-beta1",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout/1.0.0-beta1",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout;1.0.0-beta2": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "623939865ede2e5c2c975dc55963e0d182bcce95",
-          "size": 31812,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-1.0.0-beta2.zip"
-        }
-      ],
-      "dependencies": {
-        "dependency:0": {
-          "element-attributes": {
-            "path": "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-beta2"
-          }
-        }
-      },
-      "displayName": "ConstraintLayout for Android 1.0.0-beta2",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-1.0.0-beta2",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout/1.0.0-beta2",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout;1.0.0-beta3": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "d78bb6a8ce92005fb1e4ed55d892a65b4258c60b",
-          "size": 32622,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-1.0.0-beta3.zip"
-        }
-      ],
-      "dependencies": {
-        "dependency:0": {
-          "element-attributes": {
-            "path": "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-beta3"
-          }
-        }
-      },
-      "displayName": "ConstraintLayout for Android 1.0.0-beta3",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-1.0.0-beta3",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout/1.0.0-beta3",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout;1.0.0-beta4": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "dc60844aab93a09a54a3c107685a77b18d7c1c39",
-          "size": 32687,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-1.0.0-beta4.zip"
-        }
-      ],
-      "dependencies": {
-        "dependency:0": {
-          "element-attributes": {
-            "path": "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-beta4"
-          }
-        }
-      },
-      "displayName": "ConstraintLayout for Android 1.0.0-beta4",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-1.0.0-beta4",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout/1.0.0-beta4",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout;1.0.0-beta5": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "4660f6c7a576ea1364f0c3225db71c29ca660d9a",
-          "size": 39266,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-1.0.0-beta5.zip"
-        }
-      ],
-      "dependencies": {
-        "dependency:0": {
-          "element-attributes": {
-            "path": "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.0-beta5"
-          }
-        }
-      },
-      "displayName": "ConstraintLayout for Android 1.0.0-beta5",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-1.0.0-beta5",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout/1.0.0-beta5",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout;1.0.1": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "342b0894b8651fff37586f80f383733e97aba9f9",
-          "size": 39547,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-1.0.1.zip"
-        }
-      ],
-      "dependencies": {
-        "dependency:0": {
-          "element-attributes": {
-            "path": "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.1"
-          }
-        }
-      },
-      "displayName": "ConstraintLayout for Android 1.0.1",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-1.0.1",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout/1.0.1",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
-    },
-    "extras;m2repository;com;android;support;constraint;constraint-layout;1.0.2": {
-      "archives": [
-        {
-          "os": "all",
-          "sha1": "3d9688a50fe0ed7348275f85d1b02278f616d8a4",
-          "size": 39625,
-          "url": "https://dl.google.com/android/repository/com.android.support.constraint-constraint-layout-1.0.2.zip"
-        }
-      ],
-      "dependencies": {
-        "dependency:0": {
-          "element-attributes": {
-            "path": "extras;m2repository;com;android;support;constraint;constraint-layout-solver;1.0.2"
-          }
-        }
-      },
-      "displayName": "ConstraintLayout for Android 1.0.2",
-      "last-available-day": 19823,
-      "license": "android-sdk-license",
-      "name": "extras-m2repository-com-android-support-constraint-constraint-layout-1.0.2",
-      "path": "extras/m2repository/com/android/support/constraint/constraint-layout/1.0.2",
-      "revision": "1",
-      "revision-details": {
-        "major:0": "1"
-      },
-      "type-details": {
-        "element-attributes": {
-          "xsi:type": "ns8:mavenType"
-        },
-        "vendor:0": {
-          "display:1": "Android",
-          "id:0": "android"
-        }
-      }
     }
   },
   "images": {
@@ -2959,7 +2329,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-10-default-armeabi-v7a",
           "path": "system-images/android-10/default/armeabi-v7a",
@@ -3003,7 +2373,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-10-default-x86",
           "path": "system-images/android-10/default/x86",
@@ -3049,7 +2419,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-armeabi-v7a",
           "path": "system-images/android-10/google_apis/armeabi-v7a",
@@ -3101,7 +2471,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-x86",
           "path": "system-images/android-10/google_apis/x86",
@@ -3150,7 +2520,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-14-default-armeabi-v7a",
           "path": "system-images/android-14/default/armeabi-v7a",
@@ -3198,7 +2568,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-15-default-armeabi-v7a",
           "path": "system-images/android-15/default/armeabi-v7a",
@@ -3242,7 +2612,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-15-default-x86",
           "path": "system-images/android-15/default/x86",
@@ -3288,7 +2658,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-armeabi-v7a",
           "path": "system-images/android-15/google_apis/armeabi-v7a",
@@ -3340,7 +2710,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-x86",
           "path": "system-images/android-15/google_apis/x86",
@@ -3396,7 +2766,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-16-default-armeabi-v7a",
           "path": "system-images/android-16/default/armeabi-v7a",
@@ -3433,7 +2803,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "mips-android-sysimage-license",
           "name": "system-image-16-default-mips",
           "path": "system-images/android-16/default/mips",
@@ -3477,7 +2847,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-16-default-x86",
           "path": "system-images/android-16/default/x86",
@@ -3523,7 +2893,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-armeabi-v7a",
           "path": "system-images/android-16/google_apis/armeabi-v7a",
@@ -3575,7 +2945,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-x86",
           "path": "system-images/android-16/google_apis/x86",
@@ -3631,7 +3001,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-17-default-armeabi-v7a",
           "path": "system-images/android-17/default/armeabi-v7a",
@@ -3668,7 +3038,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "mips-android-sysimage-license",
           "name": "system-image-17-default-mips",
           "path": "system-images/android-17/default/mips",
@@ -3712,7 +3082,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-17-default-x86",
           "path": "system-images/android-17/default/x86",
@@ -3766,7 +3136,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-armeabi-v7a",
           "path": "system-images/android-17/google_apis/armeabi-v7a",
@@ -3818,7 +3188,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-x86",
           "path": "system-images/android-17/google_apis/x86",
@@ -3874,7 +3244,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-18-default-armeabi-v7a",
           "path": "system-images/android-18/default/armeabi-v7a",
@@ -3918,7 +3288,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-18-default-x86",
           "path": "system-images/android-18/default/x86",
@@ -3964,7 +3334,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-armeabi-v7a",
           "path": "system-images/android-18/google_apis/armeabi-v7a",
@@ -4016,7 +3386,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-x86",
           "path": "system-images/android-18/google_apis/x86",
@@ -4072,7 +3442,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-19-default-armeabi-v7a",
           "path": "system-images/android-19/default/armeabi-v7a",
@@ -4116,7 +3486,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-19-default-x86",
           "path": "system-images/android-19/default/x86",
@@ -4162,7 +3532,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-armeabi-v7a",
           "path": "system-images/android-19/google_apis/armeabi-v7a",
@@ -4214,7 +3584,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-x86",
           "path": "system-images/android-19/google_apis/x86",
@@ -4263,7 +3633,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-armeabi-v7a",
           "path": "system-images/android-21/android-tv/armeabi-v7a",
@@ -4300,7 +3670,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-x86",
           "path": "system-images/android-21/android-tv/x86",
@@ -4339,7 +3709,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-21-default-arm64-v8a",
           "path": "system-images/android-21/default/arm64-v8a",
@@ -4383,7 +3753,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-21-default-armeabi-v7a",
           "path": "system-images/android-21/default/armeabi-v7a",
@@ -4427,7 +3797,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86",
           "path": "system-images/android-21/default/x86",
@@ -4471,7 +3841,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86_64",
           "path": "system-images/android-21/default/x86_64",
@@ -4510,7 +3880,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-arm64-v8a",
           "path": "system-images/android-21/google_apis/arm64-v8a",
@@ -4562,7 +3932,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-armeabi-v7a",
           "path": "system-images/android-21/google_apis/armeabi-v7a",
@@ -4614,7 +3984,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86",
           "path": "system-images/android-21/google_apis/x86",
@@ -4666,7 +4036,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86_64",
           "path": "system-images/android-21/google_apis/x86_64",
@@ -4715,7 +4085,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-22-android-tv-x86",
           "path": "system-images/android-22/android-tv/x86",
@@ -4754,7 +4124,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-22-default-arm64-v8a",
           "path": "system-images/android-22/default/arm64-v8a",
@@ -4798,7 +4168,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-22-default-armeabi-v7a",
           "path": "system-images/android-22/default/armeabi-v7a",
@@ -4842,7 +4212,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86",
           "path": "system-images/android-22/default/x86",
@@ -4886,7 +4256,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86_64",
           "path": "system-images/android-22/default/x86_64",
@@ -4925,7 +4295,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-arm64-v8a",
           "path": "system-images/android-22/google_apis/arm64-v8a",
@@ -4977,7 +4347,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-armeabi-v7a",
           "path": "system-images/android-22/google_apis/armeabi-v7a",
@@ -5029,7 +4399,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86",
           "path": "system-images/android-22/google_apis/x86",
@@ -5081,7 +4451,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86_64",
           "path": "system-images/android-22/google_apis/x86_64",
@@ -5130,7 +4500,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-armeabi-v7a",
           "path": "system-images/android-23/android-tv/armeabi-v7a",
@@ -5174,7 +4544,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-x86",
           "path": "system-images/android-23/android-tv/x86",
@@ -5213,7 +4583,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-23-default-arm64-v8a",
           "path": "system-images/android-23/default/arm64-v8a",
@@ -5257,7 +4627,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-23-default-armeabi-v7a",
           "path": "system-images/android-23/default/armeabi-v7a",
@@ -5301,7 +4671,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86",
           "path": "system-images/android-23/default/x86",
@@ -5345,7 +4715,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86_64",
           "path": "system-images/android-23/default/x86_64",
@@ -5384,7 +4754,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-arm64-v8a",
           "path": "system-images/android-23/google_apis/arm64-v8a",
@@ -5436,7 +4806,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-armeabi-v7a",
           "path": "system-images/android-23/google_apis/armeabi-v7a",
@@ -5488,7 +4858,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86",
           "path": "system-images/android-23/google_apis/x86",
@@ -5540,7 +4910,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86_64",
           "path": "system-images/android-23/google_apis/x86_64",
@@ -5596,7 +4966,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-24-android-tv-x86",
           "path": "system-images/android-24/android-tv/x86",
@@ -5635,7 +5005,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-24-default-arm64-v8a",
           "path": "system-images/android-24/default/arm64-v8a",
@@ -5679,7 +5049,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-24-default-armeabi-v7a",
           "path": "system-images/android-24/default/armeabi-v7a",
@@ -5723,7 +5093,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86",
           "path": "system-images/android-24/default/x86",
@@ -5767,7 +5137,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86_64",
           "path": "system-images/android-24/default/x86_64",
@@ -5813,7 +5183,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-arm64-v8a",
           "path": "system-images/android-24/google_apis/arm64-v8a",
@@ -5865,7 +5235,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86",
           "path": "system-images/android-24/google_apis/x86",
@@ -5917,7 +5287,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86_64",
           "path": "system-images/android-24/google_apis/x86_64",
@@ -5971,7 +5341,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis_playstore-x86",
           "path": "system-images/android-24/google_apis_playstore/x86",
@@ -6027,7 +5397,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-25-android-tv-x86",
           "path": "system-images/android-25/android-tv/x86",
@@ -6073,7 +5443,7 @@
             }
           },
           "displayName": "Android Wear ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-armeabi-v7a",
           "path": "system-images/android-25/android-wear/armeabi-v7a",
@@ -6117,7 +5487,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-x86",
           "path": "system-images/android-25/android-wear/x86",
@@ -6156,7 +5526,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-25-default-arm64-v8a",
           "path": "system-images/android-25/default/arm64-v8a",
@@ -6200,7 +5570,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86",
           "path": "system-images/android-25/default/x86",
@@ -6244,7 +5614,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86_64",
           "path": "system-images/android-25/default/x86_64",
@@ -6283,7 +5653,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-arm64-v8a",
           "path": "system-images/android-25/google_apis/arm64-v8a",
@@ -6335,7 +5705,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-armeabi-v7a",
           "path": "system-images/android-25/google_apis/armeabi-v7a",
@@ -6387,7 +5757,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86",
           "path": "system-images/android-25/google_apis/x86",
@@ -6439,7 +5809,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86_64",
           "path": "system-images/android-25/google_apis/x86_64",
@@ -6493,7 +5863,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis_playstore-x86",
           "path": "system-images/android-25/google_apis_playstore/x86",
@@ -6564,7 +5934,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-android-tv-x86",
           "path": "system-images/android-26/android-tv/x86",
@@ -6610,7 +5980,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-26-android-wear-x86",
           "path": "system-images/android-26/android-wear/x86",
@@ -6661,7 +6031,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-26-default-arm64-v8a",
           "path": "system-images/android-26/default/arm64-v8a",
@@ -6705,7 +6075,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86",
           "path": "system-images/android-26/default/x86",
@@ -6749,7 +6119,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86_64",
           "path": "system-images/android-26/default/x86_64",
@@ -6800,7 +6170,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-arm64-v8a",
           "path": "system-images/android-26/google_apis/arm64-v8a",
@@ -6867,7 +6237,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86",
           "path": "system-images/android-26/google_apis/x86",
@@ -6934,7 +6304,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86_64",
           "path": "system-images/android-26/google_apis/x86_64",
@@ -7003,7 +6373,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-google_apis_playstore-x86",
           "path": "system-images/android-26/google_apis_playstore/x86",
@@ -7059,7 +6429,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-27-android-tv-x86",
           "path": "system-images/android-27/android-tv/x86",
@@ -7110,7 +6480,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-27-default-arm64-v8a",
           "path": "system-images/android-27/default/arm64-v8a",
@@ -7154,7 +6524,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86",
           "path": "system-images/android-27/default/x86",
@@ -7198,7 +6568,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86_64",
           "path": "system-images/android-27/default/x86_64",
@@ -7249,7 +6619,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-arm64-v8a",
           "path": "system-images/android-27/google_apis/arm64-v8a",
@@ -7316,7 +6686,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-x86",
           "path": "system-images/android-27/google_apis/x86",
@@ -7385,7 +6755,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis_playstore-x86",
           "path": "system-images/android-27/google_apis_playstore/x86",
@@ -7446,7 +6816,7 @@
             }
           },
           "displayName": "Automotive Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-28-android-automotive-playstore-x86",
           "path": "system-images/android-28/android-automotive-playstore/x86",
@@ -7491,7 +6861,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-android-tv-x86",
           "path": "system-images/android-28/android-tv/x86",
@@ -7537,7 +6907,7 @@
             }
           },
           "displayName": "Wear OS Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-28-android-wear-x86",
           "path": "system-images/android-28/android-wear/x86",
@@ -7588,7 +6958,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-28-default-arm64-v8a",
           "path": "system-images/android-28/default/arm64-v8a",
@@ -7625,7 +6995,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86",
           "path": "system-images/android-28/default/x86",
@@ -7662,7 +7032,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86_64",
           "path": "system-images/android-28/default/x86_64",
@@ -7713,7 +7083,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-arm64-v8a",
           "path": "system-images/android-28/google_apis/arm64-v8a",
@@ -7780,7 +7150,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis-x86",
           "path": "system-images/android-28/google_apis/x86",
@@ -7847,7 +7217,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-x86_64",
           "path": "system-images/android-28/google_apis/x86_64",
@@ -7906,7 +7276,7 @@
             }
           },
           "displayName": "Google ARM64-V8a Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-28/google_apis_playstore/arm64-v8a",
@@ -7973,7 +7343,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86",
           "path": "system-images/android-28/google_apis_playstore/x86",
@@ -8040,7 +7410,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86_64",
           "path": "system-images/android-28/google_apis_playstore/x86_64",
@@ -8101,7 +7471,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-29-android-automotive-playstore-x86",
           "path": "system-images/android-29/android-automotive-playstore/x86",
@@ -8161,7 +7531,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-29-android-tv-x86",
           "path": "system-images/android-29/android-tv/x86",
@@ -8200,7 +7570,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-29-default-arm64-v8a",
           "path": "system-images/android-29/default/arm64-v8a",
@@ -8263,7 +7633,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86",
           "path": "system-images/android-29/default/x86",
@@ -8326,7 +7696,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86_64",
           "path": "system-images/android-29/default/x86_64",
@@ -8377,7 +7747,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis-arm64-v8a",
           "path": "system-images/android-29/google_apis/arm64-v8a",
@@ -8434,7 +7804,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86",
           "path": "system-images/android-29/google_apis/x86",
@@ -8491,7 +7861,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86_64",
           "path": "system-images/android-29/google_apis/x86_64",
@@ -8550,7 +7920,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-29/google_apis_playstore/arm64-v8a",
@@ -8631,7 +8001,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86",
           "path": "system-images/android-29/google_apis_playstore/x86",
@@ -8712,7 +8082,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86_64",
           "path": "system-images/android-29/google_apis_playstore/x86_64",
@@ -8773,7 +8143,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-30-android-automotive-playstore-x86_64",
           "path": "system-images/android-30/android-automotive-playstore/x86_64",
@@ -8833,7 +8203,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-android-tv-x86",
           "path": "system-images/android-30/android-tv/x86",
@@ -8879,7 +8249,7 @@
             }
           },
           "displayName": "China version of Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-arm64-v8a",
           "path": "system-images/android-30/android-wear-cn/arm64-v8a",
@@ -8923,7 +8293,7 @@
             }
           },
           "displayName": "China version of Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-x86",
           "path": "system-images/android-30/android-wear-cn/x86",
@@ -8962,7 +8332,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-30-default-arm64-v8a",
           "path": "system-images/android-30/default/arm64-v8a",
@@ -9011,7 +8381,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-30-default-x86_64",
           "path": "system-images/android-30/default/x86_64",
@@ -9062,7 +8432,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis-arm64-v8a",
           "path": "system-images/android-30/google_apis/arm64-v8a",
@@ -9129,7 +8499,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86",
           "path": "system-images/android-30/google_apis/x86",
@@ -9196,7 +8566,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86_64",
           "path": "system-images/android-30/google_apis/x86_64",
@@ -9262,7 +8632,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-30/google_apis_playstore/arm64-v8a",
@@ -9343,7 +8713,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis_playstore-x86",
           "path": "system-images/android-30/google_apis_playstore/x86",
@@ -9424,7 +8794,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-x86_64",
           "path": "system-images/android-30/google_apis_playstore/x86_64",
@@ -9495,7 +8865,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-arm64-v8a",
           "path": "system-images/android-31/android-tv/arm64-v8a",
@@ -9554,7 +8924,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-x86",
           "path": "system-images/android-31/android-tv/x86",
@@ -9605,7 +8975,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-31-default-arm64-v8a",
           "path": "system-images/android-31/default/arm64-v8a",
@@ -9654,7 +9024,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-31-default-x86_64",
           "path": "system-images/android-31/default/x86_64",
@@ -9715,7 +9085,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis-arm64-v8a",
           "path": "system-images/android-31/google_apis/arm64-v8a",
@@ -9782,7 +9152,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-31-google_apis-x86_64",
           "path": "system-images/android-31/google_apis/x86_64",
@@ -9858,7 +9228,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-31/google_apis_playstore/arm64-v8a",
@@ -9925,7 +9295,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-x86_64",
           "path": "system-images/android-31/google_apis_playstore/x86_64",
@@ -9986,7 +9356,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-32/android-automotive-playstore/arm64-v8a",
@@ -10039,7 +9409,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-x86_64",
           "path": "system-images/android-32/android-automotive-playstore/x86_64",
@@ -10094,7 +9464,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-32-default-arm64-v8a",
           "path": "system-images/android-32/default/arm64-v8a",
@@ -10143,7 +9513,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-32-default-x86_64",
           "path": "system-images/android-32/default/x86_64",
@@ -10204,7 +9574,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis-arm64-v8a",
           "path": "system-images/android-32/google_apis/arm64-v8a",
@@ -10271,7 +9641,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis-x86_64",
           "path": "system-images/android-32/google_apis/x86_64",
@@ -10347,7 +9717,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-32/google_apis_playstore/arm64-v8a",
@@ -10428,7 +9798,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis_playstore-x86_64",
           "path": "system-images/android-32/google_apis_playstore/x86_64",
@@ -10489,7 +9859,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-arm64-v8a",
           "path": "system-images/android-33/android-automotive/arm64-v8a",
@@ -10542,7 +9912,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-x86_64",
           "path": "system-images/android-33/android-automotive/x86_64",
@@ -10607,7 +9977,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-arm64-v8a",
           "path": "system-images/android-33/android-tv/arm64-v8a",
@@ -10666,7 +10036,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-x86",
           "path": "system-images/android-33/android-tv/x86",
@@ -10712,7 +10082,7 @@
             }
           },
           "displayName": "Wear OS 4 ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-arm64-v8a",
           "path": "system-images/android-33/android-wear/arm64-v8a",
@@ -10756,7 +10126,7 @@
             }
           },
           "displayName": "Wear OS 4 Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-x86_64",
           "path": "system-images/android-33/android-wear/x86_64",
@@ -10807,7 +10177,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-33-default-arm64-v8a",
           "path": "system-images/android-33/default/arm64-v8a",
@@ -10856,7 +10226,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-33-default-x86_64",
           "path": "system-images/android-33/default/x86_64",
@@ -10917,7 +10287,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis-arm64-v8a",
           "path": "system-images/android-33/google_apis/arm64-v8a",
@@ -10984,7 +10354,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis-x86_64",
           "path": "system-images/android-33/google_apis/x86_64",
@@ -11053,7 +10423,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33/google_apis_playstore/arm64-v8a",
@@ -11120,7 +10490,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis_playstore-x86_64",
           "path": "system-images/android-33/google_apis_playstore/x86_64",
@@ -11195,7 +10565,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33-ext4/google_apis_playstore/arm64-v8a",
@@ -11244,7 +10614,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-33x-google_apis_playstore-x86_64",
           "path": "system-images/android-33-ext4/google_apis_playstore/x86_64",
@@ -11307,7 +10677,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-arm64-v8a",
           "path": "system-images/android-34/android-tv/arm64-v8a",
@@ -11367,7 +10737,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-x86",
           "path": "system-images/android-34/android-tv/x86",
@@ -11407,7 +10777,7 @@
             }
           ],
           "displayName": "Wear OS 5 ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-arm64-v8a",
           "path": "system-images/android-34/android-wear/arm64-v8a",
@@ -11444,7 +10814,7 @@
             }
           ],
           "displayName": "Wear OS 5 Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-x86_64",
           "path": "system-images/android-34/android-wear/x86_64",
@@ -11495,7 +10865,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-34-default-arm64-v8a",
           "path": "system-images/android-34/default/arm64-v8a",
@@ -11544,7 +10914,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-34-default-x86_64",
           "path": "system-images/android-34/default/x86_64",
@@ -11605,7 +10975,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis-arm64-v8a",
           "path": "system-images/android-34/google_apis/arm64-v8a",
@@ -11673,7 +11043,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis-x86_64",
           "path": "system-images/android-34/google_apis/x86_64",
@@ -11743,7 +11113,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34/google_apis_playstore/arm64-v8a",
@@ -11812,7 +11182,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis_playstore-x86_64",
           "path": "system-images/android-34/google_apis_playstore/x86_64",
@@ -11875,7 +11245,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive/arm64-v8a",
@@ -11928,7 +11298,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-x86_64",
           "path": "system-images/android-34-ext9/android-automotive/x86_64",
@@ -11997,7 +11367,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34-ext12/google_apis_playstore/arm64-v8a",
@@ -12046,7 +11416,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-34x-google_apis_playstore-x86_64",
           "path": "system-images/android-34-ext12/google_apis_playstore/x86_64",
@@ -12087,7 +11457,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-arm64-v8a",
           "path": "system-images/android-35/android-wear/arm64-v8a",
@@ -12119,7 +11489,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-x86_64",
           "path": "system-images/android-35/android-wear/x86_64",
@@ -12165,7 +11535,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-35-default-arm64-v8a",
           "path": "system-images/android-35/default/arm64-v8a",
@@ -12210,7 +11580,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-35-default-x86_64",
           "path": "system-images/android-35/default/x86_64",
@@ -12257,7 +11627,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis-arm64-v8a",
           "path": "system-images/android-35/google_apis/arm64-v8a",
@@ -12315,7 +11685,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis-x86_64",
           "path": "system-images/android-35/google_apis/x86_64",
@@ -12375,7 +11745,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore/arm64-v8a",
@@ -12433,7 +11803,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore-x86_64",
           "path": "system-images/android-35/google_apis_playstore/x86_64",
@@ -12493,7 +11863,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-page_size_16kb-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore_ps16k/arm64-v8a",
@@ -12555,7 +11925,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-35-page_size_16kb-x86_64",
           "path": "system-images/android-35/google_apis_playstore_ps16k/x86_64",
@@ -12621,7 +11991,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-arm64-v8a",
           "path": "system-images/android-35-ext15/android-automotive/arm64-v8a",
@@ -12674,7 +12044,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-x86_64",
           "path": "system-images/android-35-ext15/android-automotive/x86_64",
@@ -12717,7 +12087,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-arm64-v8a",
           "path": "system-images/android-35-ext15/android-wear/arm64-v8a",
@@ -12750,7 +12120,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-x86_64",
           "path": "system-images/android-35-ext15/android-wear/x86_64",
@@ -12797,7 +12167,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis/arm64-v8a",
@@ -12846,7 +12216,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis-x86_64",
           "path": "system-images/android-35-ext15/google_apis/x86_64",
@@ -12897,7 +12267,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis_playstore/arm64-v8a",
@@ -12946,7 +12316,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis_playstore-x86_64",
           "path": "system-images/android-35-ext15/google_apis_playstore/x86_64",
@@ -12999,7 +12369,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-arm64-v8a",
           "path": "system-images/android-36/android-tv/arm64-v8a",
@@ -13044,7 +12414,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-x86",
           "path": "system-images/android-36/android-tv/x86",
@@ -13079,7 +12449,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-arm64-v8a",
           "path": "system-images/android-36/android-wear-signed/arm64-v8a",
@@ -13112,7 +12482,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-x86_64",
           "path": "system-images/android-36/android-wear-signed/x86_64",
@@ -13159,7 +12529,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36-default-arm64-v8a",
           "path": "system-images/android-36/default/arm64-v8a",
@@ -13204,7 +12574,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36-default-x86_64",
           "path": "system-images/android-36/default/x86_64",
@@ -13251,7 +12621,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis-arm64-v8a",
           "path": "system-images/android-36/google_apis/arm64-v8a",
@@ -13300,7 +12670,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis-x86_64",
           "path": "system-images/android-36/google_apis/x86_64",
@@ -13351,7 +12721,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore/arm64-v8a",
@@ -13400,7 +12770,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_playstore-x86_64",
           "path": "system-images/android-36/google_apis_playstore/x86_64",
@@ -13451,7 +12821,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-page_size_16kb-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore_ps16k/arm64-v8a",
@@ -13504,7 +12874,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36-page_size_16kb-x86_64",
           "path": "system-images/android-36/google_apis_playstore_ps16k/x86_64",
@@ -13549,7 +12919,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-arm64-v8a",
           "path": "system-images/android-36.1/android-wear-signed/arm64-v8a",
@@ -13582,7 +12952,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-x86_64",
           "path": "system-images/android-36.1/android-wear-signed/x86_64",
@@ -13629,7 +12999,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_ps16k/arm64-v8a",
@@ -13687,7 +13057,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis-x86_64",
           "path": "system-images/android-36.1/google_apis_ps16k/x86_64",
@@ -13747,7 +13117,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/arm64-v8a",
@@ -13805,7 +13175,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_playstore-x86_64",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/x86_64",
@@ -13975,7 +13345,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis/arm64-v8a",
@@ -14024,7 +13394,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis-x86_64",
           "path": "system-images/android-36-ext19/google_apis/x86_64",
@@ -14075,7 +13445,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis_playstore/arm64-v8a",
@@ -14124,7 +13494,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis_playstore-x86_64",
           "path": "system-images/android-36-ext19/google_apis_playstore/x86_64",
@@ -14159,9 +13529,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "04ed7e1ab0cde1397365cc44b711686797e14d29",
-              "size": 2106860933,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.0_r03.zip"
+              "sha1": "ab0e60335152d75d3fabaaa23438190d0a66be51",
+              "size": 2201073607,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.0_r04.zip"
             }
           ],
           "dependencies": {
@@ -14177,13 +13547,13 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_ps16k/arm64-v8a",
           "revision": "37.0-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "4"
           },
           "type-details": {
             "abi:7": "arm64-v8a",
@@ -14216,9 +13586,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "b89a6686f9a9e9942d596bed45d422cbccb70c98",
-              "size": 2097719373,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.0_r03.zip"
+              "sha1": "d8754fe51083e036070dc7b58c1f297e244deff1",
+              "size": 2181070454,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.0_r04.zip"
             }
           ],
           "dependencies": {
@@ -14234,13 +13604,13 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis-x86_64",
           "path": "system-images/android-37.0/google_apis_ps16k/x86_64",
           "revision": "37.0-google_apis-x86_64",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "4"
           },
           "type-details": {
             "abi:7": "x86_64",
@@ -14275,9 +13645,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "af41f56168a8a0f8a8018b2afd9423b2f1303d35",
-              "size": 2221330318,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.0_r03.zip"
+              "sha1": "d7756dd1e4e2d93b774be1624cf73037d0259d7d",
+              "size": 2319010289,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.0_r04.zip"
             }
           ],
           "dependencies": {
@@ -14293,13 +13663,13 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "37.0-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "4"
           },
           "type-details": {
             "abi:7": "arm64-v8a",
@@ -14332,9 +13702,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "f3f64bbefb58a681614f61de5a752795eff74b95",
-              "size": 2225510754,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.0_r03.zip"
+              "sha1": "e187789f6e20c728636bc99fa0b384c6965bf17a",
+              "size": 2322377552,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.0_r04.zip"
             }
           ],
           "dependencies": {
@@ -14350,13 +13720,13 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_playstore-x86_64",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/x86_64",
           "revision": "37.0-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "4"
           },
           "type-details": {
             "abi:7": "x86_64",
@@ -14411,7 +13781,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-Baklava-google_apis-arm64-v8a",
           "path": "system-images/android-36.0-Baklava/google_apis/arm64-v8a",
@@ -14461,7 +13831,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-Baklava-google_apis-x86_64",
           "path": "system-images/android-36.0-Baklava/google_apis/x86_64",
@@ -14513,7 +13883,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-Baklava-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36.0-Baklava/google_apis_playstore/arm64-v8a",
@@ -14563,7 +13933,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-Baklava-google_apis_playstore-x86_64",
           "path": "system-images/android-36.0-Baklava/google_apis_playstore/x86_64",
@@ -14615,7 +13985,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-Baklava-page_size_16kb-arm64-v8a",
           "path": "system-images/android-36.0-Baklava/google_apis_playstore_ps16k/arm64-v8a",
@@ -14669,7 +14039,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-Baklava-page_size_16kb-x86_64",
           "path": "system-images/android-36.0-Baklava/google_apis_playstore_ps16k/x86_64",
@@ -14727,24 +14097,24 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis-arm64-v8a",
           "path": "system-images/android-CANARY/google_apis_ps16k/arm64-v8a",
           "revision": "CANARY-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "10"
+            "major:0": "11"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
             "abi:8": "arm64-v8a",
-            "api-level:0": "36.1",
+            "api-level:0": "37.0",
             "base-extension:3": "true",
             "codename:1": "CANARY",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "21",
+            "extension-level:2": "22",
             "tag:4": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
@@ -14790,24 +14160,24 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis-x86_64",
           "path": "system-images/android-CANARY/google_apis_ps16k/x86_64",
           "revision": "CANARY-google_apis-x86_64",
           "revision-details": {
-            "major:0": "10"
+            "major:0": "11"
           },
           "type-details": {
             "abi:6": "x86_64",
             "abi:8": "x86_64",
-            "api-level:0": "36.1",
+            "api-level:0": "37.0",
             "base-extension:3": "true",
             "codename:1": "CANARY",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "21",
+            "extension-level:2": "22",
             "tag:4": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
@@ -14855,24 +14225,24 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-CANARY/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "CANARY-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "10"
+            "major:0": "11"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
             "abi:8": "arm64-v8a",
-            "api-level:0": "36.1",
+            "api-level:0": "37.0",
             "base-extension:3": "true",
             "codename:1": "CANARY",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "21",
+            "extension-level:2": "22",
             "tag:4": {
               "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
@@ -14918,24 +14288,24 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis_playstore-x86_64",
           "path": "system-images/android-CANARY/google_apis_playstore_ps16k/x86_64",
           "revision": "CANARY-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "10"
+            "major:0": "11"
           },
           "type-details": {
             "abi:6": "x86_64",
             "abi:8": "x86_64",
-            "api-level:0": "36.1",
+            "api-level:0": "37.0",
             "base-extension:3": "true",
             "codename:1": "CANARY",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "21",
+            "extension-level:2": "22",
             "tag:4": {
               "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
@@ -14983,7 +14353,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-page_size_16kb-arm64-v8a",
           "path": "system-images/android-36.0-CANARY/google_apis_playstore_ps16k/arm64-v8a",
@@ -15037,7 +14407,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-preview-license",
           "name": "system-image-CANARY-page_size_16kb-x86_64",
           "path": "system-images/android-36.0-CANARY/google_apis_playstore_ps16k/x86_64",
@@ -15077,9 +14447,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "f86850ed7f5f6f8833ead78c6eec75eeb23ddea4",
-              "size": 2083840044,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-CinnamonBun_r02.zip"
+              "sha1": "6cb74af3f08d97d1474be7189c78d126e5651b04",
+              "size": 2202341861,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-CinnamonBun_r01.zip"
             }
           ],
           "dependencies": {
@@ -15095,23 +14465,23 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis-arm64-v8a",
           "path": "system-images/android-CinnamonBun/google_apis_ps16k/arm64-v8a",
           "revision": "CinnamonBun-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "2"
+            "major:0": "1"
           },
           "type-details": {
             "abi:8": "arm64-v8a",
-            "api-level:0": "36.1",
+            "api-level:0": "37.0",
             "base-extension:3": "true",
             "codename:1": "CinnamonBun",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "21",
+            "extension-level:2": "22",
             "tag:4": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
@@ -15135,9 +14505,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "99f81267df3c5c0d978609a5b2b286034bd93d3e",
-              "size": 2073828390,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-CinnamonBun_r02.zip"
+              "sha1": "8e91601915fc96eec2cf5c6289aab9e4f7bc689a",
+              "size": 2182107073,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-CinnamonBun_r01.zip"
             }
           ],
           "dependencies": {
@@ -15153,23 +14523,23 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis-x86_64",
           "path": "system-images/android-CinnamonBun/google_apis_ps16k/x86_64",
           "revision": "CinnamonBun-google_apis-x86_64",
           "revision-details": {
-            "major:0": "2"
+            "major:0": "1"
           },
           "type-details": {
             "abi:8": "x86_64",
-            "api-level:0": "36.1",
+            "api-level:0": "37.0",
             "base-extension:3": "true",
             "codename:1": "CinnamonBun",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "21",
+            "extension-level:2": "22",
             "tag:4": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
@@ -15195,9 +14565,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "ba064e28780a5a156a85116d741234eac4e7bb37",
-              "size": 2171953354,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-CinnamonBun_r02.zip"
+              "sha1": "616bfdbcfe269f9d87335248e94ca0d7a6907c1a",
+              "size": 2319960319,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-CinnamonBun_r01.zip"
             }
           ],
           "dependencies": {
@@ -15213,23 +14583,23 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-CinnamonBun/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "CinnamonBun-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "2"
+            "major:0": "1"
           },
           "type-details": {
             "abi:8": "arm64-v8a",
-            "api-level:0": "36.1",
+            "api-level:0": "37.0",
             "base-extension:3": "true",
             "codename:1": "CinnamonBun",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "21",
+            "extension-level:2": "22",
             "tag:4": {
               "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
@@ -15253,9 +14623,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "dc918be7e86d342ed7e3e174bbb62223ac8a06a9",
-              "size": 2173131758,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-CinnamonBun_r02.zip"
+              "sha1": "2085a225d35c8e2d1d1ec72253effc99bd059936",
+              "size": 2323444922,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-CinnamonBun_r01.zip"
             }
           ],
           "dependencies": {
@@ -15271,23 +14641,23 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20552,
+          "last-available-day": 20569,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis_playstore-x86_64",
           "path": "system-images/android-CinnamonBun/google_apis_playstore_ps16k/x86_64",
           "revision": "CinnamonBun-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "2"
+            "major:0": "1"
           },
           "type-details": {
             "abi:8": "x86_64",
-            "api-level:0": "36.1",
+            "api-level:0": "37.0",
             "base-extension:3": "true",
             "codename:1": "CinnamonBun",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "21",
+            "extension-level:2": "22",
             "tag:4": {
               "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
@@ -15883,7 +15253,7 @@
     "build-tools": "37.0.0",
     "cmake": "4.1.2",
     "cmdline-tools": "20.0",
-    "emulator": "36.5.10",
+    "emulator": "36.5.11",
     "ndk": "29.0.14206865",
     "ndk-bundle": "22.1.7171670",
     "platform-tools": "37.0.0",
@@ -15891,7 +15261,7 @@
     "skiaparser": "8",
     "sources": "37.0",
     "tools": "26.1.1",
-    "fingerprint": "7fb1f87547f5d4c6"
+    "fingerprint": "46e2779744ab55bb"
   },
   "licenses": {
     "android-googletv-license": [
@@ -15959,7 +15329,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 17",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16008,7 +15378,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16057,7 +15427,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16106,7 +15476,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16155,7 +15525,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16204,7 +15574,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16253,7 +15623,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16302,7 +15672,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16351,7 +15721,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/19.1.0",
@@ -16399,7 +15769,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 20",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/20.0.0",
@@ -16447,7 +15817,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16496,7 +15866,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16545,7 +15915,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16594,7 +15964,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16643,7 +16013,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16692,7 +16062,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/21.1.2",
@@ -16740,7 +16110,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16789,7 +16159,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/22.0.1",
@@ -16837,7 +16207,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16886,7 +16256,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.1",
@@ -16934,7 +16304,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.2",
@@ -16982,7 +16352,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.3",
@@ -17030,7 +16400,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.0",
@@ -17078,7 +16448,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.1",
@@ -17126,7 +16496,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.2",
@@ -17174,7 +16544,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.3",
@@ -17222,7 +16592,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.0",
@@ -17270,7 +16640,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.1",
@@ -17318,7 +16688,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.2",
@@ -17366,7 +16736,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.3",
@@ -17414,7 +16784,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.0",
@@ -17462,7 +16832,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.1",
@@ -17510,7 +16880,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.2",
@@ -17558,7 +16928,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.3",
@@ -17606,7 +16976,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.0",
@@ -17654,7 +17024,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.1",
@@ -17702,7 +17072,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.2",
@@ -17750,7 +17120,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.3",
@@ -17798,7 +17168,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.0",
@@ -17846,7 +17216,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17896,7 +17266,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -17946,7 +17316,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.1",
@@ -17994,7 +17364,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.2",
@@ -18042,7 +17412,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.3",
@@ -18090,7 +17460,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.0",
@@ -18138,7 +17508,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -18188,7 +17558,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -18238,7 +17608,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -18288,7 +17658,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.1",
@@ -18336,7 +17706,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.2",
@@ -18384,7 +17754,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.3",
@@ -18432,7 +17802,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.0",
@@ -18480,7 +17850,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.1",
@@ -18528,7 +17898,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.2",
@@ -18576,7 +17946,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.3",
@@ -18617,7 +17987,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 31",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/31.0.0",
@@ -18658,7 +18028,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/32.0.0",
@@ -18699,7 +18069,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32.1-rc1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/32.1.0-rc1",
@@ -18741,7 +18111,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.0",
@@ -18782,7 +18152,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.1",
@@ -18823,7 +18193,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.2",
@@ -18864,7 +18234,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.3",
@@ -18905,7 +18275,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0",
@@ -18946,7 +18316,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc1",
@@ -18988,7 +18358,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc2",
@@ -19030,7 +18400,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc3",
@@ -19072,7 +18442,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0",
@@ -19113,7 +18483,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc1",
@@ -19155,7 +18525,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc2",
@@ -19197,7 +18567,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc3",
@@ -19239,7 +18609,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc4",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc4",
@@ -19281,7 +18651,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35.0.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.1",
@@ -19322,7 +18692,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0",
@@ -19363,7 +18733,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc1",
@@ -19405,7 +18775,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc3",
@@ -19447,7 +18817,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc4",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc4",
@@ -19489,7 +18859,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc5",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc5",
@@ -19531,7 +18901,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0",
@@ -19572,7 +18942,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1-rc1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0-rc1",
@@ -19614,7 +18984,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0",
@@ -19655,7 +19025,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc1",
@@ -19697,7 +19067,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc2",
@@ -19748,7 +19118,7 @@
           }
         ],
         "displayName": "CMake 3.10.2.4988404",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.10.2.4988404",
@@ -19789,7 +19159,7 @@
           }
         ],
         "displayName": "CMake 3.18.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.18.1",
@@ -19830,7 +19200,7 @@
           }
         ],
         "displayName": "CMake 3.22.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.22.1",
@@ -19871,7 +19241,7 @@
           }
         ],
         "displayName": "CMake 3.30.3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.3",
@@ -19912,7 +19282,7 @@
           }
         ],
         "displayName": "CMake 3.30.4",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.4",
@@ -19953,7 +19323,7 @@
           }
         ],
         "displayName": "CMake 3.30.5",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.5",
@@ -19994,7 +19364,7 @@
           }
         ],
         "displayName": "CMake 3.31.0",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.0",
@@ -20035,7 +19405,7 @@
           }
         ],
         "displayName": "CMake 3.31.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.1",
@@ -20076,7 +19446,7 @@
           }
         ],
         "displayName": "CMake 3.31.4",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.4",
@@ -20117,7 +19487,7 @@
           }
         ],
         "displayName": "CMake 3.31.5",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.5",
@@ -20158,7 +19528,7 @@
           }
         ],
         "displayName": "CMake 3.31.6",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.6",
@@ -20206,7 +19576,7 @@
           }
         ],
         "displayName": "CMake 3.6.4111459",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.6.4111459",
@@ -20247,7 +19617,7 @@
           }
         ],
         "displayName": "CMake 4.0.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.2",
@@ -20288,7 +19658,7 @@
           }
         ],
         "displayName": "CMake 4.0.3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.3",
@@ -20329,7 +19699,7 @@
           }
         ],
         "displayName": "CMake 4.1.0",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.0",
@@ -20370,7 +19740,7 @@
           }
         ],
         "displayName": "CMake 4.1.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.1",
@@ -20411,7 +19781,7 @@
           }
         ],
         "displayName": "CMake 4.1.2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.2",
@@ -20454,7 +19824,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/1.0",
@@ -20494,7 +19864,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/10.0",
@@ -20534,7 +19904,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/11.0",
@@ -20574,7 +19944,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/12.0",
@@ -20614,7 +19984,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0",
@@ -20654,7 +20024,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0-rc01",
@@ -20695,7 +20065,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/14.0-alpha01",
@@ -20736,7 +20106,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0",
@@ -20776,7 +20146,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0-alpha01",
@@ -20817,7 +20187,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/17.0",
@@ -20857,7 +20227,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0",
@@ -20897,7 +20267,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0-alpha01",
@@ -20938,7 +20308,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "obsolete": "true",
@@ -20979,7 +20349,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/2.1",
@@ -21019,7 +20389,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/20.0",
@@ -21059,7 +20429,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/3.0",
@@ -21099,7 +20469,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/4.0",
@@ -21139,7 +20509,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/5.0",
@@ -21179,7 +20549,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/6.0",
@@ -21219,7 +20589,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/7.0",
@@ -21259,7 +20629,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/8.0",
@@ -21299,7 +20669,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/9.0",
@@ -21316,44 +20686,6 @@
       }
     },
     "emulator": {
-      "34.2.11": {
-        "archives": [
-          {
-            "os": "linux",
-            "sha1": "b1d6652408c1e5015ce2f590270aee7b0b19fb07",
-            "size": 298395480,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-11592276.zip"
-          },
-          {
-            "os": "macosx",
-            "sha1": "f363626bc90b00e2d7cf8ceef9dcb295d3f7f292",
-            "size": 394402351,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-11592276.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "797a55cb5139c96eb17faca0b816b940eb006468",
-            "size": 418099397,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-11592276.zip"
-          }
-        ],
-        "displayName": "Android Emulator",
-        "last-available-day": 19823,
-        "license": "android-sdk-license",
-        "name": "emulator",
-        "path": "emulator",
-        "revision": "34.2.11",
-        "revision-details": {
-          "major:0": "34",
-          "micro:2": "11",
-          "minor:1": "2"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
       "34.2.16": {
         "archives": [
           {
@@ -21430,82 +20762,6 @@
           }
         }
       },
-      "35.1.3": {
-        "archives": [
-          {
-            "os": "linux",
-            "sha1": "1fa0fe4bc06558a6bdbf622de1df6659c86fa832",
-            "size": 298471131,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-11643238.zip"
-          },
-          {
-            "os": "macosx",
-            "sha1": "8c082cc61fff70561e41df68de78081a86b24bc8",
-            "size": 394818583,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-11643238.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "5128479f4d3eaef70f5412b665f6a706bbf2d898",
-            "size": 423494132,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-11643238.zip"
-          }
-        ],
-        "displayName": "Android Emulator",
-        "last-available-day": 19823,
-        "license": "android-sdk-preview-license",
-        "name": "emulator",
-        "path": "emulator",
-        "revision": "35.1.3",
-        "revision-details": {
-          "major:0": "35",
-          "micro:2": "3",
-          "minor:1": "1"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
-      "35.1.4": {
-        "archives": [
-          {
-            "os": "linux",
-            "sha1": "28c76739fbca9f2c879eb51f960aeaffacfd2ecd",
-            "size": 349797729,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-11672324.zip"
-          },
-          {
-            "os": "macosx",
-            "sha1": "27da156d86d02ca82f898ac8adb0bfd7147e3f08",
-            "size": 414289925,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-11672324.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "f8083528676b40f2592133cdb4eaf4809cdfa164",
-            "size": 463059783,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-11672324.zip"
-          }
-        ],
-        "displayName": "Android Emulator",
-        "last-available-day": 19823,
-        "license": "android-sdk-license",
-        "name": "emulator",
-        "path": "emulator",
-        "revision": "35.1.4",
-        "revision-details": {
-          "major:0": "35",
-          "micro:2": "4",
-          "minor:1": "1"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
       "35.2.5": {
         "archives": [
           {
@@ -22591,8 +21847,56 @@
         "revision": "36.4.2",
         "revision-details": {
           "major:0": "36",
-          "micro:2": "2",
-          "minor:1": "4"
+          "micro:2": "2",
+          "minor:1": "4"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "36.5.10": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "9f03296214df837c608d0d101e5e03ebcebb4343",
+            "size": 331543272,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-15081367.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "3ad9f81115436aed6b4feb76f8e5d3e356f2f6e0",
+            "size": 449808912,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-15081367.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "0093f579e798c91b589a8d7bc84e1ca7ee528624",
+            "size": 384550690,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-15081367.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "1d5cc76415b9717cec08694d171ceb526b1dedb7",
+            "size": 418622111,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-15081367.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20552,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "36.5.10",
+        "revision-details": {
+          "major:0": "36",
+          "micro:2": "10",
+          "minor:1": "5"
         },
         "type-details": {
           "element-attributes": {
@@ -22600,46 +21904,46 @@
           }
         }
       },
-      "36.5.10": {
+      "36.5.11": {
         "archives": [
           {
             "arch": "x64",
             "os": "linux",
-            "sha1": "9f03296214df837c608d0d101e5e03ebcebb4343",
-            "size": 331543272,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-15081367.zip"
+            "sha1": "a6d99c53669d2eb750b6949adb85668fbd7355fe",
+            "size": 331545207,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-15261927.zip"
           },
           {
             "arch": "x64",
             "os": "macosx",
-            "sha1": "3ad9f81115436aed6b4feb76f8e5d3e356f2f6e0",
-            "size": 449808912,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-15081367.zip"
+            "sha1": "f7ed5a0413c492c11fcffcf19f2024787d6bac9b",
+            "size": 449816006,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-15261927.zip"
           },
           {
             "arch": "aarch64",
             "os": "macosx",
-            "sha1": "0093f579e798c91b589a8d7bc84e1ca7ee528624",
-            "size": 384550690,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-15081367.zip"
+            "sha1": "0d33a553d860410f9b05801c11e1779a40fa1ea5",
+            "size": 384547861,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-15261927.zip"
           },
           {
             "arch": "x64",
             "os": "windows",
-            "sha1": "1d5cc76415b9717cec08694d171ceb526b1dedb7",
-            "size": 418622111,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-15081367.zip"
+            "sha1": "384b7fe8dccdc8c11f0596be4589adf44528c6e5",
+            "size": 418625872,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-15261927.zip"
           }
         ],
         "displayName": "Android Emulator",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "emulator",
         "path": "emulator",
-        "revision": "36.5.10",
+        "revision": "36.5.11",
         "revision-details": {
           "major:0": "36",
-          "micro:2": "10",
+          "micro:2": "11",
           "minor:1": "5"
         },
         "type-details": {
@@ -22743,6 +22047,54 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "36.6.5": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "0db7ea0a28dfbbcab6d43e43fa6f4b177a088bb3",
+            "size": 347666973,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-15221694.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "f1303f9f14bdbe2a38ab661b7cb065979437fc79",
+            "size": 463292401,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-15221694.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "6512876f641240c78657b32f6fabddc1e5cddde1",
+            "size": 397030375,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-15221694.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "d7de9d1ae3fbcd782085d9cc7b658a846efb2414",
+            "size": 429608279,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-15221694.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20569,
+        "license": "android-sdk-preview-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "36.6.5",
+        "revision-details": {
+          "major:0": "36",
+          "micro:2": "5",
+          "minor:1": "6"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "extras": {
@@ -22868,7 +22220,7 @@
           }
         },
         "displayName": "NDK (Side by side) 16.1.4479499",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/16.1.4479499",
@@ -22930,7 +22282,7 @@
           }
         },
         "displayName": "NDK (Side by side) 17.2.4988734",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/17.2.4988734",
@@ -22992,7 +22344,7 @@
           }
         },
         "displayName": "NDK (Side by side) 18.1.5063045",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/18.1.5063045",
@@ -23054,7 +22406,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.0.5232133",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "obsolete": "true",
@@ -23117,7 +22469,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.2.5345600",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/19.2.5345600",
@@ -23179,7 +22531,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5392854",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -23243,7 +22595,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5471264",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -23307,7 +22659,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5594570",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.0.5594570",
@@ -23369,7 +22721,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.1.5948944",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.1.5948944",
@@ -23417,7 +22769,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6011959",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.0.6011959",
@@ -23466,7 +22818,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6113669",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.0.6113669",
@@ -23514,7 +22866,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6210238",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6210238",
@@ -23570,7 +22922,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6273396",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6273396",
@@ -23626,7 +22978,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6352462",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.1.6352462",
@@ -23681,7 +23033,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6363665",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6363665",
@@ -23737,7 +23089,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.2.6472646",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.2.6472646",
@@ -23792,7 +23144,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.3.6528147",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.3.6528147",
@@ -23847,7 +23199,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.4.7075529",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.4.7075529",
@@ -23902,7 +23254,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.6917172",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/22.0.6917172",
@@ -23958,7 +23310,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.7026061",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.0.7026061",
@@ -24013,7 +23365,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.1.7171670",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.1.7171670",
@@ -24068,7 +23420,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7123448",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7123448",
@@ -24124,7 +23476,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7196353",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7196353",
@@ -24180,7 +23532,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7272597",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7272597",
@@ -24236,7 +23588,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7344513",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7344513",
@@ -24285,7 +23637,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7421159",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7421159",
@@ -24334,7 +23686,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7530507",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7530507",
@@ -24383,7 +23735,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7599858",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.0.7599858",
@@ -24431,7 +23783,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.1.7779620",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.1.7779620",
@@ -24479,7 +23831,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.2.8568313",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.2.8568313",
@@ -24527,7 +23879,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7856742",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7856742",
@@ -24576,7 +23928,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7956693",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7956693",
@@ -24625,7 +23977,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8079956",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.8079956",
@@ -24674,7 +24026,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8215888",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/24.0.8215888",
@@ -24722,7 +24074,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8151533",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8151533",
@@ -24771,7 +24123,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8221429",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8221429",
@@ -24820,7 +24172,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8355429",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8355429",
@@ -24869,7 +24221,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8528842",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8528842",
@@ -24918,7 +24270,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8775105",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.0.8775105",
@@ -24966,7 +24318,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.1.8937393",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.1.8937393",
@@ -25014,7 +24366,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.2.9519653",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.2.9519653",
@@ -25062,7 +24414,7 @@
           }
         },
         "displayName": "NDK (Side by side) 26.0.10404224",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10404224",
@@ -25104,7 +24456,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10636728",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10636728",
@@ -25146,7 +24498,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10792818",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.0.10792818",
@@ -25187,7 +24539,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.1.10909125",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.1.10909125",
@@ -25228,7 +24580,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.2.11394342",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.2.11394342",
@@ -25269,7 +24621,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.3.11579264",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.3.11579264",
@@ -25310,7 +24662,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11718014",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11718014",
@@ -25352,7 +24704,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11902837",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11902837",
@@ -25394,7 +24746,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.12077973",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.0.12077973",
@@ -25435,7 +24787,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.1.12297006",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.1.12297006",
@@ -25476,7 +24828,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.2.12479018",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.2.12479018",
@@ -25517,7 +24869,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.3.13750724",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.3.13750724",
@@ -25558,7 +24910,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12433566",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12433566",
@@ -25600,7 +24952,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12674087",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12674087",
@@ -25642,7 +24994,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12916984",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12916984",
@@ -25684,7 +25036,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.13004108",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.0.13004108",
@@ -25725,7 +25077,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.1.13356709",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.1.13356709",
@@ -25766,7 +25118,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.2.13676358",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.2.13676358",
@@ -25807,7 +25159,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13113456",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13113456",
@@ -25849,7 +25201,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13599879",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13599879",
@@ -25891,7 +25243,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13846066",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13846066",
@@ -25933,7 +25285,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14033849",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.14033849",
@@ -25975,7 +25327,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14206865",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/29.0.14206865",
@@ -26016,7 +25368,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.14904198",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.14904198",
@@ -26081,7 +25433,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26143,7 +25495,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26205,7 +25557,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26267,7 +25619,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -26330,7 +25682,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26392,7 +25744,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -26456,7 +25808,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -26520,7 +25872,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26582,7 +25934,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26630,7 +25982,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26679,7 +26031,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26727,7 +26079,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26783,7 +26135,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26839,7 +26191,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26894,7 +26246,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -26950,7 +26302,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27005,7 +26357,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27060,7 +26412,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27115,7 +26467,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27171,7 +26523,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27226,7 +26578,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27281,7 +26633,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27337,7 +26689,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27393,7 +26745,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27449,7 +26801,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -27469,44 +26821,6 @@
     },
     "patcher": {},
     "platform-tools": {
-      "35.0.1": {
-        "archives": [
-          {
-            "os": "linux",
-            "sha1": "959bf20c19ab1c82861ae4a7e7fdb293f4f1fe75",
-            "size": 7035310,
-            "url": "https://dl.google.com/android/repository/platform-tools_r35.0.1-linux.zip"
-          },
-          {
-            "os": "macosx",
-            "sha1": "a54ebb00559f3e4582d8e06fc04bab7ce0a2a6c2",
-            "size": 12476293,
-            "url": "https://dl.google.com/android/repository/platform-tools_r35.0.1-darwin.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "bef587e13dda79457631574b5ee93c0c596b592f",
-            "size": 6551888,
-            "url": "https://dl.google.com/android/repository/platform-tools_r35.0.1-win.zip"
-          }
-        ],
-        "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 19823,
-        "license": "android-sdk-license",
-        "name": "platform-tools",
-        "path": "platform-tools",
-        "revision": "35.0.1",
-        "revision-details": {
-          "major:0": "35",
-          "micro:2": "1",
-          "minor:1": "0"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
       "35.0.2": {
         "archives": [
           {
@@ -27683,20 +26997,20 @@
           {
             "arch": "all",
             "os": "macosx",
-            "sha1": "ff8facde137e57994112672a0d0f411a3ca7b201",
-            "size": 16442198,
+            "sha1": "8c4c926d0ca192376b2a04b0318484724319e67c",
+            "size": 16442240,
             "url": "https://dl.google.com/android/repository/platform-tools_r37.0.0-darwin.zip"
           },
           {
             "arch": "all",
             "os": "windows",
-            "sha1": "8a8351438a9bde81726129214940e0275f7949c7",
-            "size": 8092184,
+            "sha1": "f29bfb58d0d6f9a57d7dbcba6cc259f9ca6f58f1",
+            "size": 8092164,
             "url": "https://dl.google.com/android/repository/platform-tools_r37.0.0-win.zip"
           }
         ],
         "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platform-tools",
         "path": "platform-tools",
@@ -27725,7 +27039,7 @@
           }
         ],
         "displayName": "Android SDK Platform 10",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-10",
@@ -27763,7 +27077,7 @@
           }
         ],
         "displayName": "Android SDK Platform 11",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-11",
@@ -27801,7 +27115,7 @@
           }
         ],
         "displayName": "Android SDK Platform 12",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-12",
@@ -27839,7 +27153,7 @@
           }
         ],
         "displayName": "Android SDK Platform 13",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-13",
@@ -27877,7 +27191,7 @@
           }
         ],
         "displayName": "Android SDK Platform 14",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-14",
@@ -27915,7 +27229,7 @@
           }
         ],
         "displayName": "Android SDK Platform 15",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-15",
@@ -27953,7 +27267,7 @@
           }
         ],
         "displayName": "Android SDK Platform 16",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-16",
@@ -27991,7 +27305,7 @@
           }
         ],
         "displayName": "Android SDK Platform 17",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-17",
@@ -28029,7 +27343,7 @@
           }
         ],
         "displayName": "Android SDK Platform 18",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-18",
@@ -28067,7 +27381,7 @@
           }
         ],
         "displayName": "Android SDK Platform 19",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-19",
@@ -28119,7 +27433,7 @@
           }
         ],
         "displayName": "Android SDK Platform 2",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -28158,7 +27472,7 @@
           }
         ],
         "displayName": "Android SDK Platform 20",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-20",
@@ -28196,7 +27510,7 @@
           }
         ],
         "displayName": "Android SDK Platform 21",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-21",
@@ -28234,7 +27548,7 @@
           }
         ],
         "displayName": "Android SDK Platform 22",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-22",
@@ -28272,7 +27586,7 @@
           }
         ],
         "displayName": "Android SDK Platform 23",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-23",
@@ -28310,7 +27624,7 @@
           }
         ],
         "displayName": "Android SDK Platform 24",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-24",
@@ -28348,7 +27662,7 @@
           }
         ],
         "displayName": "Android SDK Platform 25",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-25",
@@ -28386,7 +27700,7 @@
           }
         ],
         "displayName": "Android SDK Platform 26",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-26",
@@ -28424,7 +27738,7 @@
           }
         ],
         "displayName": "Android SDK Platform 27",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-27",
@@ -28462,7 +27776,7 @@
           }
         ],
         "displayName": "Android SDK Platform 28",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-28",
@@ -28500,7 +27814,7 @@
           }
         ],
         "displayName": "Android SDK Platform 29",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-29",
@@ -28552,7 +27866,7 @@
           }
         ],
         "displayName": "Android SDK Platform 3",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -28591,7 +27905,7 @@
           }
         ],
         "displayName": "Android SDK Platform 30",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-30",
@@ -28629,7 +27943,7 @@
           }
         ],
         "displayName": "Android SDK Platform 31",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-31",
@@ -28667,7 +27981,7 @@
           }
         ],
         "displayName": "Android SDK Platform 32",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-32",
@@ -28705,7 +28019,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33",
@@ -28744,7 +28058,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33-ext5",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33-ext5",
@@ -28778,7 +28092,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -28823,7 +28137,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34-ext12",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-34-ext12",
@@ -28856,7 +28170,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35",
@@ -28894,7 +28208,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35-ext15",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35-ext15",
@@ -28927,7 +28241,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36",
@@ -28960,7 +28274,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36.1",
@@ -28993,7 +28307,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36-ext19",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36-ext19",
@@ -29026,7 +28340,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.0",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.0",
@@ -29074,7 +28388,7 @@
           }
         ],
         "displayName": "Android SDK Platform 4",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29127,7 +28441,7 @@
           }
         ],
         "displayName": "Android SDK Platform 5",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29180,7 +28494,7 @@
           }
         ],
         "displayName": "Android SDK Platform 6",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29219,7 +28533,7 @@
           }
         ],
         "displayName": "Android SDK Platform 7",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-7",
@@ -29257,7 +28571,7 @@
           }
         ],
         "displayName": "Android SDK Platform 8",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-8",
@@ -29295,7 +28609,7 @@
           }
         ],
         "displayName": "Android SDK Platform 9",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-9",
@@ -29333,7 +28647,7 @@
           }
         ],
         "displayName": "Android SDK Platform Baklava-ext19",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-Baklava-ext19",
@@ -29361,28 +28675,28 @@
           {
             "arch": "all",
             "os": "all",
-            "sha1": "c302ae12b604acd942e31568f32917fe3141750c",
-            "size": 67144025,
-            "url": "https://dl.google.com/android/repository/platform-CANARY_r10.zip"
+            "sha1": "ed3b7cc69b5e8e66cbed77d1e4dda6629bbabf4b",
+            "size": 57118318,
+            "url": "https://dl.google.com/android/repository/platform-CANARY_r11.zip"
           }
         ],
         "displayName": "Android SDK Platform CANARY",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-CANARY",
         "revision": "CANARY",
         "revision-details": {
-          "major:0": "10"
+          "major:0": "11"
         },
         "type-details": {
-          "api-level:0": "36.1",
+          "api-level:0": "37.0",
           "base-extension:3": "true",
           "codename:1": "CANARY",
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
-          "extension-level:2": "21",
+          "extension-level:2": "22",
           "layoutlib:4": {
             "element-attributes": {
               "api": "15"
@@ -29395,28 +28709,28 @@
           {
             "arch": "all",
             "os": "all",
-            "sha1": "fc958eeaf4d3075d3f0eb8108df883baba9bb419",
-            "size": 67069204,
-            "url": "https://dl.google.com/android/repository/platform-CinnamonBun_r02.zip"
+            "sha1": "cd25c57fb97e11c02ca33d5d7c82cf543e1a1d46",
+            "size": 67416452,
+            "url": "https://dl.google.com/android/repository/platform-CinnamonBun_r01.zip"
           }
         ],
         "displayName": "Android SDK Platform CinnamonBun",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-CinnamonBun",
         "revision": "CinnamonBun",
         "revision-details": {
-          "major:0": "2"
+          "major:0": "1"
         },
         "type-details": {
-          "api-level:0": "36.1",
+          "api-level:0": "37.0",
           "base-extension:3": "true",
           "codename:1": "CinnamonBun",
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
-          "extension-level:2": "21",
+          "extension-level:2": "22",
           "layoutlib:4": {
             "element-attributes": {
               "api": "15"
@@ -29466,7 +28780,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCake",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -29584,7 +28898,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API S",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/2",
@@ -29705,7 +29019,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 29-30",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/1",
@@ -29797,7 +29111,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 31-36",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/3",
@@ -29824,7 +29138,7 @@
           }
         ],
         "displayName": "Sources for Android 14",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "obsolete": "true",
@@ -29853,7 +29167,7 @@
           }
         ],
         "displayName": "Sources for Android 15",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-15",
@@ -29881,7 +29195,7 @@
           }
         ],
         "displayName": "Sources for Android 16",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-16",
@@ -29909,7 +29223,7 @@
           }
         ],
         "displayName": "Sources for Android 17",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-17",
@@ -29937,7 +29251,7 @@
           }
         ],
         "displayName": "Sources for Android 18",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-18",
@@ -29965,7 +29279,7 @@
           }
         ],
         "displayName": "Sources for Android 19",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-19",
@@ -29993,7 +29307,7 @@
           }
         ],
         "displayName": "Sources for Android 20",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-20",
@@ -30021,7 +29335,7 @@
           }
         ],
         "displayName": "Sources for Android 21",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-21",
@@ -30049,7 +29363,7 @@
           }
         ],
         "displayName": "Sources for Android 22",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-22",
@@ -30077,7 +29391,7 @@
           }
         ],
         "displayName": "Sources for Android 23",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-23",
@@ -30105,7 +29419,7 @@
           }
         ],
         "displayName": "Sources for Android 24",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-24",
@@ -30133,7 +29447,7 @@
           }
         ],
         "displayName": "Sources for Android 25",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-25",
@@ -30161,7 +29475,7 @@
           }
         ],
         "displayName": "Sources for Android 26",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-26",
@@ -30189,7 +29503,7 @@
           }
         ],
         "displayName": "Sources for Android 27",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-27",
@@ -30217,7 +29531,7 @@
           }
         ],
         "displayName": "Sources for Android 28",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-28",
@@ -30245,7 +29559,7 @@
           }
         ],
         "displayName": "Sources for Android 29",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-29",
@@ -30273,7 +29587,7 @@
           }
         ],
         "displayName": "Sources for Android 30",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-30",
@@ -30301,7 +29615,7 @@
           }
         ],
         "displayName": "Sources for Android 31",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-31",
@@ -30329,7 +29643,7 @@
           }
         ],
         "displayName": "Sources for Android 32",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-32",
@@ -30357,7 +29671,7 @@
           }
         ],
         "displayName": "Sources for Android 33",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-33",
@@ -30386,7 +29700,7 @@
           }
         ],
         "displayName": "Sources for Android 34",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-34",
@@ -30415,7 +29729,7 @@
           }
         ],
         "displayName": "Sources for Android 35",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-35",
@@ -30444,7 +29758,7 @@
           }
         ],
         "displayName": "Sources for Android 36",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36",
@@ -30472,7 +29786,7 @@
           }
         ],
         "displayName": "Sources for Android 36.1",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36.1",
@@ -30500,7 +29814,7 @@
           }
         ],
         "displayName": "Sources for Android 37.0",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.0",
@@ -30568,7 +29882,7 @@
           }
         },
         "displayName": "Android SDK Tools",
-        "last-available-day": 20552,
+        "last-available-day": 20569,
         "license": "android-sdk-license",
         "name": "tools",
         "obsolete": "true",
