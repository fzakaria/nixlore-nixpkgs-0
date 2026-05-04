From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] darwin.sourceRelease: 15.6 -> 26.3
Date: Mon, 04 May 2026 09:22:59 +0000
Message-ID: <516396.patch.fb89d29df6fe@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/fb89d29df6fe83f060d94a742825cf8c6de9dd24
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IOAudioFamily: 600.2 -> 700.2
IOBDStorageFamily: 24 -> 26
IOFireWireAVC: 434 -> 436
IOFireWireFamily: 490 -> 492
IOFireWireSBP2: 452 -> 454
IOFireWireSerialBusProtocolTransport: 261 -> 262
IOHIDFamily: 2115.140.4 -> 2222.80.22
IOKitUser: 100150.120.2 -> 100222.80.4
IONetworkingFamily: 185 -> 186
Libc: 1698.140.3 -> 1725.40.4
Libinfo: 597 -> 600
Libnotify: 342 -> 344.0.1
Libsystem: 1351 -> 1356
Security: 61439.140.12 -> 61901.80.25
configd: 1351.140.5 -> 1385.80.4
dtrace: 411 -> 413
eap8021x: 365.120.2 -> 368.60.2
hfs: 683.120.3 -> 704.60.4
libdispatch: 1521.140.2 -> 1542.0.4
libmalloc: 715.140.5 -> 792.80.2
libplatform: 349.140.6 -> 359.80.2
libpthread: 536 -> 539.80.3
mDNSResponder: 2600.140.3 -> 2881.80.4.0.1
objc4: 940.4 -> 951.1
ppp: 1016 -> 1023
xnu: 11417.140.69 -> 12377.81.4
---
 .../darwin/sourceRelease/versions.json        | 102 +++++++++---------
 1 file changed, 51 insertions(+), 51 deletions(-)

diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index 8e99ced22975..5096d4285ecc 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -20,12 +20,12 @@
     "version": "76104.4"
   },
   "IOAudioFamily": {
-    "hash": "sha256-VSk3jvsITJugtL67Qt0m4qJ879i7Fj6B/NGBFVCwpiU=",
-    "version": "600.2"
+    "hash": "sha256-A3iiAjjP29VdjMj40tLS5Q/ni4qeh9bBpnmNzeG2pIY=",
+    "version": "700.2"
   },
   "IOBDStorageFamily": {
-    "hash": "sha256-s8hTwX0jq2iPULfBLUwpzqtszWuvJrrLGbmrKa/fY4U=",
-    "version": "24"
+    "hash": "sha256-OcQUJ3nEfrpvWX/npnedJ4PECIGWFSLiM0PKoiH911w=",
+    "version": "26"
   },
   "IOCDStorageFamily": {
     "hash": "sha256-p/2qM5zjXFDRb/DISpEHxQEdvmuLlRGt/Ygc71Yu2rI=",
@@ -41,75 +41,75 @@
   },
   "IOFireWireAVC": {
     "hash": "sha256-qR9lSTa7PN5Z9Nis4tfuXlcZGMIU48dete/NPD0UBbE=",
-    "version": "434"
+    "version": "436"
   },
   "IOFireWireFamily": {
     "hash": "sha256-hmErAXjLWIelqJaCrB8J4IiIxyB7S6EHFY+AY9YhmKQ=",
-    "version": "490"
+    "version": "492"
   },
   "IOFireWireSBP2": {
     "hash": "sha256-Xk+PDnUaO9q46nQwHwTKf/QXtGclfs0wTWiUbcV7e4s=",
-    "version": "452"
+    "version": "454"
   },
   "IOFireWireSerialBusProtocolTransport": {
-    "hash": "sha256-P7egeaD9SSa+YyrIRzM44gILKbIL7vezXK3M6q3MBOI=",
-    "version": "261"
+    "hash": "sha256-cM/VFhVWNVwdJYk+mme0UYttQd7eJwd7Hlo7KNRyHY0=",
+    "version": "262"
   },
   "IOGraphics": {
     "hash": "sha256-iysZE42mOKZbFxSZBNspaBTCRKEKK38DFGBxZWQxZxI=",
     "version": "599"
   },
   "IOHIDFamily": {
-    "hash": "sha256-iYAkv98mZZZ4pDERwyJiCoevxcStBKCGVCYjC2aFVKg=",
-    "version": "2115.140.4"
+    "hash": "sha256-EJg5lL5uuFCzeOjKDeNZCRYlinwt4WDci0Lr8rJ4Q9k=",
+    "version": "2222.80.22"
   },
   "IOKitTools": {
     "hash": "sha256-Oknsvzn4nv77WU7f0WPS446iwR2BM2q4iw46r/qctAE=",
     "version": "125"
   },
   "IOKitUser": {
-    "hash": "sha256-p32U+jHfwA/tqnjF4p1BmojghEXK8KxiflW3IHs2iIY=",
-    "version": "100150.120.2"
+    "hash": "sha256-bT6CIKd4/Ea17jWd74FWvz5dsmdyDRGU+D5/VydAjrA=",
+    "version": "100222.80.4"
   },
   "IONetworkingFamily": {
-    "hash": "sha256-gZ7Dkk4Iu7AV9K2ioqSeJ1W7bTNxv77bmT18iv3ljLg=",
-    "version": "185"
+    "hash": "sha256-ZF5ML41Y1l1liQn32qTkcl4mMvx9Xdizb9VgvTzVTL4=",
+    "version": "186"
   },
   "IOSerialFamily": {
     "hash": "sha256-wVS4QTx6MBOS0VrwyCZ3s5Usezwaf8rWzmNnfdDTXTU=",
     "version": "93"
   },
   "IOStorageFamily": {
-    "hash": "sha256-/0H0tqWUWkgYigYypucbc7lOCFYDuukwF9fvLEOhwOk=",
-    "version": "323"
+    "hash": "sha256-5oUSyzMxniNHG7rPkuxb31v4QcOmXNCriI3Jku2VOTY=",
+    "version": "333.40.1"
   },
   "IOUSBFamily": {
     "hash": "sha256-Z0E3TfKP49toYo1Fo9kElRap8CZ+mVDHy5RIexgJTpA=",
     "version": "630.4.5"
   },
   "Libc": {
-    "hash": "sha256-HR2MBfj8HTRanfiByKgW8sLTNn4R1xKeiXx0WwFaNP4=",
-    "version": "1698.140.3"
+    "hash": "sha256-3r3IFwONIg+4Oe99IRJ4jvyevZRmIuFmjVL+JMrfw/M=",
+    "version": "1725.40.4"
   },
   "Libinfo": {
-    "hash": "sha256-UI5mGvzZ6BPafGYD6CrNAJAKjeJLB6urAS2lpB6X/Ec=",
-    "version": "597"
+    "hash": "sha256-4InBEPi0n2EMo/8mIBib1Im4iTKRcRJ4IlAcLCigVGk=",
+    "version": "600"
   },
   "Libm": {
     "hash": "sha256-p4BndAag9d0XSMYWQ+c4myGv5qXbKx5E1VghudSbpTk=",
     "version": "2026"
   },
   "Libnotify": {
-    "hash": "sha256-GDYMVi1034f9empq0YOuumQp/BDJ7phTb0Zl4KTY9xg=",
-    "version": "342"
+    "hash": "sha256-p8cJZlBYOFmI1NDHXGYjgcv8z9Ldc1amZuYlxxJfeVY=",
+    "version": "344.0.1"
   },
   "Librpcsvc": {
     "hash": "sha256-UWYdCQ9QsBqwM01bWr+igINAHSdSluB/FrOclC5AjTI=",
     "version": "31"
   },
   "Libsystem": {
-    "hash": "sha256-nawWJiu2IJ34ek5iOX6CrlqMzev7TuJpUkvDp30ZQ/U=",
-    "version": "1351"
+    "hash": "sha256-/NlSwPaoTVx+bl9hYsfz3C5MuLdqGv4vdAh0KDbDKmY=",
+    "version": "1356"
   },
   "OpenDirectory": {
     "hash": "sha256-6fSl8PasCZSBfe0ftaePcBuSEO3syb6kK+mfDI6iR7A=",
@@ -120,8 +120,8 @@
     "version": "1754.140.4"
   },
   "Security": {
-    "hash": "sha256-kksuR1unee5vbpJjjOfouHpw/Y3C7fUth8OF7bb/Zfs=",
-    "version": "61439.140.12"
+    "hash": "sha256-+Rt3+bwj7++u8Pm5V6QgIQUpugwcY2gjqkCWZ2xqGqw=",
+    "version": "61901.80.25"
   },
   "adv_cmds": {
     "hash": "sha256-O+SB8sj3yqPv7GEBQQgvq+Y7kQRZI/i/UVa17J/OhZM=",
@@ -140,8 +140,8 @@
     "version": "138"
   },
   "configd": {
-    "hash": "sha256-MwBrr3GiOMOe0+ETEM8qehp4Puj1SHXcvziFz84deNI=",
-    "version": "1351.140.5"
+    "hash": "sha256-OJhJocVQvIaulSK65z2URATB+NTnFdOXyunjcBGr08k=",
+    "version": "1385.80.4"
   },
   "copyfile": {
     "hash": "sha256-hIHlY0prIFY0j8z0Hvlv2psrwLj41jYfKBM0KutLxew=",
@@ -160,24 +160,24 @@
     "version": "69"
   },
   "dtrace": {
-    "hash": "sha256-iNEZyxK3DmEwO3gzrfvCaVZSEuuOMQm5IG/6FodPNdI=",
-    "version": "411"
+    "hash": "sha256-5HpH6Cg8vWWzOX5ADD//izKDvqGnzV05Giju8lmGeyA=",
+    "version": "413"
   },
   "dyld": {
     "hash": "sha256-pbpSD5OeSMOcMJFAd7kyLINPROjqsafsCSphVGyIPyg=",
     "version": "1286.10"
   },
   "eap8021x": {
-    "hash": "sha256-Kx/wwnt108hDm0qQPyTNbZ8KoHkD5m7L4yb5qjSuQjI=",
-    "version": "365.120.2"
+    "hash": "sha256-To9CIsN0oXRmtUjPojXYfUmaoOOdrNbq3AYwghxzoQs=",
+    "version": "368.60.2"
   },
   "file_cmds": {
     "hash": "sha256-Rf/XA6uEaj7Wps2s8Oc/OhQVBjz8XiqJlj+cxjiQfQU=",
     "version": "457.140.3"
   },
   "hfs": {
-    "hash": "sha256-5/3Ycp3cKqlgAl1kjBmbF5tFlfJYQS5rbrbk4SS66b8=",
-    "version": "683.120.3"
+    "hash": "sha256-WqXzEVvveaOvTbVN/HzKdDxeHYmxEfLhV3WjO/S+u1E=",
+    "version": "704.60.4"
   },
   "launchd": {
     "hash": "sha256-8mW9bnuHmRXCx9py8Wy28C5b2QPICW0rlAps5njYa00=",
@@ -188,8 +188,8 @@
     "version": "96"
   },
   "libdispatch": {
-    "hash": "sha256-q7ptU8549dFYk7lRF4c7IxhhIPrxPRIlgl4V0vMPAvA=",
-    "version": "1521.140.2"
+    "hash": "sha256-L0+Ho9dAlMXVpqFEGIcIMsJc0gULckRulUImNEZe5MU=",
+    "version": "1542.0.4"
   },
   "libffi": {
     "hash": "sha256-xHefZVsZg9kUXV0t/HLdjPkkD/hn/4bvdRVJ4PsQLeM=",
@@ -200,20 +200,20 @@
     "version": "109.100.2"
   },
   "libmalloc": {
-    "hash": "sha256-ofS9CGjWmRBfcN6hyNocxhQsq1vewD9TC4JZbYUM33A=",
-    "version": "715.140.5"
+    "hash": "sha256-FYWPf6UwDfmWtde2xW1EuBfygv43bvzGncKEMUHY3Qc=",
+    "version": "792.80.2"
   },
   "libpcap": {
     "hash": "sha256-DqINoombdui5N6lNHcZ07c7LrVum4f8fFK89ymdCd0c=",
     "version": "140"
   },
   "libplatform": {
-    "hash": "sha256-jSOWf/7IOI1riDjZjGEo3bQCXzYFpE/ARLpgRxK9qRw=",
-    "version": "349.140.6"
+    "hash": "sha256-m1g1suIbEA4g7vWEKYR9x+g0aaXSjvR0IRy4jCU+y0w=",
+    "version": "359.80.2"
   },
   "libpthread": {
-    "hash": "sha256-N+MMXdbthsxauTTfZ5ElUs39dVH+Chn1yyU6pObZpkU=",
-    "version": "536"
+    "hash": "sha256-3Xoe0gYZ6RbMZqzsAG8ynnFb3cqypFYImPNYA5H6P9s=",
+    "version": "539.80.3"
   },
   "libresolv": {
     "hash": "sha256-GtPVlL1mD58um5hOFd3HQKQ7pqutBe9jZKgQw8pOkPE=",
@@ -224,8 +224,8 @@
     "version": "72"
   },
   "mDNSResponder": {
-    "hash": "sha256-tzA+3hfcB6ojOxZ1VCAySZgVqYLJf1J9PuSHmhdCT1k=",
-    "version": "2600.140.3"
+    "hash": "sha256-Wa6IM6qz/gjO1GwER7KkPEiknEJbkntA2Q92Bc/YMoY=",
+    "version": "2881.80.4.0.1"
   },
   "mail_cmds": {
     "hash": "sha256-ET1nga9nwgBtN7fuvsPs1yqe5OhQ62PVl7LxqbsAPqU=",
@@ -240,16 +240,16 @@
     "version": "705.100.5"
   },
   "objc4": {
-    "hash": "sha256-DMxa25gXjKCkiDnVJ/8SyJUjaBlmBGABg8EfCHcmTj0=",
-    "version": "940.4"
+    "hash": "sha256-imgOe9mr5HnvTAupIEj1UwS7tbmk3coqNf5BQgI32lE=",
+    "version": "951.1"
   },
   "patch_cmds": {
     "hash": "sha256-fDY2NOT3DnU5pm06cHSs+JJcA/EFP8Lxjg7sErUerJ0=",
     "version": "72"
   },
   "ppp": {
-    "hash": "sha256-8+QUA79sHf85yvGSPE9qCmGsrZDT3NZnbgZVroJw/Hg=",
-    "version": "1016"
+    "hash": "sha256-N8e3BvyxTvb+mAhNHuCWVGqEyEE89G2zNQDL/mro+X0=",
+    "version": "1023"
   },
   "remote_cmds": {
     "hash": "sha256-8c/NgQZ+K6jJ3aoYK78/BsEkM1gmRS+9z0437+SvcCw=",
@@ -276,7 +276,7 @@
     "version": "139.40.2"
   },
   "xnu": {
-    "hash": "sha256-jrzGS1nXxCMDGCz3U6KHOi+/6+1Ie+JBYQ9hQVBZQdA=",
-    "version": "11417.140.69"
+    "hash": "sha256-ci4Rsa1nRpS9qYBUxnaQokrtBzApGF/kQXugGusb9ok=",
+    "version": "12377.81.4"
   }
 }
