From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] [mobile] MobileQmlViewStep: remove unused include
Date: Sun, 03 Aug 2025 13:21:53 +0000
Message-ID: <430636.patch.80a7bd8995ca@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/80a7bd8995ca383f59ce97193dd4c3479a971d12
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/mobile/MobileQmlViewStep.cpp                     | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
index 3786599e6a11..f1ed18d747bd 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
@@ -4,7 +4,6 @@
 #include "PartitionJob.h"
 
 #include "GlobalStorage.h"
-#include "JobQueue.h"
 
 #include "locale/LabelModel.h"
 #include "utils/Dirs.h"
