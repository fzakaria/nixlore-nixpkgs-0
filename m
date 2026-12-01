From: "DarkGuibrine" <me@darkgui.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyguard: 3.10.0 -> 3.11.0
Date: Tue, 01 Dec 2026 23:24:18 +0000
Message-ID: <596332.patch.43534a702cc9@nixpkgs.nixlore.dev>
In-Reply-To: <596332@nixpkgs.nixlore.dev>
References: <596332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596332/commits/43534a702cc9b12ee2fc782b898cea48dcef5337
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AChep/keyguard-app/releases/tag/r20261130
Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/ke/keyguard/deps.json   | 16 ++++------------
 pkgs/by-name/ke/keyguard/package.nix |  8 ++++----
 2 files changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index 5df6e158eeed..2e38f70b1e45 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -1225,10 +1225,6 @@
    "module": "sha256-9Uvc4rxorqwvTWz8ow6iC5VuhS7z5MPBuZ4kdMqKO10=",
    "pom": "sha256-dNLZNrl6NMU/GCNDU5TJR3ed5XYMGMXk5HlObWh4YLQ="
   },
-  "androidx/room#room-ktx/2.8.5": {
-   "module": "sha256-zW9K5DL27FN9Ohoi0IZNHxRPjFqN5HLmpyEUB0Bk3sY=",
-   "pom": "sha256-xSiKv0YGmiJorWHxk/vfugN3oRb+HfjCmLz5qiIyb3c="
-  },
   "androidx/room#room-runtime-android/2.8.5": {
    "module": "sha256-3U3TbjT/ObOaefUAj1ZatigUecfWBaUNUXR8U1MBdO8=",
    "pom": "sha256-2g2eoTSdv2aElrev/5CugHgVXlqITqFYPbz6FW8qBZU="
@@ -1403,10 +1399,6 @@
    "module": "sha256-nkk0nsr4zCqMwsEXQFZ9Rjl/5m2JLLktAcjVg7pp1kE=",
    "pom": "sha256-bQ5bPMphpZ9q1/TQQJ6N/QdsnAEKfIOgEzBWw8R2U/Y="
   },
-  "androidx/sqlite#sqlite-framework-android/2.6.2": {
-   "module": "sha256-WJ8Na2/AMGlvEvifU57+YUl42Kj9/gydIIRN1SQ3c8E=",
-   "pom": "sha256-JhijUuxXAJogdXWDDBG9YBPNVUjfRyoNumeMZIIcBEY="
-  },
   "androidx/sqlite#sqlite-framework-android/2.7.1": {
    "module": "sha256-T+ODGxepJDbtLrYg7f+zKKl5kUCbUdTLGCOQarN4VF8=",
    "pom": "sha256-ALPNWt25GLgVE/aSrx9+Hl/5MaYujxQ6bOQYhZm131w="
@@ -1419,10 +1411,6 @@
    "module": "sha256-rSXiYj/rHg0wktMZq8L3gM11djGFNtZZr+wUQcsz6TY=",
    "pom": "sha256-lrMGn/71vq4WF9gT5o83M++zJlDZC42Lo1zuUf5ZGlY="
   },
-  "androidx/sqlite#sqlite/2.6.2": {
-   "module": "sha256-TAfHOtPgam5SPc1ZHYku2jUA7N4U5Rl3wfkoIeUdv34=",
-   "pom": "sha256-7Y/wHqGufJkDEmqCF+aw2EnPws3xmNDuk1E9lrcA9Bw="
-  },
   "androidx/sqlite#sqlite/2.7.1": {
    "module": "sha256-Jj3FqETF1JNwMqfTJ3aZoiZuZzxTwnq/BI7HMnzm4hc=",
    "pom": "sha256-Z5RcHtC7lTHGNCh1ksajv0RJY15guz7To0U/xhKtMGU="
@@ -1459,6 +1447,10 @@
    "module": "sha256-sL5Fi471z1lwUx1u7cSF24MV0IkA0xOBGlnqvJg5sAk=",
    "pom": "sha256-uIyv5Ragoew5pKAg4anE5W2+DHdRix65n3sMAHp2juA="
   },
+  "androidx/webkit#webkit/1.15.0": {
+   "module": "sha256-xdNHJ9+0XW32b68ddJJ6fxGICKSO9E0NnzOrjRyN9P4=",
+   "pom": "sha256-wb8AHuiPdfjpTZRPWW6Yq8ItdYGCsZ6YHgJPpCGX3h8="
+  },
   "androidx/work#work-runtime-ktx/2.12.0": {
    "module": "sha256-fAeGdjgXKrjY6YWEzFiSYRT6EN2qmpWH4UQDoBJxU4s=",
    "pom": "sha256-8Z0tf86zbOB2+Xd+mSTMBkPaYpGL+7jkqnGnL3maKJo="
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 2c4a87a0ab23..6474d9180e72 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -29,18 +29,18 @@
 let
   gradle = gradle_9;
 
-  version = "3.10.0";
+  version = "3.11.0";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20261127";
-    hash = "sha256-08FlSRJv8ewDHOF0ZXGTlxBGpDhlo56UBPRPrOEcAmw=";
+    tag = "r20261130";
+    hash = "sha256-i9BQmUv68e0GOqdoVkDuIUOGNBuwQRhc5U5+B1TfN5g=";
   };
 
   # the helpers are built by gradle, so their crates are vendored
   # (util/crypto has its own lockfile). update.sh refreshes these hashes.
-  rootCargoHash = "sha256-isaQJqmn5uVwTWamrxLPmaf7QEPrjYZMuAvr2RbLOWc=";
+  rootCargoHash = "sha256-GOSA7ejJtKBCRHsNPBrOkNrk9yeYB5doL/32YpQqJ0o=";
   cryptoCargoHash = "sha256-Xq8sPC9WL5RfLCTnvfdbr5JmqmBEB0tnal+Mfcpu7VA=";
 
   rootCargoVendor = rustPlatform.fetchCargoVendor {
