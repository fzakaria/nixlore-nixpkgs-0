From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] [unpackfsc] Stub of the Unsquash runner
Date: Sun, 03 Aug 2025 13:22:50 +0000
Message-ID: <430636.patch.19f5166da004@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/19f5166da004d2af7a4664b429c6669676203e74
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/unpackfsc/UnsquashRunner.cpp                | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp
index ce6b45f81829..3c35901514a7 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp
@@ -8,3 +8,9 @@
  */
 
 #include "Runners.h"
+
+
+Calamares::JobResult UnsquashRunner::run()
+{
+    return Calamares::JobResult::ok();
+}
