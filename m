From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] apple-sdk: rely on our Swift stdlib package for stdlib stubs and modules
Date: Sun, 30 Aug 2026 03:43:20 +0000
Message-ID: <557896.patch.8eb27d94e775@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/8eb27d94e7755a89b440865b5f188f0b37827c94
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../metadata/disallowed-packages.json         | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json b/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json
index f407c114fe8e..c834efc16e83 100644
--- a/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json
+++ b/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json
@@ -482,6 +482,40 @@
   {
     "package": "swift",
     "libraries": [
+      "swift/Cxx.swiftmodule",
+      "swift/CxxStdlib.swiftmodule",
+      "swift/Distributed.swiftmodule",
+      "swift/Observation.swiftmodule",
+      "swift/RegexBuilder.swiftmodule",
+      "swift/Runtime.swiftmodule",
+      "swift/Swift.swiftmodule",
+      "swift/SwiftOnoneSupport.swiftmodule",
+      "swift/Synchronization.swiftmodule",
+      "swift/_Builtin_float.swiftmodule",
+      "swift/_Concurrency.swiftmodule",
+      "swift/_Differentiation.swiftmodule",
+      "swift/_RegexParser.swiftmodule",
+      "swift/_StringProcessing.swiftmodule",
+      "swift/_Volatile.swiftmodule",
+      "swift/lib_InternalSwiftStaticMirror.tbd",
+      "swift/libcxxshim.h",
+      "swift/libcxxshim.modulemap",
+      "swift/libcxxstdlibshim.h",
+      "swift/libswiftCompatibilitySpan.tbd",
+      "swift/libswiftCore.tbd",
+      "swift/libswiftDistributed.tbd",
+      "swift/libswiftObservation.tbd",
+      "swift/libswiftRegexBuilder.tbd",
+      "swift/libswiftRemoteMirror.tbd",
+      "swift/libswiftRuntime.tbd",
+      "swift/libswiftSwiftOnoneSupport.tbd",
+      "swift/libswiftSynchronization.tbd",
+      "swift/libswift_Builtin_float.tbd",
+      "swift/libswift_Concurrency.tbd",
+      "swift/libswift_Differentiation.tbd",
+      "swift/libswift_RegexParser.tbd",
+      "swift/libswift_StringProcessing.tbd",
+      "swift/libswift_Volatile.tbd",
       "swift/shims"
     ]
   },
