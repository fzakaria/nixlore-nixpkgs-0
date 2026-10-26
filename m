From: "xeni" <xeni@koeln.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schildi-revenge: 26.10.10->26.10.26
Date: Mon, 26 Oct 2026 22:24:02 +0000
Message-ID: <579411.patch.e903f85927a1@nixpkgs.nixlore.dev>
In-Reply-To: <579411@nixpkgs.nixlore.dev>
References: <579411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579411/commits/e903f85927a1bfad7e24819c905d4f7ce8ce641e
X-GitHub-Login: Gernomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schildi-revenge/deps.json   | 731 ++++++++++----------
 pkgs/by-name/sc/schildi-revenge/package.nix |   8 +-
 2 files changed, 378 insertions(+), 361 deletions(-)

diff --git a/pkgs/by-name/sc/schildi-revenge/deps.json b/pkgs/by-name/sc/schildi-revenge/deps.json
index 88eae3909139..55b2e26afa99 100644
--- a/pkgs/by-name/sc/schildi-revenge/deps.json
+++ b/pkgs/by-name/sc/schildi-revenge/deps.json
@@ -875,9 +875,16 @@
    "module": "sha256-kr4WzMt1f4B73dkvH8qVoDioEMzKBRxBScEWgkeJVLg=",
    "pom": "sha256-H2ciFIT30SYOtuK0kM1OcEa/XLU2J215+XKtPxmLR00="
   },
+  "androidx/emoji2#emoji2/1.7.0": {
+   "module": "sha256-Q3TMXcg+CmnR4nwlRZbsKF8UDCarcNtu7fPc6Gc3czY=",
+   "pom": "sha256-rhhE/4vq90rpUzRtXjzBWB/aBTcvOiZ6NGmyJ2kyRl4="
+  },
   "androidx/emoji2/emoji2/1.4.0/emoji2-1.4.0": {
    "aar": "sha256-Qz/r00NKRWZxdsdqZPPyBcpjNaa1RMW11X8lo4o3UkI="
   },
+  "androidx/emoji2/emoji2/1.7.0/emoji2-1.7.0": {
+   "aar": "sha256-Ehc4vWAGDHuzdC8QwDTtyT8qOLbejKhki8eZ7aZbG78="
+  },
   "androidx/exifinterface#exifinterface/1.4.2": {
    "module": "sha256-Y2UWXrWqzHAKNLFlCikQ6gHr2BmCG4mvdon6QSdPsAs=",
    "pom": "sha256-sRwHY/MJTShmRBK30zFrtdGnhYEPt7T+XzVs1cvNFyU="
@@ -1895,13 +1902,13 @@
   "com/google/errorprone#error_prone_parent/2.27.0": {
    "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
   },
-  "io/github/ben-manes#gradle-versions-plugin/0.64.0": {
-   "jar": "sha256-tkGy5+maInkamrST1eQbL6yVWMJ9LL4lZz2jxAQkqhI=",
-   "module": "sha256-ZcaSxn0mw6BKpcgQe1fcBTWnSou6R6BITEqnGVyKbMI=",
-   "pom": "sha256-gJsgkIKiwkmHnyWPBPxGVxe5Jq4lqOpUJDkj0UG9oyM="
+  "io/github/ben-manes#gradle-versions-plugin/0.66.0": {
+   "jar": "sha256-4x/3kgfn8bAxQ1c9hYemaM4dnhOCGIqDIPcEMufajAc=",
+   "module": "sha256-5xNRPtnQNB/i28m1trA57cqgUSHA2j1u0p1XtM248Xg=",
+   "pom": "sha256-VzjnEq2p6Kbs7aGQvvLtzzppeHf6hMjEvci+X3Qv8vw="
   },
-  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.64.0": {
-   "pom": "sha256-ls50Ilh7bGzNvwDkRRq50J5OyGiO0tOrJ9jj1hD/atY="
+  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.66.0": {
+   "pom": "sha256-OGnfIgEqxBicFYYPJjtTwjpZSyTxuUBDtMqJ3fZtZuY="
   },
   "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.7.6": {
    "jar": "sha256-Jfnf6D/ujRJAisqUyLWW0uvbczFzD62BXVRwzLkqrrA=",
@@ -2552,15 +2559,15 @@
    "jar": "sha256-8cwY8VldRBroOc2hRlwIsefbRrcsHX87NzIK4WQexys=",
    "pom": "sha256-tNgod+BwsV0dTmdrQV9qVCnw4i3U75gX2F5MWcU7yr8="
   },
-  "dev/nucleusframework#composenativetray-jvm/2.1.6": {
-   "jar": "sha256-Yy1LSTnHlU+s7w30I+MG30JXoOf+bTsGKfc+PHmfNME=",
-   "module": "sha256-gIwcwbCaltoz115b6vmg4MHfu6sPdj9IsZuVQ+DGWk8=",
-   "pom": "sha256-AvWyopJRgXrLr1/C5X0eSfj5yzatflPeyOk9xtH3FkQ="
+  "dev/nucleusframework#composenativetray-jvm/2.1.7": {
+   "jar": "sha256-UHU62jS/nWaYUzhnQXUERIlLIu8uoKsc0OIrPnJuhv0=",
+   "module": "sha256-o236/CMSyIV7G6G87+xQw9siWdwAKyC054AsKcy4Ih8=",
+   "pom": "sha256-+AOt1NYE3FtuGaRr4mxniqqHIvx8GTZknoNOCT6+YbI="
   },
-  "dev/nucleusframework#composenativetray/2.1.6": {
+  "dev/nucleusframework#composenativetray/2.1.7": {
    "jar": "sha256-CJ4kQXv59sNO7Fcg7rssvMguooVezvkBM+sX4QedWGg=",
-   "module": "sha256-evyYL++cRTuqxtWq3ob1SAisg/kZ1cc0i52uTz+iTPI=",
-   "pom": "sha256-njhqQ4ds2YzEvNRvAriX7XwvQ9vmzuFogbWMV9NnRuU="
+   "module": "sha256-UWwmDQ81rGXS+w2bBdYmILJySYZF2Xok2uqoZr2aXw4=",
+   "pom": "sha256-mNsyEfgIaOY1vFqeVOlAdSJFiOxA+mXtDZTwsQZpT2w="
   },
   "dev/nucleusframework#nucleus.core-runtime/2.5.5": {
    "jar": "sha256-6pWqgnmNkNSJiFJlIPLszObcXRCw1mvEhlYN/igXbIo=",
@@ -3440,54 +3447,54 @@
    "module": "sha256-5Z+aDYcs4zt44W18XqY2lgRuYXKTSozo1Cdyawd5GTQ=",
    "pom": "sha256-+01/UV0FOzQ9G+gAao4Ehw3SFbi1L89/DJvIv+7WgMY="
   },
-  "org/jetbrains/compose#compose-gradle-plugin/1.12.1": {
-   "jar": "sha256-8CRFlB/FDH/d6f5tpwm3kxmcfcl+4IzxX+5umcy03Mo=",
-   "module": "sha256-EcxCn2sCqaR6vUEhX6NSM27ab8mxauCMetvCxkRq2/c=",
-   "pom": "sha256-H4MtgF98JIvBR0ItWsX58BZ2oFp+H4EkKdhjKtfyUiw="
+  "org/jetbrains/compose#compose-gradle-plugin/1.12.2": {
+   "jar": "sha256-Z25HrHZk3dnKW+jIDeKn9ms24Fo/gIf36VCrMrHWxUo=",
+   "module": "sha256-GjdKzp0H61gbhTsgMi1XFUWoSxLD3WahMGeiDeDzLfE=",
+   "pom": "sha256-sdPfq/BPKy//W2gvzbaXoI8rN4ZX1QVN3BCfElNxazs="
   },
-  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.12.1": {
+  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.12.2": {
    "jar": "sha256-DPpNXbRz8w+PJRd/owHEaBz4WxS4VwLX7KbNXas06KE=",
-   "module": "sha256-D+XiJ7/lbpz4YiZCw2Fn/I21PahbN/+7VJYQp8XNLaM=",
-   "pom": "sha256-5sExDNhXBVxCOrOiGXbVR0BMEGKZ8rQ/HnS/zohbDYI="
+   "module": "sha256-jIHvvcWTmX/pd3Ve9elEkypzSIN1ZUknOsm5wLoUc5k=",
+   "pom": "sha256-kxNvwCg6L024uDcHTr2Q1zeMTIA5+l7B3W0Yg07hz9c="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.12.1": {
-   "pom": "sha256-GvBkt9sNpKcUQcRrBZ/JfBdyaY/pYcSi791I2A6fIxQ="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.12.2": {
+   "pom": "sha256-Z/srNmeysGlpLGLa93zM5nCzzvuKNTkt51SiksDZCkg="
   },
   "org/jetbrains/compose/animation#animation-android/1.12.0": {
    "module": "sha256-cgkq9CDgX4Y957gWka2rxTy+qU3VAxh/qsGMB/nmNbo=",
    "pom": "sha256-zDXlERc8H16V1VLCP3fQwFb1NWA87lo2avOgJ8EUR3s="
   },
-  "org/jetbrains/compose/animation#animation-android/1.12.1": {
-   "module": "sha256-TGNlu+6mgfAvXu8zukf8ZCyxezjFMQNP72mfFx59vmY=",
-   "pom": "sha256-KG2ZI9jMN7oLocWhphal42/BCKzh9aMPBFHIfk4ejME="
+  "org/jetbrains/compose/animation#animation-android/1.12.2": {
+   "module": "sha256-HMKyNxWH6rne56NNFK3WImGe6rand9JI+wfFlJi4pHQ=",
+   "pom": "sha256-3IzrRBKbwKyL9hFmA8oAFH/BSm8S8w7tEPvUVSh0ZRQ="
   },
   "org/jetbrains/compose/animation#animation-core-android/1.12.0": {
    "module": "sha256-UkvJou50VjTWsjKMGPp00T5pZiYN6qQhONBp/KU0+ew=",
    "pom": "sha256-w9b83k9sWPGq3eFWUJLrAIgAuycezdZKFwJPRgSj70s="
   },
-  "org/jetbrains/compose/animation#animation-core-android/1.12.1": {
-   "module": "sha256-U2ZWdgJo/feQ6XpaumSo7cFPsh81HnHObZspkE6551Y=",
-   "pom": "sha256-2vbJHgU/Pd6Wkr0UMghVKy72D7MHL6arsOMComJQ/tc="
+  "org/jetbrains/compose/animation#animation-core-android/1.12.2": {
+   "module": "sha256-MavCW7o1ZID6CkMXq8muqa43QXMNMCBHUPw9N+Ny4ZA=",
+   "pom": "sha256-EiqV9nz1OvzVP0y+o2NUh+COHclUwRlzN/AYTUNvQh4="
   },
   "org/jetbrains/compose/animation#animation-core-desktop/1.12.0": {
    "jar": "sha256-2Yi2t9hnFGglqdo44VIvxQWAqhSYarIqi3JPzc7xeHU=",
    "module": "sha256-fDlzLX6/uIKboTyVOvGAvgAp41ywtoYyoJc34kq9ZHU=",
    "pom": "sha256-MzFDl3jak7ZpBw0kcwts3DMcT5X+LS8kG6/cMg2HMRk="
   },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.12.1": {
+  "org/jetbrains/compose/animation#animation-core-desktop/1.12.2": {
    "jar": "sha256-2Yi2t9hnFGglqdo44VIvxQWAqhSYarIqi3JPzc7xeHU=",
-   "module": "sha256-oH4BfIPyrUEAY/8q16JU6MKGKlLSeXSIu1XbykDSnHE=",
-   "pom": "sha256-APCHi4OC1SPBqZNO5HsOwW+rFG9HZx7wwuUwmVD0pUU="
+   "module": "sha256-OURPQ/+IXibnL81p7lXg6b+SsPORB+AtgWuQVwvzvJE=",
+   "pom": "sha256-6b+Gh/D/1zSL4SOvsVmqRXrPdRdsNweHmZKTZ4SBPAk="
   },
   "org/jetbrains/compose/animation#animation-core/1.12.0": {
    "jar": "sha256-hWAww02ErbD+6mUe9V0FMgOuvSANvbgZKBXFATExYzY=",
    "module": "sha256-ZNCqPidqf17oKvDBy+mGku+MrgU7KCOhduBY6nzJdnk=",
    "pom": "sha256-Zt3g0waSVBjuLkalTk0uZUVLpGuaML22qnUJ+NBDi8g="
   },
-  "org/jetbrains/compose/animation#animation-core/1.12.1": {
+  "org/jetbrains/compose/animation#animation-core/1.12.2": {
    "jar": "sha256-hWAww02ErbD+6mUe9V0FMgOuvSANvbgZKBXFATExYzY=",
-   "module": "sha256-5xPA0HS+PEWOX2N+Fw9K8gooh4b+iWZ3IKuIEYKeYN8=",
-   "pom": "sha256-twMArK2z1ytlQvoqhygjcMqdgGku8lSE6DpvDp5UkUI="
+   "module": "sha256-kSYfSyMzvogRqXAZz0Mj9xdVhOOSfoAlusGS+D8pGos=",
+   "pom": "sha256-oA0LyjVKxO4eCFgMca5z1IGrjsJa5Xm0Qt4hFNzpyTQ="
   },
   "org/jetbrains/compose/animation#animation-core/1.9.1": {
    "module": "sha256-sLNcaXIN2EWqMr9DTUyMalYOE4elIAh0jvlGeJSOoyQ=",
@@ -3498,31 +3505,31 @@
    "module": "sha256-v/+hjw/jS5jOY+bwcgz9fnpT0r9+RQNk2AR6OdEJHLQ=",
    "pom": "sha256-NHLwfo9HcZtDZZFPCySuWijB6PuTw6sdq1dea0K+s1k="
   },
-  "org/jetbrains/compose/animation#animation-desktop/1.12.1": {
+  "org/jetbrains/compose/animation#animation-desktop/1.12.2": {
    "jar": "sha256-dVyoF2TVquevstX3LjJTpEocycD4kNHcwxnw648Ac2s=",
-   "module": "sha256-GOS+FLXA1Pn9mf7BHpMZXJECvU81G6tebuRHrpH29RI=",
-   "pom": "sha256-Eq7t3Num9MHdSDHmi0NtiSTei3MElAXWsZ2q3GLZbls="
+   "module": "sha256-JjyQuotiNde7rqjLhGN6LqbwIsNoazYsspZIPMqnG8A=",
+   "pom": "sha256-X2mNBZWxeI8GtCPsRcZteWJGIT/GmECqq83mCSirXHU="
   },
   "org/jetbrains/compose/animation#animation/1.12.0": {
    "jar": "sha256-2bXIupRzYi/l6KHGrlYWXh/AFKVX1foyuE+rPh8Trbw=",
    "module": "sha256-uGsOz1aQUlxtRgZZfyWRomrIyjMyfDbMzn8sh2IXUe0=",
    "pom": "sha256-ecfR2s56Y1SdgzrWD5ZX5ZDxGamYLE9Y8gP/onhEnc4="
   },
-  "org/jetbrains/compose/animation#animation/1.12.1": {
+  "org/jetbrains/compose/animation#animation/1.12.2": {
    "jar": "sha256-fj0ChPLrEhlnlb36aATiRuq1Fm+MeJFQi0YNvJyyIfw=",
-   "module": "sha256-AGHGh9Q+BXX24UmN4rigQBm5i/5dNTn+5tgZKQO2BsQ=",
-   "pom": "sha256-t1j3X22AXIUYwKoXRedL8TXVhpOsgCOj2yr3+FPQlsQ="
+   "module": "sha256-FAHZ8xnXyms0mFHVz8ZN/R4am0SS4JOovxroqfW//Jg=",
+   "pom": "sha256-UZR2s4hMke1m9DaJFVlh7xqMQJndPIlKH7Nifg9SMEY="
   },
   "org/jetbrains/compose/animation/animation-android/1.12.0/animation-android-1.12.0": {
    "aar": "sha256-0TpPETt2e2LVal9beO0B5WgxxjTEETW9ibS7mR3HUK0="
   },
-  "org/jetbrains/compose/animation/animation-android/1.12.1/animation-android-1.12.1": {
+  "org/jetbrains/compose/animation/animation-android/1.12.2/animation-android-1.12.2": {
    "aar": "sha256-0TpPETt2e2LVal9beO0B5WgxxjTEETW9ibS7mR3HUK0="
   },
   "org/jetbrains/compose/animation/animation-core-android/1.12.0/animation-core-android-1.12.0": {
    "aar": "sha256-2yYgHXyz1Ae7mHduk3oP7b6fPVZCXzoGHQ523eECOKY="
   },
-  "org/jetbrains/compose/animation/animation-core-android/1.12.1/animation-core-android-1.12.1": {
+  "org/jetbrains/compose/animation/animation-core-android/1.12.2/animation-core-android-1.12.2": {
    "aar": "sha256-2yYgHXyz1Ae7mHduk3oP7b6fPVZCXzoGHQ523eECOKY="
   },
   "org/jetbrains/compose/annotation-internal#annotation/1.10.0": {
@@ -3543,81 +3550,81 @@
    "module": "sha256-Zr648cP02SBn/9YViufb8WeZlOB1RM6NNMSpD3fZsfA=",
    "pom": "sha256-Pt165cmCi3TPEev8QyhpdWSiDIcELs9u+/SbSJfaVMc="
   },
-  "org/jetbrains/compose/components#components-resources-android/1.12.1": {
-   "module": "sha256-LNa5Q24xIBZ4utBcb0OzqNQy/NaKautRVPqO7yGNkPo=",
-   "pom": "sha256-Um1SiUyH7kn5GQzPP0pehWpHOnoFpSHjxBa3oXYWhfg="
+  "org/jetbrains/compose/components#components-resources-android/1.12.2": {
+   "module": "sha256-NFxPn2l1uLJjsjAoHv2YOioie98ucnaVKWz/6SV1Gq0=",
+   "pom": "sha256-XGKFeHrLUjzQi9urXiBUVScZj4SsNApnVjPILgx7TBE="
   },
-  "org/jetbrains/compose/components#components-resources-desktop/1.12.1": {
+  "org/jetbrains/compose/components#components-resources-desktop/1.12.2": {
    "jar": "sha256-nVrQfQgv/8GccoUW6H1R0+Q5wACHzAZ/ghoRbyfosp4=",
-   "module": "sha256-PpHxqlZgLcEz+j7lxzw76RmmxF+LuRHa1YnlRmAb5/Y=",
-   "pom": "sha256-/+YGNkq17XmC7J2FI0RyTgN/4z8tDCW7CW9oILW5ZIo="
+   "module": "sha256-zhSyfhfdIuUue3kA0yeq4aCgB1W+X1cf4+ReHtxrVDE=",
+   "pom": "sha256-URB7HFWhwixN3J+1gRui40jXPcUN1bY+RXpjG5JOei4="
   },
-  "org/jetbrains/compose/components#components-resources/1.12.1": {
+  "org/jetbrains/compose/components#components-resources/1.12.2": {
    "jar": "sha256-+o6gv03BQllsOmWHXWELEv7W+JltPxhjzfOdP7vQywg=",
-   "module": "sha256-NHqrxKubdDr3MgDBBV0HgZ3DvHADwgiaXWLuAEW+rFc=",
-   "pom": "sha256-pnYL6yi0KJcWuLeUlVkSVlnIhpjsLGbCkLg9BkWMwDQ="
+   "module": "sha256-3zW5Zva1/oIl8cUBVpiNmF+VMbedp5w9woMTZfOnz7c=",
+   "pom": "sha256-X/911srHlPZX4x8g9/FZpsrTWNlrQHdVgLhkg9vgO5I="
   },
-  "org/jetbrains/compose/components/components-resources-android/1.12.1/components-resources-android-1.12.1": {
+  "org/jetbrains/compose/components/components-resources-android/1.12.2/components-resources-android-1.12.2": {
    "aar": "sha256-BIEv/xjBks1kFcuxVYlN4GCT6fQplZUTnOzjLjyTLyA="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.12.1": {
-   "pom": "sha256-UJOgkYaho+YlhH7qOrO+GB53dxrJMey7OZ+ndvD9Zjs="
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.12.2": {
+   "pom": "sha256-6w9IWBfPXIqS7fac9XNGacRvAXei7Co0XJ7m+IqGMhM="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.12.1": {
+  "org/jetbrains/compose/desktop#desktop-jvm/1.12.2": {
    "jar": "sha256-ra6m7GMEIHEtz9UqNWtGrvYDEpyn92y6IEVpES+oDhw=",
-   "module": "sha256-Q6Un+zE9gsDGoOPJaUEHbKxH4raIQ2Ojzh7N32x3aT0=",
-   "pom": "sha256-RwFb5RNCAkCgqO0LUgYmDvXC1y/zDqKRAYJ5Ze+Rysw="
+   "module": "sha256-t53Jp5b0L9tGNKvddYZBR6DzCkBTvpqOHlKOfLRTgKA=",
+   "pom": "sha256-S+yjOcbJnqE3H4PVTx0lluWmHzyXRooBesaWKvsZ84U="
   },
-  "org/jetbrains/compose/desktop#desktop/1.12.1": {
+  "org/jetbrains/compose/desktop#desktop/1.12.2": {
    "jar": "sha256-FYbciOwaF305iDF3Ini+Y1s/1QUGxOZ4HjJluFmyi8U=",
-   "module": "sha256-x7uWoE778/gtxLtlTiOIY1zJWrGiaYa1bMIOtS0Q3Mw=",
-   "pom": "sha256-sG1mGN76Cwr7cck/IOAh2MBvLTFzAweqCUYO5SCSCvE="
+   "module": "sha256-2AVog6CLeA642qOG2rSOyRqT0zmcx2rQXbgxS8DYkz4=",
+   "pom": "sha256-nn/Xg+Uk/crBgVB4/XdkAm0oxluuVPFpfURHhDe6Otg="
   },
   "org/jetbrains/compose/foundation#foundation-android/1.12.0": {
    "module": "sha256-cPiaprRSybMSwlnBiiWmUl89dCUWMcv4jIi0EsdlFrQ=",
    "pom": "sha256-wvcUPtR2uuZYU4sx7int4YS7RXIv9OXCZlRXr9WOQAA="
   },
-  "org/jetbrains/compose/foundation#foundation-android/1.12.1": {
-   "module": "sha256-A53TU5gcRSphoId/KyBAThUUkiGIySTIvJuXy3eqXlE=",
-   "pom": "sha256-taArQb87ucFemE78+WevL9RouTJKrDcvTfKmCpumtBA="
+  "org/jetbrains/compose/foundation#foundation-android/1.12.2": {
+   "module": "sha256-RrXP08Dyp9BPl1KTdE2C0wUlPAU1oimE/XWi9Iin1mI=",
+   "pom": "sha256-efWiGKwBRW/QOlxqWWddrx+PSclRoq5DjFcY3QaF190="
   },
   "org/jetbrains/compose/foundation#foundation-desktop/1.12.0": {
    "jar": "sha256-F9OfyBgqtGHX71LNmGGLSJ6XCzpIpJs81oRBqCnhMx4=",
    "module": "sha256-LL6ec3Xe2n7AveQicba7lzukCFa0cPyyUWuLkApgfhw=",
    "pom": "sha256-c+xgmEm3EZ662nq3Z73x8CcMsqDhCokXG1HRSkF3LRo="
   },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.12.1": {
+  "org/jetbrains/compose/foundation#foundation-desktop/1.12.2": {
    "jar": "sha256-4dwpzZ3i8WKKdBhmoRLu3GL+xDvFSNDk9DS/MSB/0eM=",
-   "module": "sha256-Ci6wxihIS+7pjkzEuxqoj7yehtdnPEDKo4eQ04H9n/0=",
-   "pom": "sha256-2tzWJC76bNm3knwVHdSxf/DzAQH7JYtEE808F5ZgGy8="
+   "module": "sha256-x0S5SsBzzi6VSZhWIWPXJ3Lo34/EsiKUIKovhVIXn9o=",
+   "pom": "sha256-IBL1+WInOANSXYGK7YaXPjxyGyuWFTEvBjG6gf5nx6g="
   },
   "org/jetbrains/compose/foundation#foundation-layout-android/1.12.0": {
    "module": "sha256-OtxrVuLSJJFS3YkiHuexSCGNC2U1o/HXMVi4b2yFlRk=",
    "pom": "sha256-Qf+ixnJexWX965aftSvufpm5BJ1QAuGeZBilpwmj+Xc="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-android/1.12.1": {
-   "module": "sha256-DjuCXYN4xFlHP5mTxgP+XA2uTggzJPA5cDtrabHSFmA=",
-   "pom": "sha256-QGUBycRPN5+RRGScHjpTWmqn3uuTcWZuxIMuDyTgWTI="
+  "org/jetbrains/compose/foundation#foundation-layout-android/1.12.2": {
+   "module": "sha256-XeGe0DwT6F4sAwLHYnaw/llfcmxSIx09JVJbUCzm6lw=",
+   "pom": "sha256-1vvPyHzoE/VNb/BihYMTgir+ctJwy/KDV3cIQgQ2gjc="
   },
   "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.0": {
    "jar": "sha256-V7VMEEuunuoOkLsmSH+LZOrQmkc/GzLL7YV5CE9IXns=",
    "module": "sha256-+GryM9Ia/afYyUmaX8Ure/C/TsFVo+euPj8KHUszM1Y=",
    "pom": "sha256-yltG/+ySt6PJBUoR4XexCYSChJzRkpvYjh3aoMMcFnI="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.1": {
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.2": {
    "jar": "sha256-V7VMEEuunuoOkLsmSH+LZOrQmkc/GzLL7YV5CE9IXns=",
-   "module": "sha256-Z4WbSqRkZi65qUIyloDTxT02wGrvl4eIbk9fSA7OGkE=",
-   "pom": "sha256-dUbcU+Y7BsvBfgxNyYceAdbvpoDQzpzaDoLgNr7DRVU="
+   "module": "sha256-soE78IwHR6kIzOEompV2X/wDkkFmF6Cr5mDb3qEC3XI=",
+   "pom": "sha256-s83zsAQ8G9YUhYvDBNzJFbg1Ya68YLGZtQu9Rfq6riQ="
   },
   "org/jetbrains/compose/foundation#foundation-layout/1.12.0": {
    "jar": "sha256-7vah94vi86YyT3HpLUOW2/RaaTKKIiSUqf2Qj5J3Kzo=",
    "module": "sha256-4Q6LXy4fMfFbVvIfq+BmeYmfUwBjTGNCuRqpw1ufjXM=",
    "pom": "sha256-uJSJTTaB2NVwr8GvTxA3VJS0OvGGozmXZmEKuwIzpLY="
   },
-  "org/jetbrains/compose/foundation#foundation-layout/1.12.1": {
+  "org/jetbrains/compose/foundation#foundation-layout/1.12.2": {
    "jar": "sha256-7vah94vi86YyT3HpLUOW2/RaaTKKIiSUqf2Qj5J3Kzo=",
-   "module": "sha256-+yMQYYs5nt2WnMSr9dB1GaigwlZD1rk/UHLDmbzkXr4=",
-   "pom": "sha256-uLH+rbcUIy4NVGnlgEDHlL4Wc/EW8xBeoPrC/Fc/zf4="
+   "module": "sha256-pExZVVUOD1ofXoxXBIahTDt9xzEwHd1K0d/jaQkeiys=",
+   "pom": "sha256-Db7KVYv7FIGRaT6DfEx5q0lNLbIEN2v9S4rB4OAVmdA="
   },
   "org/jetbrains/compose/foundation#foundation-layout/1.9.1": {
    "module": "sha256-5I4B2ii6BVQk8sorcbbU5Ez9k8Dx70iTqlvZH6A1lHE=",
@@ -3628,21 +3635,21 @@
    "module": "sha256-4QS4UpojxfGhx6qaIxc5yo96uNz7l7gxF3Fns1fZk/o=",
    "pom": "sha256-KGZfdVewOZNJzhb+5tXngbUhJWUJnfIMi+AY1jklTQk="
   },
-  "org/jetbrains/compose/foundation#foundation/1.12.1": {
+  "org/jetbrains/compose/foundation#foundation/1.12.2": {
    "jar": "sha256-AgX105OWfDejYKGEDptjC81hSfNzDOiDB4muYtBJ1Ok=",
-   "module": "sha256-D6CvPjPMWGB2aYtvQIeqC4rIL07qZ4hip4W14HXxNWQ=",
-   "pom": "sha256-Uhi526xTvbTwZVL5nOhxrRVyef02HzoFP7/mYaMFpXU="
+   "module": "sha256-VXl/RwS4QNo3HrtRa8sqi8mLsKfFvUsVsBNwvhv+8qY=",
+   "pom": "sha256-ExuTCn1LKHJyk21ZQCRXWzV81V9pIwqqSdxUjXGpLR4="
   },
   "org/jetbrains/compose/foundation/foundation-android/1.12.0/foundation-android-1.12.0": {
    "aar": "sha256-F8RGbKdTps5o3PQzNnTgk00VyCRrIjZT0Y9duu8PbBA="
   },
-  "org/jetbrains/compose/foundation/foundation-android/1.12.1/foundation-android-1.12.1": {
+  "org/jetbrains/compose/foundation/foundation-android/1.12.2/foundation-android-1.12.2": {
    "aar": "sha256-F8RGbKdTps5o3PQzNnTgk00VyCRrIjZT0Y9duu8PbBA="
   },
   "org/jetbrains/compose/foundation/foundation-layout-android/1.12.0/foundation-layout-android-1.12.0": {
    "aar": "sha256-o7zlCfNBK4ACx+sghPRgXh+NBKjv9CC3sWXRo5b2Ed8="
   },
-  "org/jetbrains/compose/foundation/foundation-layout-android/1.12.1/foundation-layout-android-1.12.1": {
+  "org/jetbrains/compose/foundation/foundation-layout-android/1.12.2/foundation-layout-android-1.12.2": {
    "aar": "sha256-o7zlCfNBK4ACx+sghPRgXh+NBKjv9CC3sWXRo5b2Ed8="
   },
   "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.2.0": {
@@ -3698,14 +3705,14 @@
   "org/jetbrains/compose/hot-reload#org.jetbrains.compose.hot-reload.gradle.plugin/1.2.0": {
    "pom": "sha256-Ae30mDrgQozANk50CsjkdARLGV9fLPXJdflR8x1461c="
   },
-  "org/jetbrains/compose/material#material-android/1.12.1": {
-   "module": "sha256-hfVsIg6nge3GavJ7LlZ26IguxQgY8GRJnYMLIBldqos=",
-   "pom": "sha256-AEvRsD/JmNYVuiIW9VT7rn0x+PY5Pz342we1xT1ESqU="
+  "org/jetbrains/compose/material#material-android/1.12.2": {
+   "module": "sha256-L+Esa3YTZyxZDL6ulz+OHOQkWsqz7A5kjFqOEL3RH4s=",
+   "pom": "sha256-fjqNJ8jcYASegysAw7XJ1u8QeytL80IzW/AlWoYM5vY="
   },
-  "org/jetbrains/compose/material#material-desktop/1.12.1": {
+  "org/jetbrains/compose/material#material-desktop/1.12.2": {
    "jar": "sha256-DB3Tl7RafNgwI03fMNJTtYYlnnJqXNgWzKLnkRmkf6I=",
-   "module": "sha256-mn0nTPQLUUxGsZb0Q+n+P1PaH2iixBpnEA6t2f3ewFs=",
-   "pom": "sha256-ozIunHrOyLNRN+9YoxQnWqMg6gk54ydIFG7ddDE2tLY="
+   "module": "sha256-ryLZCjrGO3kF9oTKKpLnp+tebUwtA0d9OWIagW1cfA4=",
+   "pom": "sha256-CPWwgD9QMM5lCYBYNcDjTse7XN42T6rmNHQm5NREmlg="
   },
   "org/jetbrains/compose/material#material-icons-core-desktop/1.7.3": {
    "jar": "sha256-vPbIU7bbL/FI0tOq07en6lTZP8e0Lgr9hA622vGhxoE=",
@@ -3727,33 +3734,33 @@
    "module": "sha256-sfqa12veAdmGn5uwxxKc0rByeU8jfgTRXj73yKZqSHI=",
    "pom": "sha256-3NyiJy7t6vlAZmO5s4zMl8cXnoWqHKeJMuxhIuVZlYw="
   },
-  "org/jetbrains/compose/material#material-ripple-android/1.12.1": {
-   "module": "sha256-Me/M1codh41YmXr9ie1Yh31f3I/FDnhCW5thR8c/HU8=",
-   "pom": "sha256-QNpJNfmVs3TqKZ3qbJPcJnBWznLKLaywshL8k3Ri+zo="
+  "org/jetbrains/compose/material#material-ripple-android/1.12.2": {
+   "module": "sha256-ORzRVd7qn1/h84g09G3u8Y2FHIrDJYp0YZDFmWzaF5I=",
+   "pom": "sha256-MFhWs961yWJY9etarYE0Gob1TEEyI+slydDDsNt74RA="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.12.1": {
+  "org/jetbrains/compose/material#material-ripple-desktop/1.12.2": {
    "jar": "sha256-BqxypfV7LnJOoSnvvHGXOiep4c7rf1aCgdyw0e9ESP0=",
-   "module": "sha256-abqVKUvF6TIXgFgdrGiGqRxrsaZ89FMdMaPousITuKE=",
-   "pom": "sha256-sqq0NEfstDJM2/gYb0ExGYBFIk8mDz59u9AGL8Lcloo="
+   "module": "sha256-lRCn3Nv6jDdNLkauWzahu6ZQcw79lpNeYHLRQ0rwYgs=",
+   "pom": "sha256-6gIi6CaY0M91ic6E8Yxh8WllnANlnKeWVbA2w9Df7eg="
   },
-  "org/jetbrains/compose/material#material-ripple/1.12.1": {
+  "org/jetbrains/compose/material#material-ripple/1.12.2": {
    "jar": "sha256-s/2P36bIzBZQaYimOK9jnMi3my2DabSUYKSHU+aMuRk=",
-   "module": "sha256-7jcU5mzdKp9AIZa5QxAwZyQ7bviOGkuTBhPZojSHg3k=",
-   "pom": "sha256-qJ+Ny+IXV05gMYqE4reBD4E58TfFqUUneC1hCayz0vk="
+   "module": "sha256-eUYT8czdaWyUBj3GJ2ZvPHyaL/zoI0lYsrr5+SINRPY=",
+   "pom": "sha256-Wlvm/VfflUla9NpUgVLUGt3e0ygwWMSeTCMS73BM0O8="
   },
   "org/jetbrains/compose/material#material-ripple/1.9.1": {
    "module": "sha256-iY2+mg5iyco5GzdewaJ7SZZXQ7dKBq2F9ucQoLu0o9o=",
    "pom": "sha256-9S84Kui5GL5SNnYUELp9jdEuC2rJkjB5fFOyQLoaMeg="
   },
-  "org/jetbrains/compose/material#material/1.12.1": {
+  "org/jetbrains/compose/material#material/1.12.2": {
    "jar": "sha256-3PFkEq/mObT6V9adUaX8I4P5IyJz6DYcwHl/e9MDKEo=",
-   "module": "sha256-2bTifFkiESkhPzPddDMRsuvBBv7X5Lb3s70S+nVcCWI=",
-   "pom": "sha256-8RjufHrBegAE7gHRCwE3JXX+HK/Bp2FI4efr2weuSDg="
+   "module": "sha256-Ko9eFrH23cWKk1yV3EYcMMNCxLbELvUj4ghxYm10q/Q=",
+   "pom": "sha256-VC2aqYdwPB/v0Q+Q5VQAIDgGSBtRBQpdRZBt0P2YRA0="
   },
-  "org/jetbrains/compose/material/material-android/1.12.1/material-android-1.12.1": {
+  "org/jetbrains/compose/material/material-android/1.12.2/material-android-1.12.2": {
    "aar": "sha256-kLvn6jvpOSY0fi6EF1ODfzKSgNGuB8FzIcr+HE5nyfg="
   },
-  "org/jetbrains/compose/material/material-ripple-android/1.12.1/material-ripple-android-1.12.1": {
+  "org/jetbrains/compose/material/material-ripple-android/1.12.2/material-ripple-android-1.12.2": {
    "aar": "sha256-qQA84k8r0KesDJRHyk9g/S6aSdfsMm1n4qng5q37thc="
   },
   "org/jetbrains/compose/material3#material3-desktop/1.9.0": {
@@ -3770,57 +3777,57 @@
    "module": "sha256-F1GArm/ak/44Z9E0bfsXJEwZLIbB98Sm48NfXPwLc5w=",
    "pom": "sha256-Bk8YFF/KbCQuztCGURg3Gx2p6JbPfg2z8YZCwfmiSdE="
   },
-  "org/jetbrains/compose/runtime#runtime-android/1.12.1": {
-   "module": "sha256-LKAiuvM7qtcNQTCFF39z+kViUdw84IfcsMCU8LUhmG8=",
-   "pom": "sha256-z+dFXYtawF/K5IumTsGH+DaGpDNnhdf2qL8ERflmvl4="
+  "org/jetbrains/compose/runtime#runtime-android/1.12.2": {
+   "module": "sha256-RALrK89SPvwA4E/z2IF/jlfWv8JZ7nQhyzxUA3RMy00=",
+   "pom": "sha256-5O4ZRdoHWLexqrHGNM5Mt5rZDmvnRhDoRVp9aOeCYIs="
   },
   "org/jetbrains/compose/runtime#runtime-desktop/1.12.0": {
    "jar": "sha256-mkD7msm5ihsti+Uc5X289zPnaPoGqeSFmhd1y1K/aAY=",
    "module": "sha256-xk18vgZmy1KdIBsdlCWl926O7TVhweG9IM9uh2qQt8k=",
    "pom": "sha256-fHIXgoco1xFyk1iQSCL35cSmMgB6zgFy0w1L9ZR5aAA="
   },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.12.1": {
+  "org/jetbrains/compose/runtime#runtime-desktop/1.12.2": {
    "jar": "sha256-mkD7msm5ihsti+Uc5X289zPnaPoGqeSFmhd1y1K/aAY=",
-   "module": "sha256-IZTG6sfolCsGCpVyHXbuFkmwQ7Uvsx8xbgpjNdv4STs=",
-   "pom": "sha256-pTX6Kx8l5+mHLwIhrcrm6uKzMN9bd0VQvVsizm/KHhg="
+   "module": "sha256-A3rVk8FCgnsjQDVZ5+gd+T5IMhImmhUSI3eGpCdPCpI=",
+   "pom": "sha256-7nalr6tYt3Z8xkM08iM8q8OsZ2DMpSP7/ls1LPNOPzY="
   },
   "org/jetbrains/compose/runtime#runtime-saveable-android/1.12.0": {
    "module": "sha256-G9uk+wr8oCQn5e8XSjDobJcTwyfZXFzJD21n1HCrBMg=",
    "pom": "sha256-YOyqJeeShtCsdWkpA9S43M3V031StmXSwjoENVSqgU4="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-android/1.12.1": {
-   "module": "sha256-F+KDY4ZMHoGs+rQOo9xF9SRtbAwFm9q3SapR1vKVFwQ=",
-   "pom": "sha256-ArRB03y+voL9HYiCJD5qrG376ru4qDQH3BY94JADt38="
+  "org/jetbrains/compose/runtime#runtime-saveable-android/1.12.2": {
+   "module": "sha256-/hYQli1ALoRqCes1xyxXEamJxdrOTtkr8Dg8d0dFoqo=",
+   "pom": "sha256-2pPrJXpe4x6A6Q3pXpQn2gg+21kJii3tQ/txF48D4DM="
   },
   "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.12.0": {
    "jar": "sha256-2Blz3O0iPWrqe/n21OrShUlMZW6gA7WQcrq+/SVHDHs=",
    "module": "sha256-/PQhLsFpRK3lQRQ9I8pSXgSpDYSrrB78atM9gXfcVoc=",
    "pom": "sha256-v2ncefGd2aaBZYTsEYB7ldrJ1IUVZtW9tNFV7QDkvfo="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.12.1": {
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.12.2": {
    "jar": "sha256-2Blz3O0iPWrqe/n21OrShUlMZW6gA7WQcrq+/SVHDHs=",
-   "module": "sha256-2O41EjFmjOg8kMvhvB1o+tVxZGrLJmp9FD28E9vZ9WQ=",
-   "pom": "sha256-PXS3Mip0u0077KZpJrha2vrxnYB2Y5dhpn7GXaoFb2c="
+   "module": "sha256-wZbKiNvxGvjEjDb9SYn22CmaF8ENp/bkxY6BWhfe9GI=",
+   "pom": "sha256-N+P+/+9YcobMWPxlQEP1re29vsHGDM9cEY8p/WoDVgw="
   },
   "org/jetbrains/compose/runtime#runtime-saveable/1.12.0": {
    "jar": "sha256-33BvOcsMzqsbWAwywLh9hVIkdY36wtmN3WJD4rpiijY=",
    "module": "sha256-YLdw5lhQJ+AhPaE2fHUn0aWP0p6T1ShAOAz0geDQ4Sk=",
    "pom": "sha256-Hg9BohKR/5w/mP4WwSBylamcYg5C2tkZoRRdPnBNIXY="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.12.1": {
+  "org/jetbrains/compose/runtime#runtime-saveable/1.12.2": {
    "jar": "sha256-33BvOcsMzqsbWAwywLh9hVIkdY36wtmN3WJD4rpiijY=",
-   "module": "sha256-/sYXZPuNu/ZCBDAKuCpXFEP0nCeJ/X1RW/45oo0TO5g=",
-   "pom": "sha256-Z0bjAScya6kiTrJnZZJ1QOqHIu7ZqoxfNtjc55wxYrY="
+   "module": "sha256-jgKh+W3zNP9EiSoThFcfgXm9FhTLuLjlR6rWf1/ches=",
+   "pom": "sha256-vxRkBMUcS15aAVoKfpl8AMN928WNDpZCsv30WrVlvhc="
   },
   "org/jetbrains/compose/runtime#runtime/1.12.0": {
    "jar": "sha256-asCjxy8PIyQwi7sm0r83gftIIGsnVjgWj89UDmuljNQ=",
    "module": "sha256-i6PyMZ3JMinlnQhcLR02yq+ct9/7IP7v1PqW5tlFDf8=",
    "pom": "sha256-rwAnxfY0PIzH/82TkmYA0xZnGdpfsF1/Ggvz+HbVNzw="
   },
-  "org/jetbrains/compose/runtime#runtime/1.12.1": {
+  "org/jetbrains/compose/runtime#runtime/1.12.2": {
    "jar": "sha256-asCjxy8PIyQwi7sm0r83gftIIGsnVjgWj89UDmuljNQ=",
-   "module": "sha256-0j5T+rpXp6M3vYNOfSBJCg/GHopJqw5t5xsYW2RaKb8=",
-   "pom": "sha256-lyvtNcuf+VNhClDGGTlWqxEU63Y8w6i1QPxq3+roAuI="
+   "module": "sha256-BSKd6rf1vp+NGl/9K7UKJDKBQWMQZxq8fU3ylb5B+qo=",
+   "pom": "sha256-Wsd+esJVn9tHqEua15wY2MUttsEWOOcU3CYkLe/IJek="
   },
   "org/jetbrains/compose/runtime#runtime/1.9.3": {
    "module": "sha256-RoPOYaDjW2fnQuNTqNRlcXglAxwQgc+7+zojate9s9o=",
@@ -3829,49 +3836,49 @@
   "org/jetbrains/compose/runtime/runtime-android/1.12.0/runtime-android-1.12.0": {
    "aar": "sha256-VzK1m8IUuUxaDCwpQQ7abKiijFK8V7oglk8CWZEL2f4="
   },
-  "org/jetbrains/compose/runtime/runtime-android/1.12.1/runtime-android-1.12.1": {
+  "org/jetbrains/compose/runtime/runtime-android/1.12.2/runtime-android-1.12.2": {
    "aar": "sha256-VzK1m8IUuUxaDCwpQQ7abKiijFK8V7oglk8CWZEL2f4="
   },
   "org/jetbrains/compose/runtime/runtime-saveable-android/1.12.0/runtime-saveable-android-1.12.0": {
    "aar": "sha256-rCYNRZ+C9lS3M2vBjJ+DXJ8NKyrcUJbfxymq04bqxcU="
   },
-  "org/jetbrains/compose/runtime/runtime-saveable-android/1.12.1/runtime-saveable-android-1.12.1": {
+  "org/jetbrains/compose/runtime/runtime-saveable-android/1.12.2/runtime-saveable-android-1.12.2": {
    "aar": "sha256-rCYNRZ+C9lS3M2vBjJ+DXJ8NKyrcUJbfxymq04bqxcU="
   },
   "org/jetbrains/compose/ui#ui-android/1.12.0": {
    "module": "sha256-qk6Tt6Z9qeg9e94YdKUSaxcI2MItFendoxjxQbME2OU=",
    "pom": "sha256-eRfsLrUGYghav/4UCeW074Tuha7IXFlXpvCXG1NRMDE="
   },
-  "org/jetbrains/compose/ui#ui-android/1.12.1": {
-   "module": "sha256-3/QjhSF0d51a8eRdf5tK9KQdyamdZLV9FUZGTR6LmTc=",
-   "pom": "sha256-9a0HWD8m/oKcZoNhbwueOPt0sxh1bYZQKa6gzcIJrJ8="
+  "org/jetbrains/compose/ui#ui-android/1.12.2": {
+   "module": "sha256-H/oCIr9ac3joVWFxjKqDHu+R63kSf8qlIcxmYAamBhg=",
+   "pom": "sha256-445hmuzmLf23kt4kDoM05DYy5ZVeqfAk5zI8f+cUaZ4="
   },
   "org/jetbrains/compose/ui#ui-backhandler-android-debug/1.9.1": {
    "module": "sha256-19K/nVe3u0l2A4khAQPy49mvhs93P4IVgfffsTix3HM=",
    "pom": "sha256-MddXn+UHZyPpN4ZrlXpEncv4TvYhYGlAUnmVTJRQcsk="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-android/1.12.1": {
-   "module": "sha256-dCoInSiQa+37KVpsR9hjxd+ACvomjkSQH7Y639kCURo=",
-   "pom": "sha256-AC2/UlL16hT2l9D/g0n7kpQvVUlwHwErACQS7t7libY="
+  "org/jetbrains/compose/ui#ui-backhandler-android/1.12.2": {
+   "module": "sha256-Ji5nPrU+EIhTuDXejLwEtoiYKtW1Q8CEwAFPMkjQKY8=",
+   "pom": "sha256-kdQyl1uKOnbp+ZiLl0v8lLb2jj0+egCURU6DN8LCo78="
   },
   "org/jetbrains/compose/ui#ui-backhandler-android/1.9.1": {
    "module": "sha256-wm5ZfRh4NgAA2PZvCW4XTnsqEEIY0v/gfhrg2xMkW+8=",
    "pom": "sha256-KJdxsgWQBooM6fHuSRonOoA+9ayDWUyKVQN+A94iQr8="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.12.2": {
    "jar": "sha256-C8AhrMxhbCqZr+DDnKHsKQgvp4p7mYaO0SLRYuq4KL0=",
-   "module": "sha256-OOHQ5d93FxepRPOOW0ch/eQQOOp84kp6wSVgqXDSVAs=",
-   "pom": "sha256-a/oySF3RiGmW8sbmaIOAoG/7nQRT7aQFal9Dwk0P3Nw="
+   "module": "sha256-iLQg8WaE+rLDN+TvOa/+MafTQ/EF0bpsdmpLOYc9bRo=",
+   "pom": "sha256-ziDmF9o6m18CRupMH6lLRwCXfOoE16Ux07dI+qpoMpg="
   },
   "org/jetbrains/compose/ui#ui-backhandler/1.12.0": {
    "jar": "sha256-HLx3/04wMfHX8dmuiuboLIHtCEuF+jjTU/FQVD1+jnc=",
    "module": "sha256-1DtfgVJ3Wya+xNgHoYc9iWT5ZfyrbKke2xOEGvUiDoY=",
    "pom": "sha256-KfWF7zbsjP3AdtNONQ9lPfI1oI9FnuscbVVlOBRhcmg="
   },
-  "org/jetbrains/compose/ui#ui-backhandler/1.12.1": {
+  "org/jetbrains/compose/ui#ui-backhandler/1.12.2": {
    "jar": "sha256-HLx3/04wMfHX8dmuiuboLIHtCEuF+jjTU/FQVD1+jnc=",
-   "module": "sha256-6Sb3CgOP/QmFA41wog7VxKQvn0ey8gLKf/hIbYP7tmw=",
-   "pom": "sha256-ViE3HCEiBxN+7l5MFQVfV+GbplPzEAKhdY+spAedoLA="
+   "module": "sha256-EsEJVcCSlan7bWLnX+hnC1YVvwKkP2CgBwje5yFmEI4=",
+   "pom": "sha256-U78eF9yQWrIPah4Nzpo4kCBiqswz7dAvTpK782vYMwQ="
   },
   "org/jetbrains/compose/ui#ui-backhandler/1.9.1": {
    "module": "sha256-Md+hhs1xs1XLG+eGB//VJW3Mg8/xFaJg6k1pdJIJJYI=",
@@ -3882,38 +3889,38 @@
    "module": "sha256-lUMDJhj5RO/lu51Prup+7TJYpGBf2y7RgLuyUzHMztA=",
    "pom": "sha256-1FR7SK4mJ82XeL2fNE3Y6yWRiWByckp5lYn1x6J6W6M="
   },
-  "org/jetbrains/compose/ui#ui-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-desktop/1.12.2": {
    "jar": "sha256-6u5CgSyBzx8aklCIvX6EejQ97Lw8yxaC8A8gMSOlGhc=",
-   "module": "sha256-WyrMUdfERdAHROqtEJ0SLhTagTnyXmt0JtQ+6gG6g9A=",
-   "pom": "sha256-yHmB4REXF8b+o01VW0qkkfOw/eDvcz1GvUfnJEyqkMg="
+   "module": "sha256-lgXzYa6rfstXuHhZC5PtZXszIWdSBlxsf9644l2ZXX0=",
+   "pom": "sha256-u264DEsY/mjOfmYpZOl5ujsG3JuSD5SUmSUMgVYdicA="
   },
   "org/jetbrains/compose/ui#ui-geometry-android/1.12.0": {
    "module": "sha256-mqdcteQ8DaG0s2ZvlKELWpzvp2QeJqLVt6sEkwhtQH0=",
    "pom": "sha256-D+I3eg3vZHHsLOIYMra+7AZqUFuYfIeMm4wzzqaTYdA="
   },
-  "org/jetbrains/compose/ui#ui-geometry-android/1.12.1": {
-   "module": "sha256-H4Py4wKpkthNoQ4k0QYMOH4H3H/PzDGB/ScnliD2LVE=",
-   "pom": "sha256-BqOPBQVAzcJfTWel26P2GjJWF9K8Od4AA7o0YjoDIg4="
+  "org/jetbrains/compose/ui#ui-geometry-android/1.12.2": {
+   "module": "sha256-ibhAOGOQtRShhqSlZI+SB3mEPmblVo+KEgs2CTYVgkc=",
+   "pom": "sha256-3FhdwXWYu4z6AobsgRQlyCDwXxXJQuMoXQzD6CF2E98="
   },
   "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.0": {
    "jar": "sha256-LN5E2VuiFlTcztOjCYvdFxs+9bF+9/xs7A0lmD28n6A=",
    "module": "sha256-swm/AauCX1edFAZPYMF8EWnN23kX5t/4sqJt4kydH28=",
    "pom": "sha256-BcQGn5TsS1XNIwY1YKyuNNRTsW9RIXJZ1bFS8cKm1lk="
   },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.2": {
    "jar": "sha256-LN5E2VuiFlTcztOjCYvdFxs+9bF+9/xs7A0lmD28n6A=",
-   "module": "sha256-Mf3/qYYbgPOrsm06N1gup5xw3wJnmIRxiO6E8nIZQFg=",
-   "pom": "sha256-/Rgj0xRjY3mriUHhPCwyKDuJu8wsQHEO6zYZE5Isp5k="
+   "module": "sha256-ssR5/6jQfIogFpKLOiVHkIIe+3yEyd6XRhHCJdlhbD0=",
+   "pom": "sha256-+bXjbZXfiHywNzBLnB4f06oohiT2uDixZQQfw3u6/oI="
   },
   "org/jetbrains/compose/ui#ui-geometry/1.12.0": {
    "jar": "sha256-ucsT0NuZnVrT+42lptTwgTw5mM6vTeowMcIZZ3juPGA=",
    "module": "sha256-08YOIP3otK8HWQVGSXzRV2IVK/wdGBFVuef4h4JrEZo=",
    "pom": "sha256-sGuKaHGSSC7mh1WDB4Uj7XrGoyyEFgwjO8tsXXLXsIg="
   },
-  "org/jetbrains/compose/ui#ui-geometry/1.12.1": {
+  "org/jetbrains/compose/ui#ui-geometry/1.12.2": {
    "jar": "sha256-ucsT0NuZnVrT+42lptTwgTw5mM6vTeowMcIZZ3juPGA=",
-   "module": "sha256-AOCS+FRmCNqNNm302HpQf7IQM8reeXfnS28p98aOG2Q=",
-   "pom": "sha256-dzXRLjVpg4IYHYEDG59J7i2lppql+OzDiR+Px1H99Ds="
+   "module": "sha256-Jy70iCU+MaLWO852rRc1CyPlcvuZaE5Q3/pOcQulOS8=",
+   "pom": "sha256-IxTTrKE+WaGTa9YRgQ4Zpn0UDgpEtg5aK0HZUOgOcys="
   },
   "org/jetbrains/compose/ui#ui-geometry/1.9.1": {
    "module": "sha256-KmiD64OLC34LSJ9kXayTRm8LRgItm1TL6E1EKw69JDQ=",
@@ -3923,29 +3930,29 @@
    "module": "sha256-Gjn42XQzHTaTxC5UDQfUdRSnl2MZlX9jo7r/j2BctV4=",
    "pom": "sha256-OElk32DLBrGqLhu8oAg1Gj3MywJiylsoNvVJJvd/wtE="
   },
-  "org/jetbrains/compose/ui#ui-graphics-android/1.12.1": {
-   "module": "sha256-E0WBbUDa0Gb9JwM02F+B5TKmWLF6za1ubxinsrBuWGg=",
-   "pom": "sha256-qbdu0LLh9b4o87Cjvw7B0pLitaH1LrtCoxgDT5eOM/0="
+  "org/jetbrains/compose/ui#ui-graphics-android/1.12.2": {
+   "module": "sha256-0At+QZfICTVhfCFaU4J63NhHJ6FVcr0NJ1xoz5EybDk=",
+   "pom": "sha256-oxA/nISmH3Cl0L322kM8k2RwYvSd2ijws+DsAf9BZBw="
   },
   "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.0": {
    "jar": "sha256-WuBG8HReT0hPOaAgLlVFuP/dGTDFUKYNdvbBypU06v8=",
    "module": "sha256-v96Ea8eY9OmrET5P55jBDUCSrilYttOm+7Yv1DRmhrE=",
    "pom": "sha256-PTL4mL+FNFSJbwSu/QuVNoEH7tH5g+OJawYJXmYcetM="
   },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.2": {
    "jar": "sha256-kv3ddgnXeoA/cIOxt91aZRy6EL4nwQU2Gl0LOJSTIIU=",
-   "module": "sha256-E5fK/VD/kO3q5gr0npkYvBCDy6OSJuqh1qbrm8ipC+4=",
-   "pom": "sha256-KB1qJoQKlKB4uTXT9mzHy9qT7REaXc6maR6eNm4xCnQ="
+   "module": "sha256-bnlCO+176c5W2S2LQTuP8Pqf9c9bEHEWTfWoUmOQGw4=",
+   "pom": "sha256-yXhIzIQQpulJSc9yiXfkT7z3DQ7/z9NVt06EzURa3xE="
   },
   "org/jetbrains/compose/ui#ui-graphics/1.12.0": {
    "jar": "sha256-xmrKI1Z3cOAnnyTpDXBXv70SgnMSExvHxmTcwQB0iNY=",
    "module": "sha256-c7ylZZNsrGhXDTMC2v25sF1iGQnFkFjm6wctQCfbyR4=",
    "pom": "sha256-mBjJdgYpLiI4enJsU8vfJZRsClP9aUbrwgDZLQVrF1o="
   },
-  "org/jetbrains/compose/ui#ui-graphics/1.12.1": {
+  "org/jetbrains/compose/ui#ui-graphics/1.12.2": {
    "jar": "sha256-FoB7K4GsCh0o8MgrbA2rHOWc5AOpeqfSbJznvVI6Jwo=",
-   "module": "sha256-1NLcHR1Y6VLlGbuywBEkGFkX0UM7dkJu91iWTx16Ooo=",
-   "pom": "sha256-DIA1xAkLWxESHALwbufeXoa8On5mG6ZDLSIS1rK4Q4A="
+   "module": "sha256-VHKFUfkdvmU0RpJbEfrcfuO5mMeiZtUivA8hBa0TMoQ=",
+   "pom": "sha256-gPck/GktydhedHAn6W4QMFM60cd29o1A35y58snh9ZU="
   },
   "org/jetbrains/compose/ui#ui-graphics/1.9.1": {
    "module": "sha256-ttJkrI5cSN1PbxPZ/YGQeA8aOG5KEL2Qw7sFVlLUdAE=",
@@ -3955,85 +3962,85 @@
    "module": "sha256-PJnqLA+1Es3ncmCGR3Dl0DAJ5Dxrsge3NtaEKdGUu9Q=",
    "pom": "sha256-4uhfXV7uwnyk2X01HVTkdAt1wRDOww02/9kGBR+kHT0="
   },
-  "org/jetbrains/compose/ui#ui-text-android/1.12.1": {
-   "module": "sha256-TNVrHs2L7LdQOdlXtcv4knCu+mS5V07z6Q5Rzs/16/k=",
-   "pom": "sha256-P8pha5yYok9PYbT6yQ2s8n0dRHsiPI7407j9Ylx0xWg="
+  "org/jetbrains/compose/ui#ui-text-android/1.12.2": {
+   "module": "sha256-H4tqtoIbQmZREJm1dgus0FlahkP93bzMxUqQB79eLCA=",
+   "pom": "sha256-kWy6+mi3mr1ueAiDynI3QYRnzAcDFNb2u47bSSike5g="
   },
   "org/jetbrains/compose/ui#ui-text-desktop/1.12.0": {
    "jar": "sha256-ZyMx1+FEDyQG9qm209YUdTFs9iLQ276RDke9vWmGHDg=",
    "module": "sha256-NGbKmpnff5KTpG8Pd6HkQzofmY4uVaC+gsXF5VVJIO4=",
    "pom": "sha256-1zVXJHV+bUtQuF5HXtxsQRM+5ALv/gLnYuZhT7gW6tI="
   },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-text-desktop/1.12.2": {
    "jar": "sha256-ZyMx1+FEDyQG9qm209YUdTFs9iLQ276RDke9vWmGHDg=",
-   "module": "sha256-iZxWfM+suBQ9/nQzQrle9bVljVjbM1XHVE5auwkZdhE=",
-   "pom": "sha256-c9Z2J0Q4DWxj5hcb4M619eHxahxXSjwxgoC0PYJPv24="
+   "module": "sha256-kx7Y9SoLnKTe89fwiBFaLJ5KZRgNkFc4GR85cfXWWHg=",
+   "pom": "sha256-SSnPn11U3OVONf2ntcnEcYW9qpdyd3f+/y0aD+JAh7w="
   },
   "org/jetbrains/compose/ui#ui-text/1.12.0": {
    "jar": "sha256-3eP5W0RVMybYYm4vdt2APUS0ZHKdRSy8onpRuP2Fz4k=",
    "module": "sha256-iEUbAkBaT3HcxzAHyfRYG5H/J1TALHUJ/w0sduQ0Ihg=",
    "pom": "sha256-1PkHMpz71CDcesoe2J/eln8UpyuCaQD2SWaiBdhNGTY="
   },
-  "org/jetbrains/compose/ui#ui-text/1.12.1": {
+  "org/jetbrains/compose/ui#ui-text/1.12.2": {
    "jar": "sha256-3eP5W0RVMybYYm4vdt2APUS0ZHKdRSy8onpRuP2Fz4k=",
-   "module": "sha256-+f+ab8DUrZs9yYRB9jesKKHeRHekHbQ14BFVTE612kU=",
-   "pom": "sha256-1XZL326sYOpMcQAckCx+4Uzd130SbMsfK1CaJiRb51I="
+   "module": "sha256-vsGt1GKGJBeg3IOvLWyaSUBVRiV6enEvZgYss9mdtLI=",
+   "pom": "sha256-MzIRvGv0BoH6IxsnaJcwW0F7eaJUX1cAHuVbgEJQD7Q="
   },
   "org/jetbrains/compose/ui#ui-text/1.9.1": {
    "module": "sha256-lEvw4Xg0uVarRga3jgXG90MxqSVAcnYJ0Qq1cjd6F9k=",
    "pom": "sha256-jEFrj59tZfdBvaLWzwySOJjfJyA99Q2alHSiLNDhQig="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-android/1.12.1": {
-   "module": "sha256-jTTGUvJGlVA9g+oWvVFs2kgFLfuohiqnx+bcA2OTv4A=",
-   "pom": "sha256-7LFknq7kSU2X1Vlp7Ti2vu4Qhz0hWRgJNvKiSPjrw4E="
+  "org/jetbrains/compose/ui#ui-tooling-preview-android/1.12.2": {
+   "module": "sha256-IpBYdF4rDgcdF1MOe2Hx4wqxBs+S6kEeQvRQfe1034k=",
+   "pom": "sha256-wfH8J1ACxzTTTXYJK2Du3/v5PZQbtrsUYGTov2MyRq4="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.12.2": {
    "jar": "sha256-GfUAW6on378/Q1/u1E37qck4ujhqxnU9AKZ6JwzXIjE=",
-   "module": "sha256-efa6lKNIrj0YllydtImKnTSLvUu3YwHXDL3TTx/h1O4=",
-   "pom": "sha256-91ynOPi6wbfYkZSagbnKoHUG5PpM9UG+RTwe4kepqDs="
+   "module": "sha256-H+cO3tJiuYL5wbWpnn7+TtMpY7ahgfBNgcWQf7fR7Os=",
+   "pom": "sha256-bkmveFfr8xpBXY4w5iS99i7msZTVWCVwO2JnjDC9jNE="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.12.1": {
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.12.2": {
    "jar": "sha256-2aTqcrJIW80TSYOl/AtcoQ9sj0u3pC+dVWxoMlS/Egk=",
-   "module": "sha256-GTkf0xSggVYQ6GS9/TXl8GQUn8pKc248K0z03mrZmx8=",
-   "pom": "sha256-amV5oH4V4er02ncUUllMoQXcBelN9h5QK1z7Lov5EHQ="
+   "module": "sha256-VF1SM6D5uK87Oog2/8Dgk2wltTqapTbc3fsf3Wht634=",
+   "pom": "sha256-tZJ/00a0qJj3uBEVFQCEUNYHFsGV5dOOEaLBrTFps1E="
   },
   "org/jetbrains/compose/ui#ui-uikit/1.12.0": {
    "jar": "sha256-axl+MetJAS/Qvc0HxVjrXVpXYkZoXpVBvD0rcTNa7ug=",
    "module": "sha256-aeQIzHZJcv/hk3xlVzcmU8/5vJXxAdqGKTniqvljfIE=",
    "pom": "sha256-LkVaUzv8+s4MAKBQPEWAFg/39SIYX6SPeye7Gi3m3HQ="
   },
-  "org/jetbrains/compose/ui#ui-uikit/1.12.1": {
+  "org/jetbrains/compose/ui#ui-uikit/1.12.2": {
    "jar": "sha256-axl+MetJAS/Qvc0HxVjrXVpXYkZoXpVBvD0rcTNa7ug=",
-   "module": "sha256-4cO5iZH3cwL4H40tN+k3jpGarqWgLU1kJZwBmcPyJ5w=",
-   "pom": "sha256-5YAPv7pWs6Xil/t3wOXUyDaAZjK5JpqjhhgPQoZRwhU="
+   "module": "sha256-9yYCMvMOY8nS3l/Fl+yD6HYCkpXAYcxkOKoc8qp8qF4=",
+   "pom": "sha256-EQ6F6CZqG2mMTJBv9LMCGzKH314kO3GgrnVSzPf9LqI="
   },
   "org/jetbrains/compose/ui#ui-unit-android/1.12.0": {
    "module": "sha256-AdJcEJ08Zq/dnHdWG5AZYNhvISlVz3cepiodODPvCv0=",
    "pom": "sha256-q1jxXm97YKIYRjyjF/A5flsTdB0TN/8FPqe3RReVDVw="
   },
-  "org/jetbrains/compose/ui#ui-unit-android/1.12.1": {
-   "module": "sha256-Z3HReDOjkX12YLV8Z77shDdNyp12QRmlWfLs+5wnY7Q=",
-   "pom": "sha256-ZrbDh1eFIgsld+P31LWlbT+WLrmPzcYqrzMtzcJUygI="
+  "org/jetbrains/compose/ui#ui-unit-android/1.12.2": {
+   "module": "sha256-Odv5fl4ADBczkE1R/gpYlMtlz3Fqc7nsMbW8kizL3PU=",
+   "pom": "sha256-IhQqdaSk/1lGe9n5fuempYwByqaE/LV/8XF+RQtHXHM="
   },
   "org/jetbrains/compose/ui#ui-unit-desktop/1.12.0": {
    "jar": "sha256-fEmY8SJPJB2+iPpZcB1pfVmP6JeaSsrtcXuDZdTNkwA=",
    "module": "sha256-9qujSD1o4uSFdFe784YByX6W3/JDSTB9u2dQSntXtkc=",
    "pom": "sha256-wQ9jPN7fULG/ef/ohvgWuADaKWy9ipyrnLw/jkMeuuU="
   },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.12.2": {
    "jar": "sha256-fEmY8SJPJB2+iPpZcB1pfVmP6JeaSsrtcXuDZdTNkwA=",
-   "module": "sha256-seunpNVBYfwryFzw0l3kBUUGLk3VDxmdHPJifVJ/Ulg=",
-   "pom": "sha256-UqC2lhleLdW+oKt48EKgkZYcH5eZFJ0mxeBrbBUDyfY="
+   "module": "sha256-BS7Sv+fMRfQHeCPWv6XVjVUBCpI4821yxhBSGtUCacY=",
+   "pom": "sha256-YGbMdFtqB/wxBrdtSYe3GZlPBSSPxtXG6v+xfXQyhlc="
   },
   "org/jetbrains/compose/ui#ui-unit/1.12.0": {
    "jar": "sha256-KjsSDfox2/o9Pd8yfP9KHBXwUP8MGeZPacHiQdtqByo=",
    "module": "sha256-oK82aL/9pLwNYDcll2/2PoRNXjcLCu5dblnpE7xgTSM=",
    "pom": "sha256-Ya7sl8VU/33WCiHNsAAbBPKLHXeyrtW1We4ufGJpXxw="
   },
-  "org/jetbrains/compose/ui#ui-unit/1.12.1": {
+  "org/jetbrains/compose/ui#ui-unit/1.12.2": {
    "jar": "sha256-KjsSDfox2/o9Pd8yfP9KHBXwUP8MGeZPacHiQdtqByo=",
-   "module": "sha256-zvX65Vr7dMR34FK+t9a1HGLoZ+1egNiT1Kc92LwM5gY=",
-   "pom": "sha256-5Unvz04Ue26T1fzVkdsjmbDaVzCAYSzOrTxwLGruG44="
+   "module": "sha256-lucj9L7Yf0FlEiHPO6sBbd83VbH0mFMhTwxUn1zEwu8=",
+   "pom": "sha256-aYmREP9jrwJR0I8shJ4yigZt7RINOk04ka/WSJez7Qg="
   },
   "org/jetbrains/compose/ui#ui-unit/1.9.1": {
    "module": "sha256-FlmolCDFHiAbVIr/NelCYi1hhV88cs8ee+5clIiBBT8=",
@@ -4043,29 +4050,29 @@
    "module": "sha256-L8vR3XJkhMF++auXTmU93aTTBuc5FZWqkmxIfmmjf28=",
    "pom": "sha256-hAop6rur6hyAn+6F4Sn+4wOuzWMrPPzXd+QQOMfhjJ4="
   },
-  "org/jetbrains/compose/ui#ui-util-android/1.12.1": {
-   "module": "sha256-9HfJEIre2hG/TiCzkLMaeoyT9/FgyEK/4lybIp6djqc=",
-   "pom": "sha256-ZpsboDsC9u9CukhVgrDJ3tCbBDN8Gm/OiPPh3KQqo24="
+  "org/jetbrains/compose/ui#ui-util-android/1.12.2": {
+   "module": "sha256-dIzzxZbz07X4FgvW1RRsrZEoUUTkLSqHPQkcInTCjos=",
+   "pom": "sha256-wsNBwaO2Ez57+aFPnq16Ys0h5lLAFcqy5w3jBFPSkBs="
   },
   "org/jetbrains/compose/ui#ui-util-desktop/1.12.0": {
    "jar": "sha256-u4HpdIybyt6uuZurZH4hRC5i4lOjpJeiE8aOBAyys4U=",
    "module": "sha256-fJezf6ZGc+Z926WEV7pt94UcHIJ6uIxOtZv9QOjqdjg=",
    "pom": "sha256-+o3KnB6XWnz6rkseXAeeYLdCblK60h07SW1nreJA2GY="
   },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-util-desktop/1.12.2": {
    "jar": "sha256-u4HpdIybyt6uuZurZH4hRC5i4lOjpJeiE8aOBAyys4U=",
-   "module": "sha256-D1veh/vYrn+xyWCXSGJMCnfpF+6BeikWibgRB39J5B4=",
-   "pom": "sha256-ZVHa4Iti9u/yn69962U1jkNNy6Ft+OGmyrc5Eh7CQyE="
+   "module": "sha256-qYU+AvVyht0EilPP4zyHPFTSgWNzKpVTAVBdm6gOlic=",
+   "pom": "sha256-7LiyakNxGNhoAh/pU0AeNBBdZeTKs29trJSk5viUUhs="
   },
   "org/jetbrains/compose/ui#ui-util/1.12.0": {
    "jar": "sha256-NlCCj991HvX5VnN2a3cLrIeKsojeCDWASHxHIK9mkD0=",
    "module": "sha256-yCpm8gXLksPjvUTp5TLwxU6G7J61xOUle5FklXIYJLo=",
    "pom": "sha256-/4VTcqjWfQvb8Rsjqq6t66zdgNjfCgceea2Z5iyCluM="
   },
-  "org/jetbrains/compose/ui#ui-util/1.12.1": {
+  "org/jetbrains/compose/ui#ui-util/1.12.2": {
    "jar": "sha256-NlCCj991HvX5VnN2a3cLrIeKsojeCDWASHxHIK9mkD0=",
-   "module": "sha256-E2v+rGFIBFwPCGKEu2JkHaijpvPjkHE7P8O/HiloCWQ=",
-   "pom": "sha256-sZlMEcOUu0UpnlhlVN7hifZlKcTQqTYF25y/yPM81TM="
+   "module": "sha256-ALK8uE/wCyKJEtdaT0FVcgkMyoIDE85vDDEIHwEhsws=",
+   "pom": "sha256-MNntos0gSXsxGpPQyo+HBjU/uMugmHQOt/o23uN6n+E="
   },
   "org/jetbrains/compose/ui#ui-util/1.9.1": {
    "module": "sha256-gDfPzZEt7zCRG0ZBHuKNE1WmRX4FER1DVND+wzOq/Hc=",
@@ -4076,66 +4083,66 @@
    "module": "sha256-4SY8Ztrr2rlHntzFqgsT4bv1t7EeREyIE1z3eImHmd0=",
    "pom": "sha256-04muUHpKblpkqqJ0HU7uoU7BV6YoBoFz5EvS3NZLgQY="
   },
-  "org/jetbrains/compose/ui#ui/1.12.1": {
-   "jar": "sha256-tr7Kzb2S6oOIUaC/DZVSvHTw3zsrrTlOdtxUehzkEKc=",
-   "module": "sha256-5RdM/kc0R80110Lzu7hwPATO/5al38K46hgmAW5vZt4=",
-   "pom": "sha256-/dvxAamvtlPwP+uzwx4RN7uuyGko0pkmyrswGxmfkqo="
+  "org/jetbrains/compose/ui#ui/1.12.2": {
+   "jar": "sha256-ACaZtn/Zhem6+2eqQyL0sgNL8KmZjH69xISqYdCxrCw=",
+   "module": "sha256-eWTWladEhGpnseYRLFAglh/kkBBSvL+iU6VdQv+mQF0=",
+   "pom": "sha256-cdwDDaJff6W56oG/8Sp/jZ9eNgpo9ABUuCi8NsXoWe4="
   },
   "org/jetbrains/compose/ui/ui-android/1.12.0/ui-android-1.12.0": {
    "aar": "sha256-irrkFr6Ntb9YYbdwWh4bsDNppF0lPw5U1CFbnoCsftg="
   },
-  "org/jetbrains/compose/ui/ui-android/1.12.1/ui-android-1.12.1": {
+  "org/jetbrains/compose/ui/ui-android/1.12.2/ui-android-1.12.2": {
    "aar": "sha256-irrkFr6Ntb9YYbdwWh4bsDNppF0lPw5U1CFbnoCsftg="
   },
-  "org/jetbrains/compose/ui/ui-backhandler-android/1.12.1/ui-backhandler-android-1.12.1": {
+  "org/jetbrains/compose/ui/ui-backhandler-android/1.12.2/ui-backhandler-android-1.12.2": {
    "aar": "sha256-ZjqKIHI3mj3kRl19C/XsbQ0+CuHyGpFOA38clrVTZ0o="
   },
   "org/jetbrains/compose/ui/ui-geometry-android/1.12.0/ui-geometry-android-1.12.0": {
    "aar": "sha256-Dvpq+Nn/nI0okw3qvp7emETOLYzqtVLZ4jfKCEEuQSA="
   },
-  "org/jetbrains/compose/ui/ui-geometry-android/1.12.1/ui-geometry-android-1.12.1": {
+  "org/jetbrains/compose/ui/ui-geometry-android/1.12.2/ui-geometry-android-1.12.2": {
    "aar": "sha256-Dvpq+Nn/nI0okw3qvp7emETOLYzqtVLZ4jfKCEEuQSA="
   },
   "org/jetbrains/compose/ui/ui-graphics-android/1.12.0/ui-graphics-android-1.12.0": {
    "aar": "sha256-dV7fB0/CpFWtfDUwgEj7dt4XNqYgw31/6MPeFIbnSr4="
   },
-  "org/jetbrains/compose/ui/ui-graphics-android/1.12.1/ui-graphics-android-1.12.1": {
+  "org/jetbrains/compose/ui/ui-graphics-android/1.12.2/ui-graphics-android-1.12.2": {
    "aar": "sha256-dV7fB0/CpFWtfDUwgEj7dt4XNqYgw31/6MPeFIbnSr4="
   },
   "org/jetbrains/compose/ui/ui-text-android/1.12.0/ui-text-android-1.12.0": {
    "aar": "sha256-BuylwmP6wPfUA+jA08LrHWg3I81nGQHVg/FnW9GZN+U="
   },
-  "org/jetbrains/compose/ui/ui-text-android/1.12.1/ui-text-android-1.12.1": {
+  "org/jetbrains/compose/ui/ui-text-android/1.12.2/ui-text-android-1.12.2": {
    "aar": "sha256-BuylwmP6wPfUA+jA08LrHWg3I81nGQHVg/FnW9GZN+U="
   },
-  "org/jetbrains/compose/ui/ui-tooling-preview-android/1.12.1/ui-tooling-preview-android-1.12.1": {
+  "org/jetbrains/compose/ui/ui-tooling-preview-android/1.12.2/ui-tooling-preview-android-1.12.2": {
    "aar": "sha256-NddSRJn0EQJJ8h8U5RrtfKw2O7qWQBA5WJtMlPIIkWw="
   },
   "org/jetbrains/compose/ui/ui-unit-android/1.12.0/ui-unit-android-1.12.0": {
    "aar": "sha256-NHip0IGP3n3kG4RRJSHUuLVTbkCr7zNMEFsHyQP4ZsM="
   },
-  "org/jetbrains/compose/ui/ui-unit-android/1.12.1/ui-unit-android-1.12.1": {
+  "org/jetbrains/compose/ui/ui-unit-android/1.12.2/ui-unit-android-1.12.2": {
    "aar": "sha256-NHip0IGP3n3kG4RRJSHUuLVTbkCr7zNMEFsHyQP4ZsM="
   },
   "org/jetbrains/compose/ui/ui-util-android/1.12.0/ui-util-android-1.12.0": {
    "aar": "sha256-dtNZuHTY8M1PAXF8vv58s8wx6galDcptTZpTaOOkLHs="
   },
-  "org/jetbrains/compose/ui/ui-util-android/1.12.1/ui-util-android-1.12.1": {
+  "org/jetbrains/compose/ui/ui-util-android/1.12.2/ui-util-android-1.12.2": {
    "aar": "sha256-dtNZuHTY8M1PAXF8vv58s8wx6galDcptTZpTaOOkLHs="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.20": {
-   "module": "sha256-bj08jSo3U5PWQ5WIKsgMnDpE6QAIgBo0/ZmhPLzJa/0=",
-   "pom": "sha256-Rta8ERO77oHS2fef2vR8KEHiWeqNWUJ1YHNJMY4LxoU="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.21": {
+   "module": "sha256-57xh2r1DgfSo9Tx74wv7XMzZca8n1Vt8ObCjeyi+8k0=",
+   "pom": "sha256-aoXA6P6zVYbPvHI9+liIIMmQOreGXWZ6+AQz07jWE/A="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.20/gradle96": {
-   "jar": "sha256-iqxYnvPHre0G3eZbhIBBrZEP0r/tR7BjxJ5DozUZJks="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.21/gradle96": {
+   "jar": "sha256-F7fTXlPiP0gg4PufOtcferRjlw1ovNi6f41xSYtQOV8="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.20": {
-   "module": "sha256-z+b7GvP32gFCjvS/Tjjhx2Y39OEIrCLxXf5Mcz30CNQ=",
-   "pom": "sha256-hNf44VqoBKyjrKzueQYGbj9n2YwI/QJ9Eh8QLociBtY="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.21": {
+   "module": "sha256-MJC06HMFTNwpmRrpTJL6Ra+0wUXUYEQdgDuvbvFlu7g=",
+   "pom": "sha256-bhMeAkxZd1A7f/HyCsQz8zMqUDQpZduqJR/2D9A42lY="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.20/gradle96": {
-   "jar": "sha256-DAUIJdZWVNCsj2upQJ+6gk+HEA3wDnYwAkKr/pobmJ8="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.21/gradle96": {
+   "jar": "sha256-RKB7kgPrLHXOstMzJ/ibmR8tNQlalqDxwiSgEsVGU2c="
   },
   "org/jetbrains/kotlin#kotlin-android-extensions-runtime/1.9.23": {
    "jar": "sha256-8Gn4ePD840pbgRFk67PAaiDRWxBhFZPSnVtLDoVeAt8=",
@@ -4145,9 +4152,9 @@
    "jar": "sha256-+RXIRRlfxd7f6JMFfPpsuAalgZ9Gz8pAir70g4F/Ov0=",
    "pom": "sha256-ymWInSprXzNgNcNFj1fL23PTAJWPJqa/UL/zELWRi+8="
   },
-  "org/jetbrains/kotlin#kotlin-build-statistics/2.4.20": {
-   "jar": "sha256-kQrJB92873sAvipydV4k3rRGRqr8T0jtaZFu5bBiZ8s=",
-   "pom": "sha256-GEr5rBqvaNDJaHVGXp05iSZYbYMRmrv+G+WXk5i4kW8="
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.4.21": {
+   "jar": "sha256-+RckmZf+SNHrEgSQa0yryCML8yodn7OF5SMRrKpuvGg=",
+   "pom": "sha256-Ssn+OicGn5rYfcNu3hX8BjNWY9SuRvrAmha7CQ4WA4w="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.0": {
    "jar": "sha256-ZpFzNUl/mrdaNsNLPZC60ryNwlbDSyQT7NDJRn/PWX0=",
@@ -4157,17 +4164,17 @@
    "jar": "sha256-OVPSg+dxDJkGcuQDqH3zk9lyapvz4XIZTrtcM+Bi/LA=",
    "pom": "sha256-eCQqlED5JADq89+NIQitcG9mmlMSWEWn0x0998TeRDk="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.20": {
-   "jar": "sha256-R6Yi3OcjGxkWM0tpoAvBCUrfZXfmSS+fBrPZwkUP5Fk=",
-   "pom": "sha256-6M2f/X0IhroaF5XL9KNKBmgfGEqlDyVobv/u+zwfVvU="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.21": {
+   "jar": "sha256-xc1qSb0HK1Ka4QgJERwWp6oPkhR+ldKINUAX/WV5lGE=",
+   "pom": "sha256-S5CeQtVSQlICeNU5fsoe3ViSH+EolC7v+VptonnC6yc="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.10": {
    "jar": "sha256-zcxQ2AFvQlDn3GGCLyjyJ7qam30/nrVQPDFesSGI2VI=",
    "pom": "sha256-oIGnlvgormRLWZUPByzQC9ZKx08SsS6DA5najeLk+jQ="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.20": {
-   "jar": "sha256-k30pYfwLlXpQw9haFPzBvQWF8iKRZBNolbYjaRZgybQ=",
-   "pom": "sha256-+On2R6AL+8I3493/OJGy1OSpR2EblJKBZY+Dbe8wQAI="
+  "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.21": {
+   "jar": "sha256-nnG6ibbSbkagh9T4tkvC8Kd0KC6nefwIsmUn0KgNT+g=",
+   "pom": "sha256-nZtGJ9W3u4YxRXBhJ18hUk2HS4ZVUK3exPOwKdgmWBc="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.0": {
    "jar": "sha256-UWi4ZpRfasH/y21MiM9YJJcklGnC5KTq/AvNNbWiZKk=",
@@ -4177,9 +4184,9 @@
    "jar": "sha256-eByVoo8FPe0tGDuBi9rpjbPW0V68BVXOz2SAD+oAOzs=",
    "pom": "sha256-rabst8tUTvL87nPiUsMfgMjjQsO9tRu5mZ/lf+wEH9I="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.20": {
-   "jar": "sha256-J30qzI99vvNk3KM/d3uc7q9f2APwdlLCvaFOFV+DB28=",
-   "pom": "sha256-ivUu+ohu7UXFTVaLaS4zm3Ddx8dovumrnC0vlu2LsOE="
+  "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.21": {
+   "jar": "sha256-0YSfm5gDP1MzkFQJB0ypDmoOFyWM0OuL76R9eV5pWEE=",
+   "pom": "sha256-V/PEMN/sLldbsbZAVUEqzhLU7V2aAuuXqF3Uf1NwHvE="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.0": {
    "jar": "sha256-B2wKf4TTA/HjkHdEEMhni4tYT6o/ZCQ1+T0uToHavnw=",
@@ -4189,9 +4196,9 @@
    "jar": "sha256-SjL2NSLvRyavve4Xg/BWmEmavHpeyt46bK+j5AdFYu4=",
    "pom": "sha256-8bQxw3cX8NRyzQU9yB2JMgTLWSgPgDXWNvU0vHxdjbQ="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.20": {
-   "jar": "sha256-aPtvJmpmRjobo925m5bl6yAqsZpcpOO1ba1e7GJkHH0=",
-   "pom": "sha256-ehOrLYGKXekq+iMASqm67ZlnG7SFU7cJjPkg+nhcM1E="
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.21": {
+   "jar": "sha256-MVKz4fuqTUjzaBc0osDvxDg1mkjIo8XKwA2HRnDeE3c=",
+   "pom": "sha256-bvXLkOLY6nX6+exmjTBra+dijxHr1Bh4qCyuPhfb7fs="
   },
   "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.0": {
    "jar": "sha256-wrJejByT7EFrpDJ/XjHq7A8MiEckG5NT4pS4253OVk8=",
@@ -4201,9 +4208,9 @@
    "jar": "sha256-kwljii7gPmvenvS3REBVqUuEq5BlY2ddcf+a7LZNqRM=",
    "pom": "sha256-w6209m+/qoQ8AZtALSx+XwiA0ylWvY3YQCKUYXclEQI="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.20": {
-   "jar": "sha256-z5cWFDBoP7mvltxqcBf/rh/oc3uA0S7uEfL+Pnb43tg=",
-   "pom": "sha256-Jp2YzExoZwwR5K60BOHHxvMbeCMhkI1yaLolzSNtWbI="
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.21": {
+   "jar": "sha256-7xlBnHZeeshARGX6Amyo/E27ioIt4Px5qlPI3OKfHQI=",
+   "pom": "sha256-4WINKxgxnPdJXcZ2l6sDuiOn1tnaaFKFiEp6iqCK6JE="
   },
   "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.0": {
    "jar": "sha256-rZYIFSdA6S2Uoni0/yyoLEv1/47yGSIOPAeutVRjjO4=",
@@ -4213,13 +4220,13 @@
    "jar": "sha256-noadZlBFcoUvQhvLFiXA1WTCs8jOy/bNX+9+fzPgAT4=",
    "pom": "sha256-GAc4diyJQcTjDXF0qSBxlVvYaVhzMteF5hORFnyCvFo="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.20": {
-   "jar": "sha256-zEZ8W2Pap0Qda/ty89VZ1og2zmHNv5/I4eOnbsSIPS4=",
-   "pom": "sha256-RWaUYoCXH+jWeZDug0gK9IDoRlkPMlpAlR9iZX4mpAo="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.21": {
+   "jar": "sha256-dc1ZVkBWl1WeaSXrxYCESaLhIALU8BcnUoGtPUwMeYU=",
+   "pom": "sha256-YZ0XyIUyGUnqoWevCELK2Peqg6SpyhBR5d4E0RpsD0A="
   },
-  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.4.20": {
-   "jar": "sha256-5vwQH9C4WSkR3lf5anWwngthWOrMvHHd1sqC4F4DhqI=",
-   "pom": "sha256-QTvHy4LUnQIOP8ovbLnpBZVLUySoa7lBuRE92DvXdnM="
+  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.4.21": {
+   "jar": "sha256-Y09cF77VhUVIII8pAQcfLq1Zk/+tJbNP6hZo7p4xS1M=",
+   "pom": "sha256-1a9qp0POD6lAsASmy9F3fbCnYxnh2qH97ZsDw2GqA6M="
   },
   "org/jetbrains/kotlin#kotlin-daemon-client/2.4.0": {
    "jar": "sha256-9Ubws2mcSYTzIN0DCA3gXK1hBkIIuo833w0/j0p/0Uo=",
@@ -4229,9 +4236,9 @@
    "jar": "sha256-o9GlhU/ZJ2beHKN/8AOoItPaIDmQIAg4TdH3N189XPk=",
    "pom": "sha256-9t6eOg6JrdjgQ/p2hm2aL/EPuHljsTljd7uwDCKf3m4="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/2.4.20": {
-   "jar": "sha256-iVMnVvwlj73hd88WVDg/FRJ8BI0XUlFBySLpqglp2Zc=",
-   "pom": "sha256-N8/2auNMkk8Pc4EG7rcjTnrOiA8ZneM2Lpk/SYcCWtw="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.4.21": {
+   "jar": "sha256-CVkDxMRxO/kaVi0ibXugRkz1Qk52NC1Ife7ElEUasps=",
+   "pom": "sha256-wvGAZfoY9eku/xTzQCnk9wBSARBwZVEgeWrbznFnrWU="
   },
   "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.0": {
    "jar": "sha256-ODCTr14HhDW2AEPRm/qD62GRvg9NE6KPscig86sk/mY=",
@@ -4241,72 +4248,72 @@
    "jar": "sha256-VH2Wmi6rYC/gvf2fyxtWOlxtMAmdM1E5TWQn66gohGc=",
    "pom": "sha256-RO0aSQpLZGMT/AvCaDiXoerE2Ma1fAgl0+gfp8o3bTU="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.20": {
-   "jar": "sha256-7vcs+PF+bZjTPlt8fhyrMaHPX8NAhN1eVj57Hz71NDU=",
-   "pom": "sha256-ymMc58fMKo7LR9NGK0KQBMHNNIhDez9znjXq/qIDO/s="
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.21": {
+   "jar": "sha256-ez7yRnTlvP/K38TkMgLqMUGUk57LzdkKR3Cy8bBODQc=",
+   "pom": "sha256-lSNqOn6ZU1ReL/fG3A6n/+snVgAA8gq+idxTeQ/sPH4="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.4.20": {
-   "jar": "sha256-/UANc/Y17YOHXnUJPEClh4QNSvOZ3PaTEjm6j+Rp74U=",
-   "pom": "sha256-2QPhsbYzzdfIXlV6RCawx7hYQGWkb+YmgmpNo3kPlF0="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.4.21": {
+   "jar": "sha256-XDhrD6KHWESXsH1ir5VOMNBZB+bahnIhEk0LuTaYm70=",
+   "pom": "sha256-sPa4ejXUvnrgblVO/bJh6kvF1Z+igsI+4oBh0wgF3dY="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.20": {
-   "module": "sha256-S+o4mdraVBweSCJGslc2eOrt9hGvfxZ0zgoX1cPv/cA=",
-   "pom": "sha256-Jyo5y/E/uBX8BQlDeIy7g7k4rqVNgagdavhhudwTomw="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.21": {
+   "module": "sha256-uK4cnuWXYUXU/XklAS5WmeLfXff+lhO6xB1ZQEpY6BU=",
+   "pom": "sha256-KnfqRcIebOBqzp8lEW2YnpCQjaROtwH/ftp9vNunshk="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.20/gradle96": {
-   "jar": "sha256-/J4Y+E8aWAVTKTL1KT7BESF2kmOzlmQfd557Z/tCUKY="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.21/gradle96": {
+   "jar": "sha256-Q7jHPz5PEjsaXkvI5ivZsljfqEEp5lZL67A8X62oTSM="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.4.20": {
-   "jar": "sha256-o6VTUoeTBCjsvUoybLnX18R36fGoHpVzw8lzlAyPFHc=",
-   "pom": "sha256-0Fnazm5282gIzpToWIpgMyRxbQd2e8h0IGA2eUujvQU="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.4.21": {
+   "jar": "sha256-RVnZLFwXWKPh7FcogisFmy60rr7xPHAe6Gx2iKzxZNU=",
+   "pom": "sha256-PG7/IWbrRqhHS3vMyqfRylB0JgyGbMS7K6NnghanvBU="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.4.20": {
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.4.21": {
    "jar": "sha256-CGc0SEx+3xmmIKsaYX0JfEDgO8UmAud4QOpevWOA5RQ=",
-   "module": "sha256-eoyNEoeCtPRrXYMcftolE9hx0yGkg6Q6rb53+XIky2Q=",
-   "pom": "sha256-mUlQhQWs3AmtK2eyR+O1i1dJ86nOh/mSBqXkyPCi+cg="
+   "module": "sha256-3dK7jzGafEaLovtaQEt5XGngZr1a0tVltHuG+iozdgY=",
+   "pom": "sha256-fN1ptF14bsCXunuUbNvH1ac2SG8/WnoY9DGuhsyHIjA="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.20": {
-   "module": "sha256-iojPUt5fucgpcwsPWuwfzTVjPml4ceJWIw8JkDx03UM=",
-   "pom": "sha256-k026epd6F8AI2sbIZwyMhlGakc7bdZuaj3cEAAXpXcU="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.21": {
+   "module": "sha256-pBKuyru0DH7S+tUxHQEU1MoOOpaQZYrTxMrtYZ5ADZQ=",
+   "pom": "sha256-ITieEcdO3FUrBhW7y5bSRz3O2SYX6qtZbY11V5GPbhc="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.20/gradle96": {
-   "jar": "sha256-b0lojyxnFdYPXcUtTBramSzkvtYFPRvW5XnJOS17oO0="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.21/gradle96": {
+   "jar": "sha256-0KEZEpNsiAHxdzpH6PxRg1pqtWjXPk4dGIKBlVp/V1s="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.4.20": {
-   "module": "sha256-bfp9/aYZrSSOQTzzE8MTcF2wqg28QQs6jg2SKs+oLJQ=",
-   "pom": "sha256-cLBx3EB0mVB2yXx0l5Lrz/afEOY20eLyxo3g3gI+Ajk="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.4.21": {
+   "module": "sha256-BPanOiw0IXrDFZm47V/yS4Xr1BDTIkLrJ5ZceyE/VsM=",
+   "pom": "sha256-YkwMhps/zxZlr+ycXFGoB74KjJg5MeuxiFSN3NsFV4A="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.4.20": {
-   "jar": "sha256-4TyA8vlq/ON9d253roovXE08cvSwUmJxaUs2eG8n0zE=",
-   "pom": "sha256-se21AYPUVJrQ+0SUmFNatBhtSR2GrTFeAYe8ufnHSW0="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.4.21": {
+   "jar": "sha256-YuvjL89pYAElsoOI8KgHgSdnhNkOFNMzu9UIC0gHIgw=",
+   "pom": "sha256-GGpTzm8hjkNHKAjcMsq2J+GcFE3yUXOYeUvbU9LfFKA="
   },
   "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.4.10": {
    "jar": "sha256-xeVDQS+Boy/0YRqIbhg5n6WvoVx34+8v3A+qOXrYq84=",
    "pom": "sha256-vr3VthFajTd+3Y0A6MHUz8rL8rwL27ckjUPFx6Gbr6s="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.4.20": {
-   "jar": "sha256-ICUjHsgskytWElkWsdTkEWPTLTwFgW3ZVGFpoQTX3T8=",
-   "pom": "sha256-J7G4fUY/7MfyfrhZNmya/Rn9ek3A2H/PcLfPPNg8ynk="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.4.21": {
+   "jar": "sha256-L434nHVntvcyuD5xhK97ucA57NYpDAgF/gFdl0O7XPc=",
+   "pom": "sha256-X0PXyuVBBM8KzA4Pnbzg8T8d8MATglaw8ymfX/HgSgc="
   },
   "org/jetbrains/kotlin#kotlin-metadata-jvm/2.3.20": {
    "jar": "sha256-FyZLlpD+7TSqi459VW+y55UfaABGLxFyQ/upYgEBT30=",
    "pom": "sha256-DF/7/5dG1Ca56GasBWviiSizGKJc3FaDkIHsRJspzZc="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/2.4.20": {
-   "jar": "sha256-dhP6L3vPqJMQIEH/pXVn+zmMMaCFg0owBDwJ5SIuIzQ=",
-   "pom": "sha256-RTugcciRZcvfyHfKczpPOMAfwvSJTpolnXZR8Rds2Aw="
+  "org/jetbrains/kotlin#kotlin-native-utils/2.4.21": {
+   "jar": "sha256-4YWL8ftbuxc4xPoPnPtQK5Ecq/MTpd5MrmhtbFDXSBQ=",
+   "pom": "sha256-mIIVYRPZb3kREBpyHM4q3v4sjZrMiET7Y5e4UjU42zc="
   },
-  "org/jetbrains/kotlin#kotlin-parcelize-compiler/2.4.20": {
-   "jar": "sha256-LjVgyrgzNEUVxBob5v5iHkEU03BBxlLzU231cWYujxE=",
-   "pom": "sha256-4OH4iwcF2g7mJwnXAOGst/QnupKZXqLbLXerN22IOJc="
+  "org/jetbrains/kotlin#kotlin-parcelize-compiler/2.4.21": {
+   "jar": "sha256-pYuoyUv1lqpSRueMWnawwS6dvDF26E4VTFx6xQY40GE=",
+   "pom": "sha256-xWqYr7xlAt5segU53FDs9U1Eya5rdw8J8+Rhewnb5yk="
   },
   "org/jetbrains/kotlin#kotlin-parcelize-runtime/1.9.23": {
    "jar": "sha256-0IGHmZPtWS2zMynDLbMJHf5oQbJY2rd7ggXaaVGjfGk=",
    "pom": "sha256-b6RjynGl3woQPHEYUQKuT/wBMWWES5H9JhgB0Qv4H34="
   },
-  "org/jetbrains/kotlin#kotlin-parcelize-runtime/2.4.20": {
-   "jar": "sha256-z4r/+eCQGBb6i6cDwe9m2Njx0xqcTuQRwvZLL+5pEGw=",
-   "pom": "sha256-BfEV0SAszpOeZmcU0a9M6vU5ktpcMtpj60s8VfQCn70="
+  "org/jetbrains/kotlin#kotlin-parcelize-runtime/2.4.21": {
+   "jar": "sha256-P3YSt/KmWfDsUgT1MyZsCOA+eIihEpQ9kv10D67+oTM=",
+   "pom": "sha256-ILF0HPxTH/iKG9QzBL2Q0PPm1aga9LsCwsO2tSEa2V8="
   },
   "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
@@ -4340,52 +4347,52 @@
    "jar": "sha256-9KWzDC/fvjhrCXEBt5idvuo3Q8BjlhNmZHhOCOFcaJk=",
    "pom": "sha256-7c8OLNcJZGxOWUW+DwpJIKDz9BfzKHVnRqKdkrI7FZM="
   },
-  "org/jetbrains/kotlin#kotlin-script-runtime/2.4.20": {
-   "jar": "sha256-/FoZ33i+RF2E6DUuDQEJimqBgTJKpQxve/hQM46B4bQ=",
-   "pom": "sha256-3Q44RrYabWQTAJWMxS5Gk817R70dYmUF84Oy+dI63g4="
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.4.21": {
+   "jar": "sha256-pljPWQKhUloGwmSl5CtDfpemZ53e74ymQSRvJwz2oBM=",
+   "pom": "sha256-Ql0Wg6kD0IWhcYEikYJCrWrQJGx5KDeGaXOV5NOoyAE="
   },
   "org/jetbrains/kotlin#kotlin-scripting-common/2.4.10": {
    "jar": "sha256-1TmZgs2/WZT386cxr6z7xcIbeX2X/9cyi2LOpnAQMHY=",
    "pom": "sha256-GFY2qRwY8J+K+H+H6heIwtVfcqaIAhCgNlpaakTWGDM="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-common/2.4.20": {
-   "jar": "sha256-M4X38FmEpkiICbAVcn7KmuunmY3FmV2HtK5dycjUEks=",
-   "pom": "sha256-LPlaPK2QeLHmFh0rfOEUmd/rZMibdV7wqJsDgIuvK9U="
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.4.21": {
+   "jar": "sha256-Z4F+7uE9ofgn96ublh4wDCpsYSwpDf67Etsur88IE7M=",
+   "pom": "sha256-W/FXbxUZ707gezVHC/ebkh07AhK1K84uIzPojsVL4lc="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.10": {
    "jar": "sha256-FWxo/4FiUcnSl8kNd+fo5RPqrVlCd87lCjb67dvoiTU=",
    "pom": "sha256-B9mROoMxfCjKdwS+DBCaFCmidiNuQ76LmPh9vU0Cr60="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.20": {
-   "jar": "sha256-brjOHXO4kQeASzvfKVeR9SwDlMvhi837kBA67pVeocU=",
-   "pom": "sha256-VP5K9jrcx89PVn62ci4FGC9jdEOiY5T6Lvj/tkGQazU="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.21": {
+   "jar": "sha256-qaL0qrLQHr7DqLqRxMwHpFiSBYZzeOmIVPKj0Ozw8xo=",
+   "pom": "sha256-zw/TNOI/QdGljRx4S2Hoq7PI/0HzSMYxln+YyNawOdQ="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.10": {
    "jar": "sha256-Hc/FSV2MdJZvy705JAqcD4qza7T6rS6l/8AAxdd4UXE=",
    "pom": "sha256-qAtGPcTj3ldVXE4bbnNljUCsIVsniPTBk/VskbNJTKk="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.20": {
-   "jar": "sha256-2JWxgsTHvb1ojvs2Col/IYJ3TZHmxXp6y+styPE/X/I=",
-   "pom": "sha256-D6mJEAu1S5TOqSISqaHOtD741HhuJAWxel3NWQC8Wv4="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.21": {
+   "jar": "sha256-V5ToS7g7hVVAwRBZl6WWN0XXwV0SZUuwcwS7EVVkp8s=",
+   "pom": "sha256-WPEcp+0hLrJr+EQW7jmncUYY8Epd0RnAnTcIy7w893E="
   },
   "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.10": {
    "jar": "sha256-C3UYIZ2mm0J+Cz+EDxPigNueYag5x9P/CU3kYw3byfU=",
    "pom": "sha256-QDoSkR3HG0+kwuPcMFzZjg7z/qH6vOctCmVtz4kLN3U="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.20": {
-   "jar": "sha256-K+Q+Vr2vONsw+HNHrU9C6c1pyoQz5Xl4AUN5GTOwH6w=",
-   "pom": "sha256-4cUZl/TFETt09v24ermsIAjG0Z3WyrCYYXDP6rKx/ZA="
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.21": {
+   "jar": "sha256-8AvAU4ZdfChk4mCHzlC2Dui90w+aJSiQ0ho04105jxc=",
+   "pom": "sha256-+d5oz0nzViUv5K+RhfHdOipc9sojbaA0Uqg1E+Ij2/w="
   },
-  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.4.20": {
-   "jar": "sha256-IiHseMT41zZ9+am9QxDJFsXvcBUPtJ7qzyOPB082i1I=",
-   "pom": "sha256-CjT4ZvMeabCvgfzep0bLuX3MPZ/6/DPHKCKwvYHMc8k="
+  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.4.21": {
+   "jar": "sha256-Y7OBAYp9RSIXldGDARUPuAodAPMKrnvgVQq4b53dDOg=",
+   "pom": "sha256-UxIpC6+mhkirXeRIeTKFK+KiEqdi7TsQOEjvL6sc7Ec="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.4.20": {
-   "module": "sha256-ow0xg9UaqLMfCHuEzvkfOnTWsaJQkPNw32oTgNVQeuA=",
-   "pom": "sha256-Q4qZ+c1E/neWobiUswe14JRRNMgk/nTj9jvA9SWeiAk="
+  "org/jetbrains/kotlin#kotlin-serialization/2.4.21": {
+   "module": "sha256-0jYPNTq5rE3IS/vIyaHTntabqX61fGhiUhPoZ7ZlSrw=",
+   "pom": "sha256-jxY5Ij4YCWkq/zt2c1ovWBj3Gd6w+/iZkb8ooeq/R54="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.4.20/gradle96": {
-   "jar": "sha256-6NAk+H5cwK9AKrJLaaxfQUPW6Dgts8CMx/inJCVErN0="
+  "org/jetbrains/kotlin#kotlin-serialization/2.4.21/gradle96": {
+   "jar": "sha256-9bb1/fZOx65XFoFunne6qe2mrnYpHKF7OP5CQemarTw="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-common/1.8.22": {
    "pom": "sha256-pysR3wi1Mi16Xo5iB4nuPkz+846GxDDn0RO/qeVMWB4="
@@ -4394,9 +4401,9 @@
    "module": "sha256-6Y6oxE+zaCDQG7iwAxaOI6IhtAHLQyVtcjo/C3fWFsI=",
    "pom": "sha256-XZfiDNWGLoR6aYF1uTno3Fxr11vtmZ1vPU6ghIESFsA="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.20": {
-   "module": "sha256-FSGIFpfttF1z8iPVPlFk2lJ0IPHtEvuqwVvxgbZtXpI=",
-   "pom": "sha256-LEyUjLJqnIdHUPevqFau6vB45dmNpaKl+FJFjlMxVoE="
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.21": {
+   "module": "sha256-rq5PJGiOHdfr7mSKsrEr5oXL4z6ccrwUOXMKeU1uLVs=",
+   "pom": "sha256-YCAuh/OAVQGHZZTDStpja30zekYlFu3BOEKKbOEpbBU="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.21": {
    "jar": "sha256-M9FI2w4R3r0NkGd9KCQrztkH+cd3MAAP1ZeGcIkDnYY=",
@@ -4444,61 +4451,61 @@
    "module": "sha256-HASpjxIAyHBdAV3wiXchFYnuy8h88cTG0oqSaC/oRG4=",
    "pom": "sha256-n4HyXpa5GRUzkt7VO9MyFudmJJCc/QgKPtsnjUT8NPA="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.4.20": {
-   "jar": "sha256-IibeRj0wnUpVAKSBMgs96lFaaYHcrh3vUx+8FYiE4l8=",
-   "module": "sha256-r7KAUqxsPWBcD2YYFuplPgc+sDloL+01v6bNxwTAkRw=",
-   "pom": "sha256-vWmzgtuo4reuOEY3XrLxOJAX65CJhydwUa5OOs7IyTg="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.21": {
+   "jar": "sha256-vYJQIQWEy2WYR9zpzaZg+OmQbl3vf7686pPcbctqiKM=",
+   "module": "sha256-A7DfZ8DNdKlIpFxbA8S7z7MaubmHn7OArffBh7ZZS38=",
+   "pom": "sha256-uSsj7JxESyV4uYUkR1Ze/HLCSz6ne0w79OZE9oXu7wc="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.4.20/all": {
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.21/all": {
    "jar": "sha256-dNnXzxErvz0UYSu5+4Z0VqCuNjmNMw34F48N5Cph9HY="
   },
-  "org/jetbrains/kotlin#kotlin-test-junit/2.4.20": {
-   "jar": "sha256-ilxJj6PMBPRRSYzU/51dgcxunwjWtascs59tsJ6mnR4=",
-   "module": "sha256-LuOa0kMH4HRctITGtFgu/nIGY1GdFUyoZxdGXz4g1So=",
-   "pom": "sha256-MpSdereZ8BlCZcK743Cge5aOt7IuUnsf3Z9dthjzfsE="
+  "org/jetbrains/kotlin#kotlin-test-junit/2.4.21": {
+   "jar": "sha256-7ReNy3bqlKzI6TFxeCE6ZQkvTs0BM7p0iyPEChGGXr0=",
+   "module": "sha256-tK1ItasOjzQ3H8s7KPCJghPq2U/EJVTSm4zrO2aPFWk=",
+   "pom": "sha256-eO+qM1KpaqaPzCZehxVKagsu9v/Z2iKLkxXgREful/0="
   },
-  "org/jetbrains/kotlin#kotlin-test/2.4.20": {
-   "jar": "sha256-+igdZXiYo09rDHOD83TwoBYeYbbOoAlfE12RdyHWPyI=",
-   "module": "sha256-DTAI7vPikxUkMI4h9A74ihzVS+HV/c/AKkzfJZn+LQw=",
-   "pom": "sha256-GssrszBMcGZSXZLbB9j19e1baUucm4EEpviddcyu+Tc="
+  "org/jetbrains/kotlin#kotlin-test/2.4.21": {
+   "jar": "sha256-S0P0Gb9Bqe3gcJRlLbl7UDSYSozcZC88Wyv9R2f242U=",
+   "module": "sha256-kHPEUbrq205O6BN4imnzf2F3gnjZtFg9QpLu3q89a6A=",
+   "pom": "sha256-RPI7SGxKAFsZy29+SnV0OVu9GIwWmZ/xUkVazAC3jv4="
   },
-  "org/jetbrains/kotlin#kotlin-test/2.4.20/all": {
+  "org/jetbrains/kotlin#kotlin-test/2.4.21/all": {
    "jar": "sha256-UdIWB5O90UU5CCmlug3OtF9eApJL5KrGccORLkr8jJI="
   },
   "org/jetbrains/kotlin#kotlin-tooling-core/2.4.10": {
    "jar": "sha256-WeowU3LjordBd2Tc/s9kUGag2bF5KrQK/RXBzIU1tYo=",
    "pom": "sha256-WQJIMoqGPY8ADvBjrA7otEg/UtPiL6UcokPOf2p4x1w="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/2.4.20": {
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.4.21": {
    "jar": "sha256-X8XbCDgDIyhXQI7VwlvMMHxwOwS972yyw06/TbYRpiI=",
-   "pom": "sha256-Kd157SvB5k9r/VzPDBM2xrbBHuKmngxYXj+tL0W1Ml0="
+   "pom": "sha256-smsctkgAAVGdRlBYbNxgVOotLUhv8zJDHFQ+uPdvQc4="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/2.4.20": {
-   "jar": "sha256-lE7b7A9EOLQJmegYcvawWwYEq6xu0R1ywnhG0Zg18kw=",
-   "pom": "sha256-hA+IjzYPQ5XAln4XYguW2LDPUYDv4qIU/avU1mZ3Zls="
+  "org/jetbrains/kotlin#kotlin-util-io/2.4.21": {
+   "jar": "sha256-WCEXXyRXjKjx70BbyYKzZo8/QPGl3Si7MoPdUhWpItE=",
+   "pom": "sha256-oW+JiqjGhtwLg9VWrErez8rbtmYspUf8p4Ar9TbW09M="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.4.20": {
-   "jar": "sha256-dQJ/0FOllKsf9kqjYMsdbRPpp+N3VYNQi0gR4DM4I9g=",
-   "pom": "sha256-kMXICSlVpgGJjHT32uOUX7DQQdUZHQCbq0HVMPhAL08="
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.4.21": {
+   "jar": "sha256-pH+IO4L8O5n+PWZkmLIjEmKK+1zBubJugYgXW+LaYGA=",
+   "pom": "sha256-oPfzFcn2C1NFjMHgNKfFXhdhnOfbUdtD77fTzay7XGw="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/2.4.20": {
-   "jar": "sha256-Olj5qCN44T6lBFJm3iwJqOWgXETdkhMcSoN5T9PRzso=",
-   "pom": "sha256-f7BR9Hu+AfMYofQ04qftYaRG/Mek08y1pEwrUQWw/Ws="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.4.21": {
+   "jar": "sha256-8B951UlolB36g6Ulrhc76TRgu4WwvyzJ/wb26whkaR4=",
+   "pom": "sha256-l7WUld6Sx4nGlj5OcNVUXOzNLw+rZ9fOcvfFqHuUgDA="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.4.20": {
-   "pom": "sha256-87J5EARcHh4hy0jWin4XfqGko92kZ+VGwVwwucCYGHw="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.4.21": {
+   "pom": "sha256-jggHPRIxguacB9JMbcp7mMxTo3cHpzpq976I44IYtCs="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.4.20": {
-   "pom": "sha256-d4zJfOdj1Bfhp3kCcpPThtdWRURg3emmBSeiD0DOMoU="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.4.21": {
+   "pom": "sha256-dY/o3JOh1wP9l91nxtY3FAgIfBfKZ5bMlgEREfPfcWg="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.4.20": {
-   "pom": "sha256-ntGwSpnTgkOhWkKzfU3EuoTKd/Ndd8CBp8IgjUOeEiA="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.4.21": {
+   "pom": "sha256-7mZxKxAG6XFjbxFVSvY8VoNcrzFTgs4j5U9Z9bi51Pk="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.4.20": {
-   "pom": "sha256-GWSbjGKuLkOQ0Iv3Ymj/+zBiKN2f2DfnK5eolX47sKw="
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.4.21": {
+   "pom": "sha256-7GyjlPH/sJ9S/yyR21cCmLCJqLPoFWsV998uKuBItiQ="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.4.20": {
-   "pom": "sha256-ENzTzOnxT/+2TcHmdGtv+8tYEWbpQE/CFUkYYhj5kWE="
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.4.21": {
+   "pom": "sha256-hCCudAU0KAqg0OuFlb7HfdDvA+SPwdBEqk1FRykwtyU="
   },
   "org/jetbrains/kotlinx#atomicfu-jvm/0.28.0": {
    "jar": "sha256-OVduxGuDQS/3opCdJMzLupBADpH5qmeyUDCbwIcuz1I=",
@@ -4781,20 +4788,30 @@
    "jar": "sha256-fjcoTjO1swTuYXTcqpLblJslfMTImRyoZefa9RE9gnk=",
    "pom": "sha256-M7lsUL7ccqirVffzfSN8X+MwugWvMRZHeKGpgP1N3E8="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.150.1": {
-   "jar": "sha256-kgwcsDOr+3kgL59FX7hkkb7F5FwVbxhsASWxD86X4JM=",
-   "pom": "sha256-2t5MaGRtWefa0ITlIK/ISAW4VnYUaFHETqyi/JzEj6g="
+  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.150.2": {
+   "jar": "sha256-xsH5+jdGT9C8ym5Iams1MHtuJDYZnenQCfh3Eh3hxcI=",
+   "pom": "sha256-D34HCl4fUKQOoLAIh03VSNwD1kIU72W6B5sUGnZslzI="
   },
   "org/jetbrains/skiko#skiko-awt/0.150.1": {
    "jar": "sha256-u2EK2ihQnr7jpiPARpr/NmVon77HPRGAVfPb9aNyEfU=",
    "module": "sha256-+AH6sle53AvXLZyc8JwwXYwm5ugD4GL9gL6k0jO/jFI=",
    "pom": "sha256-+md/vcKkkSlXhWtcrugtdGHkZPkv3mZMzpxgkdyj37Y="
   },
+  "org/jetbrains/skiko#skiko-awt/0.150.2": {
+   "jar": "sha256-azap2akx9bSu3Dcirp52nRPpRajxi9SANA5iXqEOAXE=",
+   "module": "sha256-5XdN+f2zldms9u4k1hYiJnX5cy4I/Wpqliw5IKvwzhE=",
+   "pom": "sha256-iuwJebalJB2bZXetURncX5FipZLy2kPODw6EmKs+4fA="
+  },
   "org/jetbrains/skiko#skiko/0.150.1": {
    "jar": "sha256-f1EAu0qsmf9LiW3fWlnoxzz+TA+DxZUXYqCPhIVlqKg=",
    "module": "sha256-CxLkSe9Uyod3Gj7Q6EQvuvYp0mScYWReYafvaY8AHNY=",
    "pom": "sha256-eJoOVzN71/xJ7dIqcxGSQIwIGvW9BIeFYQs13jpOFiw="
   },
+  "org/jetbrains/skiko#skiko/0.150.2": {
+   "jar": "sha256-f1EAu0qsmf9LiW3fWlnoxzz+TA+DxZUXYqCPhIVlqKg=",
+   "module": "sha256-yQ1wmadSo8btP2mbGZrpd8niKrrlgbfBpcRDcpMXX3U=",
+   "pom": "sha256-SLvV34G10o2rVs0WYRPu9hZavhrC2P6iE8KN+26SDKw="
+  },
   "org/jsoup#jsoup/1.23.2": {
    "jar": "sha256-6djIVoVmgEJ/CW0VbwKkFCiZhckwmY/LUZzlvjm0IAM=",
    "pom": "sha256-P/KL6v1ITpw0XgdJ1pfSqjHyms5UtdTaToN15tj+GAI="
@@ -4938,22 +4955,22 @@
   }
  },
  "https://www.jitpack.io/com/github/beeper": {
-  "matrix-messageformat-compose#messageformat-android/da7f5358377a851148a90a9a3b70943ff9f6886d": {
-   "module": "sha256-tu3vWbp+ylBMcokCXU/CGA6HbGXYWvCFa8uEdOREd5Q=",
-   "pom": "sha256-Dk7fIy6lsMw68cFCMIfytkFCqvOSoHTb7Zj9KQCtQHE="
+  "matrix-messageformat-compose#messageformat-android/cdcb822431691abccad09c58ef8c253b1208375b": {
+   "module": "sha256-qwwv62/KvGzOJhNXpt7MY+y4s4JzbXlckDUVKUbz3YQ=",
+   "pom": "sha256-CiRlw2CAu//j0NWumIzJmM3EuKBaMDNWyXltmyXdWWM="
   },
-  "matrix-messageformat-compose#messageformat-jvm/da7f5358377a851148a90a9a3b70943ff9f6886d": {
-   "jar": "sha256-z4ymUJz+fOLgC0aoaFecqMFWZKxelkSIETxkU8PJIqI=",
-   "module": "sha256-JXw3fjhC5wmZiUvcP5vwSIrzjivQm0A7hO/ftkMd9Ns=",
-   "pom": "sha256-PtpDDdAMg5gUx+FmHnBCNEjioNE9D4Pnxyo/id4/WcY="
+  "matrix-messageformat-compose#messageformat-jvm/cdcb822431691abccad09c58ef8c253b1208375b": {
+   "jar": "sha256-7NXgjaMomedo0uhuQ0+m5EMh+K15fTp78FctUtT3Qk0=",
+   "module": "sha256-BimBQbFzKmiQKLfxHAUe+H28c4hAtFRG2CtH7dmEa2w=",
+   "pom": "sha256-yXLJnt0sweu73SlH6et3rli+woPZ4W2/413SIOSgKug="
   },
-  "matrix-messageformat-compose#messageformat/da7f5358377a851148a90a9a3b70943ff9f6886d": {
+  "matrix-messageformat-compose#messageformat/cdcb822431691abccad09c58ef8c253b1208375b": {
    "jar": "sha256-swtSuuU+MpS8OiDuKQqxIvX8j/5M1+maux3D93XE8j0=",
-   "module": "sha256-kIg65ZcrJFiV2i0d36THUI6rQUGBb7I9NEJvaDa3H1U=",
-   "pom": "sha256-uj7nQDYjhx6tBc84r0SaXayNQT1CtUse7IsXCs/IWeo="
+   "module": "sha256-q/vfB6Hmu6d/fPFBgKaj4CLPGVHQjVWoKLpcVRoiKfw=",
+   "pom": "sha256-+mnGh9wtaoOJel8RVKfVd6evVuNvUlo/hO82ZHxs4uo="
   },
-  "matrix-messageformat-compose/messageformat-android/da7f5358377a851148a90a9a3b70943ff9f6886d/messageformat-android-da7f5358377a851148a90a9a3b70943ff9f6886d": {
-   "aar": "sha256-2S9j7WmjHETa0HlYeIHfEI5mMOrvRc65xomXmLRO0Xc="
+  "matrix-messageformat-compose/messageformat-android/cdcb822431691abccad09c58ef8c253b1208375b/messageformat-android-cdcb822431691abccad09c58ef8c253b1208375b": {
+   "aar": "sha256-39nah/2R5k/udZPIHqsdhlBFch1yxVgldtyYBX8WnxE="
   }
  }
 }
diff --git a/pkgs/by-name/sc/schildi-revenge/package.nix b/pkgs/by-name/sc/schildi-revenge/package.nix
index ba91cd921ba3..cabc53b7c7c0 100644
--- a/pkgs/by-name/sc/schildi-revenge/package.nix
+++ b/pkgs/by-name/sc/schildi-revenge/package.nix
@@ -14,20 +14,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "schildi-revenge";
-  version = "26.10.10";
+  version = "26.10.26";
 
   src = fetchFromGitHub {
     owner = "SchildiChat";
     repo = "schildi-revenge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2JgS5iLAUSXBnal3HoGzuydSlCFkgNg0f1RnctiDALU=";
+    hash = "sha256-fpfLgmLXmM7SGSp6qZtEQc3WK+fd8++Toi0Jad37ZYE=";
     fetchSubmodules = true;
   };
 
   cargoRoot = "matrix-rust-sdk";
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src cargoRoot;
-    hash = "sha256-6v5VqUwiIfkGhByoZN9hVm4zANAgTWHpPBdVHGFmGNc=";
+    hash = "sha256-OhASitog//ojP4zy/u05x9nN4+KhQKgYDEjItCgAwJo=";
   };
 
   nativeBuildInputs = [
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
-    patchelf $out/lib/app/libskiko-linux-x64.so \
+    patchelf $out/lib/app/libskiko-linux-*.so \
     --add-rpath ${lib.makeLibraryPath [ libGL ]}
   '';
 
