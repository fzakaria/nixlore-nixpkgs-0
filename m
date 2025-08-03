From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] [mobile] use SPDX-FileCopyrightText
Date: Sun, 03 Aug 2025 13:21:28 +0000
Message-ID: <430636.patch.6a9f90dd010b@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/6a9f90dd010b36f04746f0e5c0009b11fad5b5d3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/branding/default-mobile/show.qml                        | 2 +-
 .../src/modules/mobile/CMakeLists.txt                           | 2 +-
 .../ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp | 2 +-
 .../ca/calamares-nixos-extensions/src/modules/mobile/Config.h   | 2 +-
 .../src/modules/mobile/MobileQmlViewStep.cpp                    | 2 +-
 .../src/modules/mobile/MobileQmlViewStep.h                      | 2 +-
 .../src/modules/mobile/PartitionJob.cpp                         | 2 +-
 .../src/modules/mobile/PartitionJob.h                           | 2 +-
 .../calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp  | 2 +-
 .../ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h | 2 +-
 .../src/modules/mobile/default_pin.qml                          | 2 +-
 .../src/modules/mobile/fde_confirm.qml                          | 2 +-
 .../calamares-nixos-extensions/src/modules/mobile/fde_pass.qml  | 2 +-
 .../src/modules/mobile/install_confirm.qml                      | 2 +-
 .../ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml | 2 +-
 .../src/modules/mobile/ssh_confirm.qml                          | 2 +-
 .../src/modules/mobile/ssh_credentials.qml                      | 2 +-
 .../ca/calamares-nixos-extensions/src/modules/mobile/wait.qml   | 2 +-
 .../calamares-nixos-extensions/src/modules/mobile/welcome.qml   | 2 +-
 19 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/default-mobile/show.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/default-mobile/show.qml
index 2a864248e3e7..833ac84a15b5 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/default-mobile/show.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/default-mobile/show.qml
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 import QtQuick 2.0;
 import calamares.slideshow 1.0;
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/CMakeLists.txt
index d9dcba8c6cc2..447ab958b69c 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/CMakeLists.txt
@@ -1,4 +1,4 @@
-# Copyright 2020 Oliver Smith
+# SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
 # SPDX-License-Identifier: GPL-3.0-or-later
 
 calamares_add_plugin( mobile
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
index 1673ccd60cf3..c53bfa987d52 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 #include "Config.h"
 #include <QVariant>
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
index 36828f3c9cc4..3dd1c57af3fc 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 #pragma once
 #include <QObject>
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
index 5716922b2a1f..4f43249ae5b3 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 #include "MobileQmlViewStep.h"
 #include "PartitionJob.h"
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.h
index 1e48ea81411c..ee1a8c0cb24c 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.h
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 #ifndef PARTITION_QMLVIEWSTEP_H
 #define PARTITION_QMLVIEWSTEP_H
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
index 4c5500b702e4..c0eca1023ab9 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 #include "PartitionJob.h"
 
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
index 62167de5e381..bc08a952f8a3 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 #pragma once
 #include "Job.h"
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
index 84241c5c1a09..3149bb444c10 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 #include "UsersJob.h"
 
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h
index 5a365aaa316c..a7a2fbdf2c75 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 #pragma once
 #include "Job.h"
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/default_pin.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/default_pin.qml
index 5995a87737db..7c4b4ce5c0e7 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/default_pin.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/default_pin.qml
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 import io.calamares.core 1.0
 import io.calamares.ui 1.0
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_confirm.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_confirm.qml
index eb4ff3f7ea8f..45d6e8453e94 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_confirm.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_confirm.qml
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 import io.calamares.core 1.0
 import io.calamares.ui 1.0
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_pass.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_pass.qml
index 355dbd14be56..43be4e3cdadf 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_pass.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_pass.qml
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 import io.calamares.core 1.0
 import io.calamares.ui 1.0
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/install_confirm.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/install_confirm.qml
index bd90b48704ac..5872382adb7f 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/install_confirm.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/install_confirm.qml
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 import io.calamares.core 1.0
 import io.calamares.ui 1.0
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
index 660b5dc73e62..2fc15f60fc65 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 import io.calamares.core 1.0
 import io.calamares.ui 1.0
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_confirm.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_confirm.qml
index 8b760e1c2fd3..2e1fb29d233a 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_confirm.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_confirm.qml
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 import io.calamares.core 1.0
 import io.calamares.ui 1.0
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_credentials.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_credentials.qml
index 03745119e38f..eeca21078ba1 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_credentials.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_credentials.qml
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 import io.calamares.core 1.0
 import io.calamares.ui 1.0
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/wait.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/wait.qml
index 2a5f2e429717..508b2c95efda 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/wait.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/wait.qml
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 import io.calamares.core 1.0
 import io.calamares.ui 1.0
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/welcome.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/welcome.qml
index 15ba6c5a777e..69525e23f6dc 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/welcome.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/welcome.qml
@@ -1,4 +1,4 @@
-/* Copyright 2020 Oliver Smith
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 import io.calamares.core 1.0
 import io.calamares.ui 1.0
