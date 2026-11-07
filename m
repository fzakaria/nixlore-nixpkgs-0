From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/90] zulu{8,11,17,21,25,27}: update
Date: Sat, 07 Nov 2026 22:41:26 +0000
Message-ID: <584726.patch.21d1b6dd448f@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/21d1b6dd448fe3db1a9f8511836ff9ca4a86076e
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zulu8:  8.0.492 -> 8.0.512 (JavaFX: 8.0.504)
zulu11: 11.0.31 -> 11.0.33 (JavaFX: 11.0.32.1)
zulu17: 17.0.19 -> 17.0.21.0.3 (JavaFX: 17.0.20.1)
zulu21: 21.0.11 -> 21.0.13.0.3 (JavaFX: 21.0.12.1)
zulu25: 25.0.3 -> 25.0.5.0.3 (JavaFX: 25.0.4.1)
zulu27: 27.0.0 -> 27.0.1.0.3 (JavaFX: unchanged)

Changelogs:
https://docs.azul.com/core/release/october-2026/release-notes
https://docs.azul.com/core/release/october-2026-respin/release-notes
https://docs.azul.com/core/release/august-2026/release-notes (JavaFX)

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../compilers/zulu/sources/11.json            | 48 +++++++++----------
 .../compilers/zulu/sources/17.json            | 48 +++++++++----------
 .../compilers/zulu/sources/21.json            | 48 +++++++++----------
 .../compilers/zulu/sources/25.json            | 48 +++++++++----------
 .../compilers/zulu/sources/27.json            | 24 +++++-----
 .../development/compilers/zulu/sources/8.json | 48 +++++++++----------
 6 files changed, 132 insertions(+), 132 deletions(-)

diff --git a/pkgs/development/compilers/zulu/sources/11.json b/pkgs/development/compilers/zulu/sources/11.json
index 1953c21e3c9a..969965c0f33b 100644
--- a/pkgs/development/compilers/zulu/sources/11.json
+++ b/pkgs/development/compilers/zulu/sources/11.json
@@ -1,42 +1,42 @@
 {
   "jdk": {
     "x86_64-linux": {
-      "zuluVersion": "11.88.17",
-      "jdkVersion": "11.0.31",
-      "url": "https://cdn.azul.com/zulu/bin/zulu11.88.17-ca-jdk11.0.31-linux_x64.tar.gz",
-      "hash": "sha256-40dhkwxjCwZ9WkSTd+caFSgRVLGviC2scfJOK8PKk/k="
+      "zuluVersion": "11.92.109",
+      "jdkVersion": "11.0.33",
+      "url": "https://cdn.azul.com/zulu/bin/zulu11.92.109-ca-jdk11.0.33-linux_x64.tar.gz",
+      "hash": "sha256-ZGWKK+UUDC/9VxwOCaw7UFor4NRlTgmVe1hLVLTayLU="
     },
     "aarch64-linux": {
-      "zuluVersion": "11.88.17",
-      "jdkVersion": "11.0.31",
-      "url": "https://cdn.azul.com/zulu/bin/zulu11.88.17-ca-jdk11.0.31-linux_aarch64.tar.gz",
-      "hash": "sha256-j6ItLEU1W32zgfky+M2mD5WSmeKDYWfXnwzLOxRl8Ps="
+      "zuluVersion": "11.92.109",
+      "jdkVersion": "11.0.33",
+      "url": "https://cdn.azul.com/zulu/bin/zulu11.92.109-ca-jdk11.0.33-linux_aarch64.tar.gz",
+      "hash": "sha256-q+2YSmlNTaQGYuwL39LsvnmLqxuM54TU8C0AR51T6AI="
     },
     "aarch64-darwin": {
-      "zuluVersion": "11.88.17",
-      "jdkVersion": "11.0.31",
-      "url": "https://cdn.azul.com/zulu/bin/zulu11.88.17-ca-jdk11.0.31-macosx_aarch64.tar.gz",
-      "hash": "sha256-/nViFbw2DKsHA8nIUffkbUdiWR3/MwEUIKcQ1JUOebE="
+      "zuluVersion": "11.92.109",
+      "jdkVersion": "11.0.33",
+      "url": "https://cdn.azul.com/zulu/bin/zulu11.92.109-ca-jdk11.0.33-macosx_aarch64.tar.gz",
+      "hash": "sha256-SUewH8siDuaXENv2M3X0YoaI2EdQ/M0on1ptYrSUqpQ="
     }
   },
   "fx": {
     "x86_64-linux": {
-      "zuluVersion": "11.88.17",
-      "jdkVersion": "11.0.31",
-      "url": "https://cdn.azul.com/zulu/bin/zulu11.88.17-ca-fx-jdk11.0.31-linux_x64.tar.gz",
-      "hash": "sha256-6XkzzHuNjX8OrTLBhFbfQ4ZOjZPLJw2pWvk7CiJzPXE="
+      "zuluVersion": "11.90.205",
+      "jdkVersion": "11.0.32.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu11.90.205-ca-fx-jdk11.0.32.1-linux_x64.tar.gz",
+      "hash": "sha256-7pCv1CwuPiyrfh8dZMDqj/QwZKosqpkD+zBb7dbUGWE="
     },
     "aarch64-linux": {
-      "zuluVersion": "11.88.17",
-      "jdkVersion": "11.0.31",
-      "url": "https://cdn.azul.com/zulu/bin/zulu11.88.17-ca-fx-jdk11.0.31-linux_aarch64.tar.gz",
-      "hash": "sha256-yCispNSTxqPB8kg46tcDUWcjQQCn8bhtXM2w/oyrO54="
+      "zuluVersion": "11.90.205",
+      "jdkVersion": "11.0.32.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu11.90.205-ca-fx-jdk11.0.32.1-linux_aarch64.tar.gz",
+      "hash": "sha256-tsnXcJZgNp5314Oqa82IcXyUuEkUxTZOUqHp8NmtS/U="
     },
     "aarch64-darwin": {
-      "zuluVersion": "11.88.17",
-      "jdkVersion": "11.0.31",
-      "url": "https://cdn.azul.com/zulu/bin/zulu11.88.17-ca-fx-jdk11.0.31-macosx_aarch64.tar.gz",
-      "hash": "sha256-X1ph5yeqI2GZZTIGn93szk8Ks1ekJ9KaE3LSeUuigP0="
+      "zuluVersion": "11.90.205",
+      "jdkVersion": "11.0.32.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu11.90.205-ca-fx-jdk11.0.32.1-macosx_aarch64.tar.gz",
+      "hash": "sha256-Li283OLM33x8JrjrCiPTs49DNjzVHEhVONH7ao1CW/M="
     }
   }
 }
diff --git a/pkgs/development/compilers/zulu/sources/17.json b/pkgs/development/compilers/zulu/sources/17.json
index 1157b0ae188f..6898f00a7669 100644
--- a/pkgs/development/compilers/zulu/sources/17.json
+++ b/pkgs/development/compilers/zulu/sources/17.json
@@ -1,42 +1,42 @@
 {
   "jdk": {
     "x86_64-linux": {
-      "zuluVersion": "17.66.19",
-      "jdkVersion": "17.0.19",
-      "url": "https://cdn.azul.com/zulu/bin/zulu17.66.19-ca-jdk17.0.19-linux_x64.tar.gz",
-      "hash": "sha256-rTGaq+ZZwY+mP620RgJqfH9SYPAqYVn1EZVzXSDnqhw="
+      "zuluVersion": "17.70.113",
+      "jdkVersion": "17.0.21.0.3",
+      "url": "https://cdn.azul.com/zulu/bin/zulu17.70.113-ca-jdk17.0.21.0.3-linux_x64.tar.gz",
+      "hash": "sha256-gZRglYORQBAOv/Nv9SAHZ24mC75IJnXbwEdyWV7ZQ5A="
     },
     "aarch64-linux": {
-      "zuluVersion": "17.66.19",
-      "jdkVersion": "17.0.19",
-      "url": "https://cdn.azul.com/zulu/bin/zulu17.66.19-ca-jdk17.0.19-linux_aarch64.tar.gz",
-      "hash": "sha256-wX1WV6ZzwM/AmenYA+0wSYSViU1zWf0QZNRjCT7ZhQs="
+      "zuluVersion": "17.70.113",
+      "jdkVersion": "17.0.21.0.3",
+      "url": "https://cdn.azul.com/zulu/bin/zulu17.70.113-ca-jdk17.0.21.0.3-linux_aarch64.tar.gz",
+      "hash": "sha256-ijLFehAbKfsuMd2TVwlRfSoRF9TmlvE/9QNcZlrB0DQ="
     },
     "aarch64-darwin": {
-      "zuluVersion": "17.66.19",
-      "jdkVersion": "17.0.19",
-      "url": "https://cdn.azul.com/zulu/bin/zulu17.66.19-ca-jdk17.0.19-macosx_aarch64.tar.gz",
-      "hash": "sha256-8r1a+qqkwj60vyx4kTx+t9PSKORCCf/sZS+3I4ii8lw="
+      "zuluVersion": "17.70.113",
+      "jdkVersion": "17.0.21.0.3",
+      "url": "https://cdn.azul.com/zulu/bin/zulu17.70.113-ca-jdk17.0.21.0.3-macosx_aarch64.tar.gz",
+      "hash": "sha256-9KTWQdREH0gJORdiCPMzqpQD4KaNJ+hyRc7JjMmU+UM="
     }
   },
   "fx": {
     "x86_64-linux": {
-      "zuluVersion": "17.66.19",
-      "jdkVersion": "17.0.19",
-      "url": "https://cdn.azul.com/zulu/bin/zulu17.66.19-ca-fx-jdk17.0.19-linux_x64.tar.gz",
-      "hash": "sha256-FCp5FoevH8ekD+AZhapvcqc8EpD08ubJ+UFCzwzDWJQ="
+      "zuluVersion": "17.68.203",
+      "jdkVersion": "17.0.20.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu17.68.203-ca-fx-jdk17.0.20.1-linux_x64.tar.gz",
+      "hash": "sha256-2a7mYwSmR+C6x/cyYk/6wrDFKWI4kpHAjqzwC8N3lEM="
     },
     "aarch64-linux": {
-      "zuluVersion": "17.66.19",
-      "jdkVersion": "17.0.19",
-      "url": "https://cdn.azul.com/zulu/bin/zulu17.66.19-ca-fx-jdk17.0.19-linux_aarch64.tar.gz",
-      "hash": "sha256-NzY55vSha3gxmPS9dQK2827q8eAfkcfPXoiZ6KODpfQ="
+      "zuluVersion": "17.68.203",
+      "jdkVersion": "17.0.20.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu17.68.203-ca-fx-jdk17.0.20.1-linux_aarch64.tar.gz",
+      "hash": "sha256-miFrgu3ETyYSJP09QsjCsR3ueUZ5xel6OqIhpNfqMPk="
     },
     "aarch64-darwin": {
-      "zuluVersion": "17.66.19",
-      "jdkVersion": "17.0.19",
-      "url": "https://cdn.azul.com/zulu/bin/zulu17.66.19-ca-fx-jdk17.0.19-macosx_aarch64.tar.gz",
-      "hash": "sha256-szuMbtvi8wbKnbtwRjKIUQgb9LReDk6jCooECnpn6nM="
+      "zuluVersion": "17.68.203",
+      "jdkVersion": "17.0.20.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu17.68.203-ca-fx-jdk17.0.20.1-macosx_aarch64.tar.gz",
+      "hash": "sha256-9oQHk/tgm3lKdBJSkWxbJoMixub/J0QUA9ufw2TyzN4="
     }
   }
 }
diff --git a/pkgs/development/compilers/zulu/sources/21.json b/pkgs/development/compilers/zulu/sources/21.json
index a8e2a920c408..c8408b033d9a 100644
--- a/pkgs/development/compilers/zulu/sources/21.json
+++ b/pkgs/development/compilers/zulu/sources/21.json
@@ -1,42 +1,42 @@
 {
   "jdk": {
     "x86_64-linux": {
-      "zuluVersion": "21.50.19",
-      "jdkVersion": "21.0.11",
-      "url": "https://cdn.azul.com/zulu/bin/zulu21.50.19-ca-jdk21.0.11-linux_x64.tar.gz",
-      "hash": "sha256-vF4zg0Mct/Hc6MJi3UdFAe6b11afHFmotv5cFYmqSlg="
+      "zuluVersion": "21.54.109",
+      "jdkVersion": "21.0.13.0.3",
+      "url": "https://cdn.azul.com/zulu/bin/zulu21.54.109-ca-jdk21.0.13.0.3-linux_x64.tar.gz",
+      "hash": "sha256-q+VEED8cTwzEuJl8DKyEfrHoQjgu71fONhyYL7Cj3hE="
     },
     "aarch64-linux": {
-      "zuluVersion": "21.50.19",
-      "jdkVersion": "21.0.11",
-      "url": "https://cdn.azul.com/zulu/bin/zulu21.50.19-ca-jdk21.0.11-linux_aarch64.tar.gz",
-      "hash": "sha256-zUvl6u1Q0rgUhd/iYOL6t+LJCoVL8Rt7+07raTZ1fEo="
+      "zuluVersion": "21.54.109",
+      "jdkVersion": "21.0.13.0.3",
+      "url": "https://cdn.azul.com/zulu/bin/zulu21.54.109-ca-jdk21.0.13.0.3-linux_aarch64.tar.gz",
+      "hash": "sha256-62uJsjuetWYbKaTowJ6OkZUsvfqHBF026QeONziMLcM="
     },
     "aarch64-darwin": {
-      "zuluVersion": "21.50.19",
-      "jdkVersion": "21.0.11",
-      "url": "https://cdn.azul.com/zulu/bin/zulu21.50.19-ca-jdk21.0.11-macosx_aarch64.tar.gz",
-      "hash": "sha256-Wc+JaVGh880TKr/B90uk2x+RbsyBs8ACLFwWohrpQK0="
+      "zuluVersion": "21.54.109",
+      "jdkVersion": "21.0.13.0.3",
+      "url": "https://cdn.azul.com/zulu/bin/zulu21.54.109-ca-jdk21.0.13.0.3-macosx_aarch64.tar.gz",
+      "hash": "sha256-P7DHsA1I6DOtehqxABydRM0TC+IMGYpHRPMYWS2Dr0A="
     }
   },
   "fx": {
     "x86_64-linux": {
-      "zuluVersion": "21.50.19",
-      "jdkVersion": "21.0.11",
-      "url": "https://cdn.azul.com/zulu/bin/zulu21.50.19-ca-fx-jdk21.0.11-linux_x64.tar.gz",
-      "hash": "sha256-YG9T25gv8n+LQ5yHPCNnpcv5D5/YVXj6jrB8AWqzbY4="
+      "zuluVersion": "21.52.203",
+      "jdkVersion": "21.0.12.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu21.52.203-ca-fx-jdk21.0.12.1-linux_x64.tar.gz",
+      "hash": "sha256-az+TGUkPsmUlJkdnbvdACGlbnTo3JbIUw2ecsB396H0="
     },
     "aarch64-linux": {
-      "zuluVersion": "21.50.19",
-      "jdkVersion": "21.0.11",
-      "url": "https://cdn.azul.com/zulu/bin/zulu21.50.19-ca-fx-jdk21.0.11-linux_aarch64.tar.gz",
-      "hash": "sha256-yIcj1OeL2mGJwF0SYGYnuc03OvhpIupo/BC8qINnIUs="
+      "zuluVersion": "21.52.203",
+      "jdkVersion": "21.0.12.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu21.52.203-ca-fx-jdk21.0.12.1-linux_aarch64.tar.gz",
+      "hash": "sha256-KsLvDs5vnFUYhLEzZ307jVOW2VeqLTTyYTetlvRR198="
     },
     "aarch64-darwin": {
-      "zuluVersion": "21.50.19",
-      "jdkVersion": "21.0.11",
-      "url": "https://cdn.azul.com/zulu/bin/zulu21.50.19-ca-fx-jdk21.0.11-macosx_aarch64.tar.gz",
-      "hash": "sha256-XEKUQWG187kByQOTpQrD4aCFCo+MyeuGGY2UqDRq/WQ="
+      "zuluVersion": "21.52.203",
+      "jdkVersion": "21.0.12.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu21.52.203-ca-fx-jdk21.0.12.1-macosx_aarch64.tar.gz",
+      "hash": "sha256-VsIabizHwoZrvi0mt4PlqPjQrQxRaW1JpXLOZxmr35A="
     }
   }
 }
diff --git a/pkgs/development/compilers/zulu/sources/25.json b/pkgs/development/compilers/zulu/sources/25.json
index 4e492129ef2c..5b54655c3fda 100644
--- a/pkgs/development/compilers/zulu/sources/25.json
+++ b/pkgs/development/compilers/zulu/sources/25.json
@@ -1,42 +1,42 @@
 {
   "jdk": {
     "x86_64-linux": {
-      "zuluVersion": "25.34.17",
-      "jdkVersion": "25.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu25.34.17-ca-jdk25.0.3-linux_x64.tar.gz",
-      "hash": "sha256-OpMjX05bMTIyZHkWIZ6R3FzKC5g1ybUqQEuljENXFpc="
+      "zuluVersion": "25.38.109",
+      "jdkVersion": "25.0.5.0.3",
+      "url": "https://cdn.azul.com/zulu/bin/zulu25.38.109-ca-jdk25.0.5.0.3-linux_x64.tar.gz",
+      "hash": "sha256-u2M7Vm/VAZEahQ1gTX06vf7mV6iPK7rLEuXrw0cnNW8="
     },
     "aarch64-linux": {
-      "zuluVersion": "25.34.17",
-      "jdkVersion": "25.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu25.34.17-ca-jdk25.0.3-linux_aarch64.tar.gz",
-      "hash": "sha256-JhDlxk35TO5ftZHXAYPFv4Uy2OHTlMdU6LoGdRvM6xs="
+      "zuluVersion": "25.38.109",
+      "jdkVersion": "25.0.5.0.3",
+      "url": "https://cdn.azul.com/zulu/bin/zulu25.38.109-ca-jdk25.0.5.0.3-linux_aarch64.tar.gz",
+      "hash": "sha256-bXc6TtBNVOym8LiqnYgpzff1ZhAktqxI6hVatrTslyE="
     },
     "aarch64-darwin": {
-      "zuluVersion": "25.34.17",
-      "jdkVersion": "25.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu25.34.17-ca-jdk25.0.3-macosx_aarch64.tar.gz",
-      "hash": "sha256-dIR+eskwrRQ5UGB0Id1sCnzLPRy72LFmXySrYri33kI="
+      "zuluVersion": "25.38.109",
+      "jdkVersion": "25.0.5.0.3",
+      "url": "https://cdn.azul.com/zulu/bin/zulu25.38.109-ca-jdk25.0.5.0.3-macosx_aarch64.tar.gz",
+      "hash": "sha256-/e7JY1EqZwgmFtht9n7jJv6fPVZP+DtwMMPzSiJakCo="
     }
   },
   "fx": {
     "x86_64-linux": {
-      "zuluVersion": "25.34.17",
-      "jdkVersion": "25.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu25.34.17-ca-fx-jdk25.0.3-linux_x64.tar.gz",
-      "hash": "sha256-gL7WgJFifVy3wYYqLFE13c7GZ6YMi3BVWhL+1+yTFN8="
+      "zuluVersion": "25.36.205",
+      "jdkVersion": "25.0.4.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu25.36.205-ca-fx-jdk25.0.4.1-linux_x64.tar.gz",
+      "hash": "sha256-3FQcgiIEAphe9PZGJGI1pVkg9Ek9eWcO3a8z+kWlxzw="
     },
     "aarch64-linux": {
-      "zuluVersion": "25.34.17",
-      "jdkVersion": "25.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu25.34.17-ca-fx-jdk25.0.3-linux_aarch64.tar.gz",
-      "hash": "sha256-K/vR9QBMbtW3KBePsoyIas9l64s6hf/uMuhAm53himE="
+      "zuluVersion": "25.36.205",
+      "jdkVersion": "25.0.4.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu25.36.205-ca-fx-jdk25.0.4.1-linux_aarch64.tar.gz",
+      "hash": "sha256-VIXYMC0+96TI5rr5+RS1aY/pYCImvbMOWl3Qx5derKI="
     },
     "aarch64-darwin": {
-      "zuluVersion": "25.34.17",
-      "jdkVersion": "25.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu25.34.17-ca-fx-jdk25.0.3-macosx_aarch64.tar.gz",
-      "hash": "sha256-/aWoDAXxCtXhGcsZCDjJe+hvIwHANZSw8NkBbjpgklk="
+      "zuluVersion": "25.36.205",
+      "jdkVersion": "25.0.4.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu25.36.205-ca-fx-jdk25.0.4.1-macosx_aarch64.tar.gz",
+      "hash": "sha256-91BkR8hzz3ev482cM01iOra7p4Pd/+DbOgHsYmxM7Lo="
     }
   }
 }
diff --git a/pkgs/development/compilers/zulu/sources/27.json b/pkgs/development/compilers/zulu/sources/27.json
index b2f905d54092..d40dc08a211d 100644
--- a/pkgs/development/compilers/zulu/sources/27.json
+++ b/pkgs/development/compilers/zulu/sources/27.json
@@ -1,22 +1,22 @@
 {
   "jdk": {
     "x86_64-linux": {
-      "zuluVersion": "27.28.101",
-      "jdkVersion": "27.0.0",
-      "url": "https://cdn.azul.com/zulu/bin/zulu27.28.101-ca-jdk27.0.0-linux_x64.tar.gz",
-      "hash": "sha256-zLwVxO2+39zAPC0poqosba+eb/tM2n3V7OD8uzc1Amc="
+      "zuluVersion": "27.30.109",
+      "jdkVersion": "27.0.1.0.3",
+      "url": "https://cdn.azul.com/zulu/bin/zulu27.30.109-ca-jdk27.0.1.0.3-linux_x64.tar.gz",
+      "hash": "sha256-wSiBeSbk7rswhotroIICj0k6+nFuRZ40BJveCrSamCk="
     },
     "aarch64-linux": {
-      "zuluVersion": "27.28.101",
-      "jdkVersion": "27.0.0",
-      "url": "https://cdn.azul.com/zulu/bin/zulu27.28.101-ca-jdk27.0.0-linux_aarch64.tar.gz",
-      "hash": "sha256-n6W/hleDxDhAEB/Nw6UiK2Da9P4R8mgGJHv4B8CKujg="
+      "zuluVersion": "27.30.109",
+      "jdkVersion": "27.0.1.0.3",
+      "url": "https://cdn.azul.com/zulu/bin/zulu27.30.109-ca-jdk27.0.1.0.3-linux_aarch64.tar.gz",
+      "hash": "sha256-S00vtKa/9fpNOh8irFkzyH2D5B1feLzYjfh4MmNC1Qc="
     },
     "aarch64-darwin": {
-      "zuluVersion": "27.28.101",
-      "jdkVersion": "27.0.0",
-      "url": "https://cdn.azul.com/zulu/bin/zulu27.28.101-ca-jdk27.0.0-macosx_aarch64.tar.gz",
-      "hash": "sha256-DY8dGRL6k469lUmeseiiqYdyX+QqoN2YSXu2BHSKjQc="
+      "zuluVersion": "27.30.109",
+      "jdkVersion": "27.0.1.0.3",
+      "url": "https://cdn.azul.com/zulu/bin/zulu27.30.109-ca-jdk27.0.1.0.3-macosx_aarch64.tar.gz",
+      "hash": "sha256-iN7C+GCefEFid4y671Q38A/r08SYp8DncnfR9KyPg50="
     }
   },
   "fx": {
diff --git a/pkgs/development/compilers/zulu/sources/8.json b/pkgs/development/compilers/zulu/sources/8.json
index 3e284144e880..90093e27db03 100644
--- a/pkgs/development/compilers/zulu/sources/8.json
+++ b/pkgs/development/compilers/zulu/sources/8.json
@@ -1,42 +1,42 @@
 {
   "jdk": {
     "x86_64-linux": {
-      "zuluVersion": "8.94.0.17",
-      "jdkVersion": "8.0.492",
-      "url": "https://cdn.azul.com/zulu/bin/zulu8.94.0.17-ca-jdk8.0.492-linux_x64.tar.gz",
-      "hash": "sha256-ptFBBPLnGGy6iUPE3BgpONuRUJ3CwO+ezuBGyGRiTTY="
+      "zuluVersion": "8.98.0.107",
+      "jdkVersion": "8.0.512",
+      "url": "https://cdn.azul.com/zulu/bin/zulu8.98.0.107-ca-jdk8.0.512-linux_x64.tar.gz",
+      "hash": "sha256-+CpMsAu6wd2qTleM1iITYaRe4OTOUZacQQlFF1DlFk4="
     },
     "aarch64-linux": {
-      "zuluVersion": "8.94.0.17",
-      "jdkVersion": "8.0.492",
-      "url": "https://cdn.azul.com/zulu/bin/zulu8.94.0.17-ca-jdk8.0.492-linux_aarch64.tar.gz",
-      "hash": "sha256-JPXoGDpS77WrzuK4FzsIhwibp0dvEbwVYDRkNTzE5Kg="
+      "zuluVersion": "8.98.0.107",
+      "jdkVersion": "8.0.512",
+      "url": "https://cdn.azul.com/zulu/bin/zulu8.98.0.107-ca-jdk8.0.512-linux_aarch64.tar.gz",
+      "hash": "sha256-+O5FqLDpxj4WMk6nFyHci+0GDsv1I/nV7X+p+aRH8mw="
     },
     "aarch64-darwin": {
-      "zuluVersion": "8.94.0.17",
-      "jdkVersion": "8.0.492",
-      "url": "https://cdn.azul.com/zulu/bin/zulu8.94.0.17-ca-jdk8.0.492-macosx_aarch64.tar.gz",
-      "hash": "sha256-c7hKv/DKShtki2zRI4EZRJa88x7gHyvdHtCRTJ7loVk="
+      "zuluVersion": "8.98.0.107",
+      "jdkVersion": "8.0.512",
+      "url": "https://cdn.azul.com/zulu/bin/zulu8.98.0.107-ca-jdk8.0.512-macosx_aarch64.tar.gz",
+      "hash": "sha256-8m4qkQYlQs8i7yFxslVuHD9Cz4fPF0JYs994QDZYkqo="
     }
   },
   "fx": {
     "x86_64-linux": {
-      "zuluVersion": "8.94.0.17",
-      "jdkVersion": "8.0.492",
-      "url": "https://cdn.azul.com/zulu/bin/zulu8.94.0.17-ca-fx-jdk8.0.492-linux_x64.tar.gz",
-      "hash": "sha256-/2LCORNb2xXPuQZkNgsN7rjZU/FW9j8SmbOe26jvdeU="
+      "zuluVersion": "8.96.0.205",
+      "jdkVersion": "8.0.504",
+      "url": "https://cdn.azul.com/zulu/bin/zulu8.96.0.205-ca-fx-jdk8.0.504-linux_x64.tar.gz",
+      "hash": "sha256-xdzWfqxw5WFU4G+h3KiNJ7WmYRSDUwMVXzOI4TC7Qwo="
     },
     "aarch64-linux": {
-      "zuluVersion": "8.94.0.17",
-      "jdkVersion": "8.0.492",
-      "url": "https://cdn.azul.com/zulu/bin/zulu8.94.0.17-ca-fx-jdk8.0.492-linux_aarch64.tar.gz",
-      "hash": "sha256-aoHwrAacHQA0yI7u3dBYu/oiRpYUQF1ZBwFErun6Wd8="
+      "zuluVersion": "8.96.0.205",
+      "jdkVersion": "8.0.504",
+      "url": "https://cdn.azul.com/zulu/bin/zulu8.96.0.205-ca-fx-jdk8.0.504-linux_aarch64.tar.gz",
+      "hash": "sha256-C2W1JxHwDGFiJNQXQqzn46FgBCy5TDSScqvue43EyBQ="
     },
     "aarch64-darwin": {
-      "zuluVersion": "8.94.0.17",
-      "jdkVersion": "8.0.492",
-      "url": "https://cdn.azul.com/zulu/bin/zulu8.94.0.17-ca-fx-jdk8.0.492-macosx_aarch64.tar.gz",
-      "hash": "sha256-RluOwTuXKtAa8pyYFf8fpj2ApgPzuuG/HmSppRdqbR0="
+      "zuluVersion": "8.96.0.205",
+      "jdkVersion": "8.0.504",
+      "url": "https://cdn.azul.com/zulu/bin/zulu8.96.0.205-ca-fx-jdk8.0.504-macosx_aarch64.tar.gz",
+      "hash": "sha256-MA/so6MjhdUYECHDD/2Irqo5LIPiFWXKcnWfc/Jth3A="
     }
   }
 }
