From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quarkdown: 2.7.0 -> 2.8.0
Date: Sun, 29 Nov 2026 17:09:33 +0000
Message-ID: <595134.patch.87368ee0f826@nixpkgs.nixlore.dev>
In-Reply-To: <595134@nixpkgs.nixlore.dev>
References: <595134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595134/commits/87368ee0f826309dee9c964c75281352eeb75be7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 905c5bb6d773f020188392a949441ef715e6fbf4)
---
 pkgs/by-name/qu/quarkdown/deps.json   | 84 +++++++++++++++++----------
 pkgs/by-name/qu/quarkdown/package.nix |  6 +-
 2 files changed, 56 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/qu/quarkdown/deps.json b/pkgs/by-name/qu/quarkdown/deps.json
index 4be07c4b5d1d..4f9ea2975082 100644
--- a/pkgs/by-name/qu/quarkdown/deps.json
+++ b/pkgs/by-name/qu/quarkdown/deps.json
@@ -909,15 +909,15 @@
    "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
    "pom": "sha256-GNSx2yYVPU5VB5zh92ux/gXNuGLvmVSojLzE/zi4Z5s="
   },
-  "com/jsoizo#kotlin-csv-jvm/2.0.0": {
-   "jar": "sha256-OWW0CIhYWUBxyjj+pLEE47zQ7sdLxotqVXFGcQgxTd4=",
-   "module": "sha256-phpvBpLva3y1Kwn66bRcl8CrBEM9kF+lhokbyBP+dLA=",
-   "pom": "sha256-rsCySR9TEpOUg6YonML9uMsnCwgak87Dxe0Uls3E7L0="
+  "com/jsoizo#kotlin-csv-jvm/2.1.0": {
+   "jar": "sha256-UvoqtG2Cpce08lWJ05YPXydIST2Z9QOM4Ili4+X9WWU=",
+   "module": "sha256-RfOibTXLWpY+UPmk8uz5t9po/iPGFNFXK4UTlCh0rME=",
+   "pom": "sha256-EDXF+0avyaXDE+GDaJeWhP80sL5LGtCXYAN19BgasSQ="
   },
-  "com/jsoizo#kotlin-csv/2.0.0": {
-   "jar": "sha256-QVrxJRH2KXWHz8e8eQuR6wo/bw6u6uWb1eEgbZFKzeY=",
-   "module": "sha256-KOzRMtmlYLM9M467cK6zsUq6AdbU5hR1DhaB1vhDd7g=",
-   "pom": "sha256-In3kxtgaIbUnhtfVKxH06ArQ6IVPtmM651DKKAABBo4="
+  "com/jsoizo#kotlin-csv/2.1.0": {
+   "jar": "sha256-HPCrJebf+asOgWcd/gj6yy1wI4UbAOKIn1Di4c33zhI=",
+   "module": "sha256-GzTEc1yUbpRTWemzrRdme7TUxD9+u+8YRLka+BugwT4=",
+   "pom": "sha256-iqAHbsTMSZlis+eZqa7BRHFHsM8X0tEbWogI3hO5R5c="
   },
   "com/mohamedrejeb/ksoup#ksoup-entities-jvm/0.6.0": {
    "jar": "sha256-bEHrQuT33Se3po8jS3TqgCAn6d21I9sJN2kCuiMlkYU=",
@@ -1104,15 +1104,15 @@
    "module": "sha256-jEotV+as26voaNBzogpyFg9f8E2GnKDywCxo/0MgOV8=",
    "pom": "sha256-c0bbP8EpotVImyRD8RY4HVaVEfTxkfBRbf9Nnag8E4k="
   },
-  "com/quarkdown/bibliographer#bibliographer-jvm/0.5.0": {
+  "com/quarkdown/bibliographer#bibliographer-jvm/0.5.1": {
    "jar": "sha256-d0bmZelwBW6PocrGFHqjwb1F4xbdefWF8HbRQk4tqHk=",
-   "module": "sha256-GPiDQ4wUZGYMG/CpiAe0/b+B/3hk3RqZNyd0U9O9CG0=",
-   "pom": "sha256-TkQXqHg39fpMlYKYLnzRj/A017TtRHd861WtbXNzMOA="
+   "module": "sha256-BcsFDB+CBz5nzOlyNamBsHBwkB1ZOxTyJ0WKHWfav9s=",
+   "pom": "sha256-NpEbbw3qEnKt5DsWliSV5t9ZOi/y4jsxzMRRPKTWF74="
   },
-  "com/quarkdown/bibliographer#bibliographer/0.5.0": {
+  "com/quarkdown/bibliographer#bibliographer/0.5.1": {
    "jar": "sha256-wrOHOSc/gYSs/+/+K5PoOoqfarFnNQ5yozMf6Ak1UQ4=",
-   "module": "sha256-TGsYrZ8eXhBLCPS8lbDVNkwR0zg65ra8IRGJUv4WWx0=",
-   "pom": "sha256-FzvoRpR2AJ+FHqy1ApPD+sS599zNHm3qaJRPBzotv00="
+   "module": "sha256-s1HbNZpcbCgwQTCCiS57azahIu0ZtPGoHemzyX7rg90=",
+   "pom": "sha256-6l7q+GvNdJARIJ4W6U9Q1mpLG/SfSURwGHAHFWbxHhw="
   },
   "com/squareup#javapoet/1.13.0": {
    "jar": "sha256-THUX6EinGzbQadErs79Gpw/UzaMQXYIrDtLhnAC2kpE=",
@@ -1238,10 +1238,10 @@
    "jar": "sha256-bXp0TkAnZJ+7UIld+Ul9EJ+Yx2amNwYv6NLqu7MUC6Q=",
    "pom": "sha256-zPSjA0b1AnuUlqvVYpCsJtFZq/K+ZN8SZWEdyUALnWg="
   },
-  "de/undercouch#citeproc-java/3.5.2": {
-   "jar": "sha256-E7vvDf+UrLpUmIEnwEgV7yfC3ptSiBCiyNjhnl3ZLEs=",
-   "module": "sha256-qkwauIcgQmwBsq7aiS2nv39M7ESJAwFw4F+LKd2eXPE=",
-   "pom": "sha256-lQCGYqqZA3uaY/IhtBFq0Wu3lgh7CuBcmfbPUzXPDAE="
+  "de/undercouch#citeproc-java/3.5.3": {
+   "jar": "sha256-ap7SCFACDq/GLSRAvzJrh6xDx0zzvCbczDxrnb05unA=",
+   "module": "sha256-ZIrP+4Qc3LXSneFXK68ft+z3x9V6VpQRnivSOkEckCw=",
+   "pom": "sha256-5cCxqM7XWPDl2f4zPQ5hkLIJn1VJMEqIBAgyR/qQfIg="
   },
   "dev/drewhamilton/poko#poko-annotations-jvm/0.18.0": {
    "jar": "sha256-rgFjfbjjivDRhIWVqmTIzad+mAzatzfkXTg44hjFQKY=",
@@ -1603,16 +1603,19 @@
   "org/apache#apache/35": {
    "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
   },
-  "org/apache/commons#commons-lang3/3.20.0": {
-   "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
-   "pom": "sha256-fKg7JwnB56ngO1ds1BQiGQN5SJqAhm5UL4yLlVQRoqo="
+  "org/apache#apache/40": {
+   "pom": "sha256-nHn1daWatbYi9ZEWlBGk/c+rcfjcBEC+rth6xrm5Qfc="
+  },
+  "org/apache/commons#commons-lang3/3.22.0": {
+   "jar": "sha256-LqiAUshmK/UYdPQVlGe6JLBAsi39VNJZbhGTaJbHYZI=",
+   "pom": "sha256-8tGwEaoBCvG0DHx6wwZ5FMoQHxPaf5z2/GdxyKnoJRg="
+  },
+  "org/apache/commons#commons-parent/107": {
+   "pom": "sha256-Ozi6axUrCWFi6IOz8Q7xxAqPN8+dk5KjTKuP1YCpj/o="
   },
   "org/apache/commons#commons-parent/81": {
    "pom": "sha256-NI1OfBMb5hFMhUpxnOekQwenw5vTZghJd7JP0prQ7bQ="
   },
-  "org/apache/commons#commons-parent/92": {
-   "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
-  },
   "org/apache/commons#commons-parent/93": {
    "pom": "sha256-qItfYWWmWb+DVEGDe8xcU+mf3nm5LPu4aYjOKVTNUmc="
   },
@@ -2252,21 +2255,37 @@
    "module": "sha256-EJbeli9v5td80RjB3K0FZnFaDDxHKnGNgZig8Rux1ms=",
    "pom": "sha256-Cvue9QxEkPo5oqhWk8e11/JNI8g4cCVZsqHxJSo1HW4="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.9.0": {
+   "module": "sha256-0RrPnfTLjwsBXNARZici1ySQwIiZhCJOpW3+TCc0rqQ=",
+   "pom": "sha256-jQD25Qd/O76Bod8yi+te79AIzI+B//5srNUm8BXcnoQ="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.9.1": {
    "jar": "sha256-hYneC3xHa/3QKiRkFoX2Ca3nL15ZXPKQnBaKzbp+a6Q=",
    "module": "sha256-bg1bxVGvKIRyg5eerohOnfGsSgldSM9nCQtpYe288uU=",
    "pom": "sha256-xC9KI5StvopK5ViFKPX2Tl1O3ddDQkCMLyU8xslcI6U="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.9.0": {
+   "module": "sha256-hhg+j506LZqCiIN4+tb5V1hhk1nkXfty7K9sCwcmOFA=",
+   "pom": "sha256-1DAvY5qQe0AlwH89LuQ+3KC369+2rtWA2k0gdjQLIGc="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.9.1": {
    "jar": "sha256-Siu1X59CjfC/p3WsVAZAzA5tYz7Gb1IM0hV7/hC+L0g=",
    "module": "sha256-ACtgq7Zief9ZVJz6LnnHLI2uKeGbDEZJjtlZsOcClYE=",
    "pom": "sha256-kuCEpM0bw0w4gQNbC/dV9M44Tdg/2ddyZWCEuTEt3g8="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.9.0": {
+   "module": "sha256-GtjQ5PgKNhxWevWqkEYHYp5TAN7hU6RnPmUX+HayFDY=",
+   "pom": "sha256-fLkR4mPRz0Lm1zY+1WAaYaxYgZdo1SB9+RsPaeIqbOg="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.9.1": {
    "jar": "sha256-dl2IUdjKaUcGkxMxuSOGhEgAhn4EG3IPHxk9vah003A=",
    "module": "sha256-tToKE0wAD4MvTfJcRgRdaOYVMkkUHapOBs9VZCOH5R4=",
    "pom": "sha256-aaAhOJ7iqClIQtPdHEAIxcXfIMJdcmprrWZD70IM3yA="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-core/0.9.0": {
+   "module": "sha256-+QJWEkHN4gRxfh6u368DBumKuZZ5rLemY6rqgfFaNiA=",
+   "pom": "sha256-rYa7iYQNaLA2Wz0hnRACStrUxkZOBBNsakKeG7do/qY="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-core/0.9.1": {
    "jar": "sha256-7yi18O49Zm/1B49uGwjAjRCj/ioWkUHfx2PeluqvvK0=",
    "module": "sha256-kK017PfkovutRYa+tMcSQEgKB1ZPLCtcG773v3GJwb4=",
@@ -2333,14 +2352,14 @@
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
   },
-  "org/junit#junit-bom/5.13.4": {
-   "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
-   "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
-  },
   "org/junit#junit-bom/5.14.1": {
    "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
    "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
   },
+  "org/junit#junit-bom/5.14.4": {
+   "module": "sha256-il6Y0THefXqtse6Iv9htZuYqfC4qQHSjskmLA9I262Q=",
+   "pom": "sha256-Vwbo8poKB/Vu+76koGcHk0FBlLuNJNgUO6Hnh6LzKFY="
+  },
   "org/junit#junit-bom/5.9.2": {
    "module": "sha256-qxN7pajjLJsGa/kSahx23VYUtyS6XAsCVJdyten0zx8=",
    "pom": "sha256-LtB9ZYRRMfUzaoZHbJpAVrWdC1i5gVqzZ5uw82819wU="
@@ -2390,6 +2409,9 @@
    "module": "sha256-lJqFU1NY2cIKTBWgKFvZIoN4QNTM9auIpr6jtEudN0c=",
    "pom": "sha256-wJhAvuRccLCuOdQ96D3buVi/7bYoFrF5qubHXpT6XVc="
   },
+  "org/mockito#mockito-bom/4.11.0": {
+   "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
+  },
   "org/objenesis#objenesis-parent/3.4": {
    "pom": "sha256-yx9D0pjMhUu1W5k9MwAX20qUxmCZgtqBDwOTc/xiVKY="
   },
@@ -2445,9 +2467,9 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/yaml#snakeyaml/2.6": {
-   "jar": "sha256-yPepjnOUrdoC9jFySXEOTRtMeiWqjH6s4MLupS64v4U=",
-   "pom": "sha256-J3Ow6UiWTSHjew4dzzkCXmJ7hz4M5qoqR+I8N0MD4MQ="
+  "org/yaml#snakeyaml/2.7": {
+   "jar": "sha256-LhlOukWmfe4ZpOJy9KBLGN6AVOn1mLCUOC9trgsOS14=",
+   "pom": "sha256-Wei7/UPjVBwaPibxaMleyP7gB225Gs+k147elVCfJrQ="
   }
  }
 }
diff --git a/pkgs/by-name/qu/quarkdown/package.nix b/pkgs/by-name/qu/quarkdown/package.nix
index 5c862d334a06..52543d4cf10a 100644
--- a/pkgs/by-name/qu/quarkdown/package.nix
+++ b/pkgs/by-name/qu/quarkdown/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "quarkdown";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "iamgio";
     repo = "quarkdown";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m9iP0CtFS1IjoVVnVIrYFxfZidlKa0Z+j1OyVtLgxZc=";
+    hash = "sha256-8Kf0M3dYggIRg7QGXgogUXIZHfwXd5pHBrSbC5Pi5ko=";
   };
 
   npmRoot = "quarkdown-html";
@@ -39,7 +39,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    # Upstream's v2.7.0 tag still has the previous release's version
+    # Upstream's v2.8.0 tag still has the previous release's version
     substituteInPlace version.txt --replace-quiet "2.6.4" "${finalAttrs.version}"
 
     # Skip downloadSass from and "download" it ourselves
