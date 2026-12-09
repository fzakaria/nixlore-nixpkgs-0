From: "Alvaro Viejo" <alvaro.viejo@yoquec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] smithy-language-server: 0.9.0 -> 0.10.0
Date: Wed, 09 Dec 2026 01:50:55 +0000
Message-ID: <599664.patch.f662b0d2ec15@nixpkgs.nixlore.dev>
In-Reply-To: <599664@nixpkgs.nixlore.dev>
References: <599664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599664/commits/f662b0d2ec15b1657f06b9da58c1270412803179
X-GitHub-Login: Yoquec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../sm/smithy-language-server/deps.json       | 103 +++++++++---------
 .../sm/smithy-language-server/package.nix     |   4 +-
 2 files changed, 56 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/sm/smithy-language-server/deps.json b/pkgs/by-name/sm/smithy-language-server/deps.json
index b1e2ab49e15b..1a7bf7801b6c 100644
--- a/pkgs/by-name/sm/smithy-language-server/deps.json
+++ b/pkgs/by-name/sm/smithy-language-server/deps.json
@@ -765,18 +765,18 @@
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
   },
-  "com/google/code/gson#gson-parent/2.14.0": {
-   "pom": "sha256-grD2aUxXWKuLsH4FYwII1Q9YnUteBP0KBG1Zzfe6PR0="
+  "com/google/code/gson#gson-parent/2.15.0": {
+   "pom": "sha256-M3Zkswrem2bjc7bvyhq6dCHB+P9jZDuKqLbQXY7+jos="
   },
-  "com/google/code/gson#gson/2.14.0": {
-   "jar": "sha256-LL0Rm/GWHCh4gxCWPcgLpl9Yze7B3ROci9sSQPqiw28=",
-   "pom": "sha256-H6ASLA43MxkmQoYcNr5Mb3maeVMnojvdKSJpG26bpIA="
+  "com/google/code/gson#gson/2.15.0": {
+   "jar": "sha256-ltPdhD3CkR3gHNq81QBky56GA1MQKgp4yW/YM9OW/H0=",
+   "pom": "sha256-QmvJaKTlIYZaWN0XpgOJ/tYZWhw1fj64vLfK4xOHvK4="
   },
   "com/google/code/gson/gson/maven-metadata": {
    "xml": {
     "groupId": "com.google.code.gson",
-    "lastUpdated": "20260423191314",
-    "release": "2.14.0"
+    "lastUpdated": "20261024012745",
+    "release": "2.15.0"
    }
   },
   "com/google/collections#google-collections/1.0": {
@@ -787,15 +787,15 @@
    "jar": "sha256-nmgUy3GBaYik/RsHqZOo8hu3BY1SLBYrHehJ4ZvqVK4=",
    "pom": "sha256-kgE1eX3MpZF7WlwBdkKljTQKTNG80S9W+JKlZjvXvdw="
   },
-  "com/google/errorprone#error_prone_annotations/2.48.0": {
-   "jar": "sha256-tJxclYMW7WegnGmd2pqnScr0NNUdhj3qWZ7zakm5yFU=",
-   "pom": "sha256-GJ4JrQSJwyXpDaqp1cj0BjMGAvo2Zgm8oHy82tA6udo="
+  "com/google/errorprone#error_prone_annotations/2.50.0": {
+   "jar": "sha256-RmdySHfx03pokgLaGR4j76dlfGLu+TzNrEBuzP5c3Qo=",
+   "pom": "sha256-caBoDSdzJLq0a+xLAPbxEcG3lKkx0NjNp5vLkkaYL5I="
   },
   "com/google/errorprone#error_prone_parent/2.18.0": {
    "pom": "sha256-R/Iumce/RmOR3vFvg3eYXl07pvW7z2WFNkSAVRPhX60="
   },
-  "com/google/errorprone#error_prone_parent/2.48.0": {
-   "pom": "sha256-sz+opFyfF5SlAIwLLYOoTrKLXQEXptFW8AP58JvnQQ8="
+  "com/google/errorprone#error_prone_parent/2.50.0": {
+   "pom": "sha256-q/RaAZ2xJbUP9VE07Cr5SuNRl2EDit8KYLm9e0uLYlQ="
   },
   "com/google/guava#failureaccess/1.0.1": {
    "jar": "sha256-oXHuTHNN0tqDfksWvp30Zhr6typBra8x64Tf2vk2yiY=",
@@ -1074,62 +1074,67 @@
   "org/xmlresolver#xmlresolver/5.2.0/data": {
    "jar": "sha256-eHOMCWTjI0mKVaOqEW+9LE4WwKAV3CYFYTrs73/LQZc="
   },
-  "software/amazon/smithy#smithy-build/1.72.1": {
-   "jar": "sha256-NUYs6Zagio7nKVAa98CQeM4zssbR4MOqltxBs48nysg=",
-   "module": "sha256-ItAN6FeGycTcBMDd/PgBE4LGeIQZGxEZ+aSy3hIr26w=",
-   "pom": "sha256-bn4c/8ZyrgI399KzMRdqIPi4e7i6K7Mfrow2eQ+YeQo="
-  },
-  "software/amazon/smithy#smithy-cli/1.72.1": {
-   "jar": "sha256-1JNqFhu0xlcIkuK0grJFVPGUOPzOKdB9aRFfJ55AvNA=",
-   "module": "sha256-bx01BAjcAoBjHsSWzmp+8+t3B6zcQnemOtt0CaenA7w=",
-   "pom": "sha256-M9/D/PqRutdiC24UaRSQlwtt4DNtytO6kkaMo4P6djs="
-  },
-  "software/amazon/smithy#smithy-diff/1.72.1": {
-   "jar": "sha256-7cMlfB0IyMBLskKqoYFcYGVVpI4/zT3K8vmzzzouxiQ=",
-   "module": "sha256-cfE3zSlcmiXR52h7pqcbvwwL5Qs0ZueGNMsk1/eXtCk=",
-   "pom": "sha256-PL2XnWpxXJotP3orHunaItE0PLalwzNJNzj+wDkFDlU="
-  },
-  "software/amazon/smithy#smithy-model/1.72.1": {
-   "jar": "sha256-OWpLaG9fYV6ilF6JCnz/i1fZtJx3NnbPVWVPaWfrkVY=",
-   "module": "sha256-7jJeTTtq8g7R9AgS8WCbBhUxahmoIgh9LPwjZp4d7FU=",
-   "pom": "sha256-VP/nQ18fVj9GJ2B2jRz0T/3+VuE1dZR1LFIA3CoUW08="
-  },
-  "software/amazon/smithy#smithy-syntax/1.72.1": {
-   "jar": "sha256-Jp8U0K0j/BKaiEgaGLC+dn/qFDwRv0Zr4q/etjFmgMQ=",
-   "module": "sha256-dpBwINhJRTKBX5MrE7nIbYJmfaFctbcJyeAVnTf+Qco=",
-   "pom": "sha256-X82YDOjvFIg7cyZBSnfPg0WpWP61u4uKokGPuP0jwxE="
-  },
-  "software/amazon/smithy#smithy-utils/1.72.1": {
-   "jar": "sha256-fKe+RwN8rw5bpgjj6Jl44l8PrAzUZ44PTLxQdm6Z6CA=",
-   "module": "sha256-VtNjFpus5LU2fj0Mx274C8+NwEU8/M7qycxfwz22Q1o=",
-   "pom": "sha256-V8jkDj2CHxHIqkmwzMD3D5ntBscPp0PD1YdgbikDy50="
+  "software/amazon/smithy#smithy-build/1.75.1": {
+   "jar": "sha256-TYMmS+7nnnFq0ejD1e6F+YL1JFUOjYb+yibspAaw3Oo=",
+   "module": "sha256-n54t8ppgQzS7lL4CObzZP6PNiyVMxtAOPlZ/9HApXfY=",
+   "pom": "sha256-uDLBQYphDg5rXPLSDCqjEYigkb5Dwa5J1MEJ5mQpYnY="
+  },
+  "software/amazon/smithy#smithy-cli/1.75.1": {
+   "jar": "sha256-zwgJ/B2zCFwxA9rgYeUTshmni9ED+gQbFVZCmDEGiRM=",
+   "module": "sha256-TE7RzDPerE+Dt0msOmXbYl7k43W66Cgswz5vifYP1is=",
+   "pom": "sha256-PhoXS0tvnECkOfwH2rvCQglCjHWEyvj0fFHmd2J8kUI="
+  },
+  "software/amazon/smithy#smithy-diff/1.75.1": {
+   "jar": "sha256-cx0QLgWMpxNVscoHSOYK1qyJwCqB73JCZO3LByXFEU0=",
+   "module": "sha256-Q+1f4zurBDD31gljL7fvQVQTMw9uWuOTnm8TkmbzgfQ=",
+   "pom": "sha256-9+8R1khPXZA82y9p1oeq5YsRWP6Grt1yee7uY5C8Okg="
+  },
+  "software/amazon/smithy#smithy-jmespath/1.75.1": {
+   "jar": "sha256-B9BI3rOqE/sRiDMlFMAo4C2nnf8VGIWoxi6hXyVHau4=",
+   "module": "sha256-E23EbustR9S/hGzEIP1rSuM45F6riWkYfTu/fZCJ99g=",
+   "pom": "sha256-Z44DuA1mAGhOyydbFymk/8epTj7OgNCIYU0eILSZUso="
+  },
+  "software/amazon/smithy#smithy-model/1.75.1": {
+   "jar": "sha256-C64SIeUizVzOJ+sSu0AGxrAymotSiBnEBwCI+E6YLyw=",
+   "module": "sha256-cWyrN6SU0edzCqphIsbYJ8KqCeZlE7Q8B34In1HfFkw=",
+   "pom": "sha256-isTK6Jj3N2k1h6qi27oNseRvnuWwiGn2GCXhBG5Z2uQ="
+  },
+  "software/amazon/smithy#smithy-syntax/1.75.1": {
+   "jar": "sha256-5QNzvAKlaMrEJ1sC25Y8czu61/lTSZnC+Oa+V8ZV5B8=",
+   "module": "sha256-ZW/CqnUv/LnvDWLIqL8UroAcPAOO4mguKD1FkiyjUoo=",
+   "pom": "sha256-i1SOCbz4mDjQKw/4EiTuqx+3yjE/FkhUNIC9TZMdkGM="
+  },
+  "software/amazon/smithy#smithy-utils/1.75.1": {
+   "jar": "sha256-QIVCNmVLkSK7mQecP0vorwCd7bIPXhHqFKGd6x3mKlI=",
+   "module": "sha256-wI2E8wol30DefQ5ZMjy8eH2Xi9uR21aCaMzRDKMsFAU=",
+   "pom": "sha256-ylxhV2IzF16WJ3tnCJ0soznYD15e78Dx/U/w2MKf5ng="
   },
   "software/amazon/smithy/smithy-build/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260716202240",
-    "release": "1.72.1"
+    "lastUpdated": "20261125195338",
+    "release": "1.75.1"
    }
   },
   "software/amazon/smithy/smithy-cli/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260716202242",
-    "release": "1.72.1"
+    "lastUpdated": "20261125195343",
+    "release": "1.75.1"
    }
   },
   "software/amazon/smithy/smithy-model/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260716202300",
-    "release": "1.72.1"
+    "lastUpdated": "20261125195337",
+    "release": "1.75.1"
    }
   },
   "software/amazon/smithy/smithy-syntax/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260716202315",
-    "release": "1.72.1"
+    "lastUpdated": "20261125195337",
+    "release": "1.75.1"
    }
   }
  }
diff --git a/pkgs/by-name/sm/smithy-language-server/package.nix b/pkgs/by-name/sm/smithy-language-server/package.nix
index eb7a60b7be2a..528ebd0a3632 100644
--- a/pkgs/by-name/sm/smithy-language-server/package.nix
+++ b/pkgs/by-name/sm/smithy-language-server/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "smithy-language-server";
-  version = "0.9.0";
+  version = "0.10.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "smithy-lang";
     repo = "smithy-language-server";
     tag = finalAttrs.version;
-    hash = "sha256-BnnZKADY9HiSy8mlwuh+e7g6Zz422l/rx1NTSRgexIU=";
+    hash = "sha256-YxaOiT5cLVyCnFCa48eHydn1OYqiZ7Xg/kCvX3uCkUY=";
   };
 
   nativeBuildInputs = [
