From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/44] darwin.sourceRelease: update to 15.6
Date: Sat, 18 Apr 2026 19:01:41 +0000
Message-ID: <511211.patch.eb3d1f278317@nixpkgs.nixlore.dev>
In-Reply-To: <511211@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211/commits/eb3d1f2783175d484db9bc39e38505f94643220d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CommonCrypto: 600028.100.1 -> 600035
IOAudioFamily: 540.3 -> 600.2
IOBDStorageFamily: 22 -> 24
IOCDStorageFamily: 61 -> 62
IODVDStorageFamily: 45 -> 46
IOFireWireAVC: 431 -> 434
IOFireWireFamily: 487 -> 490
IOFireWireSBP2: 445 -> 452
IOFireWireSerialBusProtocolTransport: 260 -> 261
IOGraphics: 598 -> 599
IOHIDFamily: 2031.100.16 -> 2115.140.4
IOKitUser: 100076.101.1 -> 100150.120.2
IONetworkingFamily: 177 -> 185
IOStorageFamily: 315 -> 323
Libc: 1592.100.35 -> 1698.140.3
Libinfo: 583.0.1 -> 597
Libnotify: 317.100.2 -> 342
Libsystem: 1345.100.2 -> 1351
Security: 61123.100.169 -> 61439.140.12
configd: 1300.100.9 -> 1351.140.5
dtrace: 401.100.3 -> 411
eap8021x: 354.100.3 -> 365.120.2
hfs: 650.0.2 -> 683.120.3
libclosure: 90 -> 96
libdispatch: 1477.100.9 -> 1521.140.2
libmalloc: 521.100.59 -> 715.140.5
libplatform: 316.100.10 -> 349.140.6
libpthread: 519.101.1 -> 536
mDNSResponder: 2200.100.94.0.2 -> 2600.140.3
objc4: 912.3 -> 940.4
xnu: 10063.101.15 -> 11417.140.69
---
 .../darwin/sourceRelease/versions.json        | 116 +++++++++---------
 1 file changed, 58 insertions(+), 58 deletions(-)

diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index cc0231d6ccbc..249f5db7b357 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -8,8 +8,8 @@
     "version": "18.1"
   },
   "CommonCrypto": {
-    "hash": "sha256-/VoOR9wJuKnmGE1CWGGXxX8SpmALHnEooNTa3QM+ITc=",
-    "version": "600028.100.1"
+    "hash": "sha256-+qAwL6+s7di9cX/qXtapLkjCFoDuZaSYltRJEG4qekM=",
+    "version": "600035"
   },
   "Csu": {
     "hash": "sha256-l8RI8aiin7ovZuoDh54thDmd/b502w+dtjN5ZoISZBg=",
@@ -21,95 +21,95 @@
   },
   "IOAudioFamily": {
     "hash": "sha256-VSk3jvsITJugtL67Qt0m4qJ879i7Fj6B/NGBFVCwpiU=",
-    "version": "540.3"
+    "version": "600.2"
   },
   "IOBDStorageFamily": {
-    "hash": "sha256-UgLMsQBe1QLzlbScmPmASBN7VH4YBmNOUX2CEDezjmE=",
-    "version": "22"
+    "hash": "sha256-s8hTwX0jq2iPULfBLUwpzqtszWuvJrrLGbmrKa/fY4U=",
+    "version": "24"
   },
   "IOCDStorageFamily": {
     "hash": "sha256-p/2qM5zjXFDRb/DISpEHxQEdvmuLlRGt/Ygc71Yu2rI=",
-    "version": "61"
+    "version": "62"
   },
   "IODVDStorageFamily": {
     "hash": "sha256-1Sa8aZBGNtqJBNHva+YXxET6Wcdm2PgVrTzYT/8qrN4=",
-    "version": "45"
+    "version": "46"
   },
   "IOFWDVComponents": {
     "hash": "sha256-WkfkWnzRupEh20U7vjsTta89clhus6GTkOpXQWXw/bM=",
     "version": "208"
   },
   "IOFireWireAVC": {
-    "hash": "sha256-IUytBKhhCgg0vtI+7q8d5kxpOUgO3tQD7TMy++jrorc=",
-    "version": "431"
+    "hash": "sha256-qR9lSTa7PN5Z9Nis4tfuXlcZGMIU48dete/NPD0UBbE=",
+    "version": "434"
   },
   "IOFireWireFamily": {
-    "hash": "sha256-W0KOF4hkA7kFOnL1ThAeFU/YlhFVqoqk9uzGjcBppX8=",
-    "version": "487"
+    "hash": "sha256-hmErAXjLWIelqJaCrB8J4IiIxyB7S6EHFY+AY9YhmKQ=",
+    "version": "490"
   },
   "IOFireWireSBP2": {
-    "hash": "sha256-bItnRQIaGUxMyiU0q+4N8e5+jYiDEOUPmsrKhBFXvok=",
-    "version": "445"
+    "hash": "sha256-Xk+PDnUaO9q46nQwHwTKf/QXtGclfs0wTWiUbcV7e4s=",
+    "version": "452"
   },
   "IOFireWireSerialBusProtocolTransport": {
     "hash": "sha256-P7egeaD9SSa+YyrIRzM44gILKbIL7vezXK3M6q3MBOI=",
-    "version": "260"
+    "version": "261"
   },
   "IOGraphics": {
-    "hash": "sha256-Ag37fd3tZJLXLVq1yzHOCWGOYYfwwTkC8hnvNaTEaWg=",
-    "version": "598"
+    "hash": "sha256-iysZE42mOKZbFxSZBNspaBTCRKEKK38DFGBxZWQxZxI=",
+    "version": "599"
   },
   "IOHIDFamily": {
-    "hash": "sha256-fmYTJsquAOBwzsgRmqPyjSJJi1hGcfnMmqLIcTe8W1s=",
-    "version": "2031.100.16"
+    "hash": "sha256-iYAkv98mZZZ4pDERwyJiCoevxcStBKCGVCYjC2aFVKg=",
+    "version": "2115.140.4"
   },
   "IOKitTools": {
     "hash": "sha256-Oknsvzn4nv77WU7f0WPS446iwR2BM2q4iw46r/qctAE=",
     "version": "125"
   },
   "IOKitUser": {
-    "hash": "sha256-1bqRiLvyr2GQfbWwhXHXXIOtIka9YDw5GbKV6bd2k4k=",
-    "version": "100076.101.1"
+    "hash": "sha256-p32U+jHfwA/tqnjF4p1BmojghEXK8KxiflW3IHs2iIY=",
+    "version": "100150.120.2"
   },
   "IONetworkingFamily": {
-    "hash": "sha256-J3cLeWKrQ8ypIaqgwRH9eU5JbjEDBVoezj3a2Lvwu5k=",
-    "version": "177"
+    "hash": "sha256-gZ7Dkk4Iu7AV9K2ioqSeJ1W7bTNxv77bmT18iv3ljLg=",
+    "version": "185"
   },
   "IOSerialFamily": {
     "hash": "sha256-wVS4QTx6MBOS0VrwyCZ3s5Usezwaf8rWzmNnfdDTXTU=",
     "version": "93"
   },
   "IOStorageFamily": {
-    "hash": "sha256-cllpJX11c3CX8zEYdOT2TC63sx7NUAHh33yRHhrG2Ro=",
-    "version": "315"
+    "hash": "sha256-/0H0tqWUWkgYigYypucbc7lOCFYDuukwF9fvLEOhwOk=",
+    "version": "323"
   },
   "IOUSBFamily": {
     "hash": "sha256-Z0E3TfKP49toYo1Fo9kElRap8CZ+mVDHy5RIexgJTpA=",
     "version": "630.4.5"
   },
   "Libc": {
-    "hash": "sha256-fxBM4KbPwQNVEJl7PCKP+1nUk9Oce/O2+0lVBxyngew=",
-    "version": "1592.100.35"
+    "hash": "sha256-HR2MBfj8HTRanfiByKgW8sLTNn4R1xKeiXx0WwFaNP4=",
+    "version": "1698.140.3"
   },
   "Libinfo": {
-    "hash": "sha256-zZr6Mmou8Q+G6/wS+k0k7R+XirB94TNCUGS5dhi96ZE=",
-    "version": "583.0.1"
+    "hash": "sha256-UI5mGvzZ6BPafGYD6CrNAJAKjeJLB6urAS2lpB6X/Ec=",
+    "version": "597"
   },
   "Libm": {
     "hash": "sha256-p4BndAag9d0XSMYWQ+c4myGv5qXbKx5E1VghudSbpTk=",
     "version": "2026"
   },
   "Libnotify": {
-    "hash": "sha256-7X+6S3C7ZOTXJUeDXOOg5EmoZyLZvtE06x3Is0TGgSU=",
-    "version": "317.100.2"
+    "hash": "sha256-GDYMVi1034f9empq0YOuumQp/BDJ7phTb0Zl4KTY9xg=",
+    "version": "342"
   },
   "Librpcsvc": {
     "hash": "sha256-UWYdCQ9QsBqwM01bWr+igINAHSdSluB/FrOclC5AjTI=",
     "version": "31"
   },
   "Libsystem": {
-    "hash": "sha256-HsItciWrwyXujQ2hwqzv0JKOkkuynXYIqejLAEPJbMc=",
-    "version": "1345.100.2"
+    "hash": "sha256-nawWJiu2IJ34ek5iOX6CrlqMzev7TuJpUkvDp30ZQ/U=",
+    "version": "1351"
   },
   "OpenDirectory": {
     "hash": "sha256-6fSl8PasCZSBfe0ftaePcBuSEO3syb6kK+mfDI6iR7A=",
@@ -120,8 +120,8 @@
     "version": "1754.140.4"
   },
   "Security": {
-    "hash": "sha256-NgTGbaw5JkpboDQpt1fSgUr9NYGS+bIOrEMQX7mLAME=",
-    "version": "61123.100.169"
+    "hash": "sha256-kksuR1unee5vbpJjjOfouHpw/Y3C7fUth8OF7bb/Zfs=",
+    "version": "61439.140.12"
   },
   "adv_cmds": {
     "hash": "sha256-O+SB8sj3yqPv7GEBQQgvq+Y7kQRZI/i/UVa17J/OhZM=",
@@ -140,16 +140,16 @@
     "version": "138"
   },
   "configd": {
-    "hash": "sha256-+3xesYxqfsNjWCW3T87OA7+Z1hBqmGEh/I8kP8Ajbso=",
-    "version": "1300.100.9"
+    "hash": "sha256-MwBrr3GiOMOe0+ETEM8qehp4Puj1SHXcvziFz84deNI=",
+    "version": "1351.140.5"
   },
   "copyfile": {
     "hash": "sha256-hIHlY0prIFY0j8z0Hvlv2psrwLj41jYfKBM0KutLxew=",
     "version": "224"
   },
   "developer_cmds": {
-    "hash": "sha256-jgQUjN9zmqi0/7XpqzbRsJjZIYeMrxXT1Zf3qi7+o+8=",
-    "version": "83"
+    "hash": "sha256-4DDyWuRbxpwDLkbfJIwYp6DKcEDByDiGUmsdOmwq5fI=",
+    "version": "87"
   },
   "diskdev_cmds": {
     "hash": "sha256-TD/sJkzIquTgq1zP/B7eBArxeTcp1Lqa8e8cJ1jnkHU=",
@@ -168,28 +168,28 @@
     "version": "1286.10"
   },
   "eap8021x": {
-    "hash": "sha256-Ky6KSlJhyX1NRufGhVBcp+ZFmqYrAxwC/5QvJhC2PhU=",
-    "version": "354.100.3"
+    "hash": "sha256-Kx/wwnt108hDm0qQPyTNbZ8KoHkD5m7L4yb5qjSuQjI=",
+    "version": "365.120.2"
   },
   "file_cmds": {
     "hash": "sha256-Rf/XA6uEaj7Wps2s8Oc/OhQVBjz8XiqJlj+cxjiQfQU=",
     "version": "457.140.3"
   },
   "hfs": {
-    "hash": "sha256-+YUVOttZU7C8I14CC6t3ZH2KxAjjTA2nB0y5bPgLxZM=",
-    "version": "650.0.2"
+    "hash": "sha256-5/3Ycp3cKqlgAl1kjBmbF5tFlfJYQS5rbrbk4SS66b8=",
+    "version": "683.120.3"
   },
   "launchd": {
     "hash": "sha256-8mW9bnuHmRXCx9py8Wy28C5b2QPICW0rlAps5njYa00=",
     "version": "842.1.4"
   },
   "libclosure": {
-    "hash": "sha256-M/jnIHzKYvdFCO0tJ1JXiD/UcZtJhLIoulaCQQUbn30=",
-    "version": "90"
+    "hash": "sha256-pvwfcbeEJmTEPdt6/lgVswiabLRG+sMN6VT5FwG7C4Q=",
+    "version": "96"
   },
   "libdispatch": {
-    "hash": "sha256-igqIA5DMVHjG30WMHZZpYY7LRM9hZyMWItD+UxeTehY=",
-    "version": "1477.100.9"
+    "hash": "sha256-q7ptU8549dFYk7lRF4c7IxhhIPrxPRIlgl4V0vMPAvA=",
+    "version": "1521.140.2"
   },
   "libffi": {
     "hash": "sha256-xHefZVsZg9kUXV0t/HLdjPkkD/hn/4bvdRVJ4PsQLeM=",
@@ -200,20 +200,20 @@
     "version": "109.100.2"
   },
   "libmalloc": {
-    "hash": "sha256-Sh4/z7lGWRMldOPURkP5vLOAb5Ou6AUsVJEWz9wk9hI=",
-    "version": "521.100.59"
+    "hash": "sha256-ofS9CGjWmRBfcN6hyNocxhQsq1vewD9TC4JZbYUM33A=",
+    "version": "715.140.5"
   },
   "libpcap": {
     "hash": "sha256-DqINoombdui5N6lNHcZ07c7LrVum4f8fFK89ymdCd0c=",
     "version": "140"
   },
   "libplatform": {
-    "hash": "sha256-gojt3sWOr7XO2yYI/B1CmNLTPFieSfoNtlOgQahOCok=",
-    "version": "316.100.10"
+    "hash": "sha256-jSOWf/7IOI1riDjZjGEo3bQCXzYFpE/ARLpgRxK9qRw=",
+    "version": "349.140.6"
   },
   "libpthread": {
-    "hash": "sha256-phjfN8+IU8ibPsflR6LktnSi3giy89ghI+cFyrhiQNo=",
-    "version": "519.101.1"
+    "hash": "sha256-N+MMXdbthsxauTTfZ5ElUs39dVH+Chn1yyU6pObZpkU=",
+    "version": "536"
   },
   "libresolv": {
     "hash": "sha256-GtPVlL1mD58um5hOFd3HQKQ7pqutBe9jZKgQw8pOkPE=",
@@ -224,8 +224,8 @@
     "version": "72"
   },
   "mDNSResponder": {
-    "hash": "sha256-0ECbWeMnIRTsi03BeBEe5boyR/84JJPbxzPQze8hHSA=",
-    "version": "2200.100.94.0.2"
+    "hash": "sha256-tzA+3hfcB6ojOxZ1VCAySZgVqYLJf1J9PuSHmhdCT1k=",
+    "version": "2600.140.3"
   },
   "mail_cmds": {
     "hash": "sha256-ET1nga9nwgBtN7fuvsPs1yqe5OhQ62PVl7LxqbsAPqU=",
@@ -240,8 +240,8 @@
     "version": "705.100.5"
   },
   "objc4": {
-    "hash": "sha256-eUVSpbyTEOMEdHoxSv6lZIZwB+cW/YWIaTZTcHgGOjo=",
-    "version": "912.3"
+    "hash": "sha256-DMxa25gXjKCkiDnVJ/8SyJUjaBlmBGABg8EfCHcmTj0=",
+    "version": "940.4"
   },
   "patch_cmds": {
     "hash": "sha256-fDY2NOT3DnU5pm06cHSs+JJcA/EFP8Lxjg7sErUerJ0=",
@@ -276,7 +276,7 @@
     "version": "139.40.2"
   },
   "xnu": {
-    "hash": "sha256-j5Ep1RX5DTJqTGszrF4d/JtzUqZ6nA6XoExqcIQ0RVQ=",
-    "version": "10063.101.15"
+    "hash": "sha256-jrzGS1nXxCMDGCz3U6KHOi+/6+1Ie+JBYQ9hQVBZQdA=",
+    "version": "11417.140.69"
   }
 }
