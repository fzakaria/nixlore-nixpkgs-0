From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] rush-lyrics: 6.6.0 -> 6.6.1
Date: Mon, 07 Sep 2026 11:48:49 +0000
Message-ID: <560856.patch.7c6874d41dfe@nixpkgs.nixlore.dev>
In-Reply-To: <560856@nixpkgs.nixlore.dev>
References: <560856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560856/commits/7c6874d41dfef4556772bf33e1efd589e53cb9c4
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01a056bd0b65f7dbfebda2cf907a07ffd4988d3b)
---
 pkgs/by-name/ru/rush-lyrics/deps.json   | 298 ++++++++++++------------
 pkgs/by-name/ru/rush-lyrics/package.nix |   4 +-
 2 files changed, 151 insertions(+), 151 deletions(-)

diff --git a/pkgs/by-name/ru/rush-lyrics/deps.json b/pkgs/by-name/ru/rush-lyrics/deps.json
index 0917c16aeb5e..12fffb917d0e 100644
--- a/pkgs/by-name/ru/rush-lyrics/deps.json
+++ b/pkgs/by-name/ru/rush-lyrics/deps.json
@@ -229,13 +229,13 @@
   "androidx/compose/runtime/runtime-saveable-iossimulatorarm64/1.12.0-rc01/runtime-saveable-iossimulatorarm64-1.12.0-rc01": {
    "klib": "sha256-s5oiyq7N7z52bqSWq4nawo1LB5XxcJpLMYP6FlYN0q0="
   },
-  "androidx/databinding#databinding-common/9.3.1": {
+  "androidx/databinding#databinding-common/9.3.2": {
    "jar": "sha256-goFjgqKp3sTwqxfHnO8IqeT+S5fYlqwg1/IVtt14ixg=",
-   "pom": "sha256-qdQ1bgKqKskFwFQOT1EHUDY/Ah4EN6QVTDO2ox5sXis="
+   "pom": "sha256-kCnahq4ft2D7Q910zOJDJRCU+n0ARl3M46VOjpySYR0="
   },
-  "androidx/databinding#databinding-compiler-common/9.3.1": {
-   "jar": "sha256-j0LeOrbWyuH7U6FNM5bEmwHWpEkhznDP0WQXe65e07g=",
-   "pom": "sha256-ceJN+kTdsGtpuytUGR9PNm8VmfmJVnDcgseNisQcbnU="
+  "androidx/databinding#databinding-compiler-common/9.3.2": {
+   "jar": "sha256-RXaRdwc1H151FTgsB4BlH++TusFT9PZBadbPd6VMCYE=",
+   "pom": "sha256-ubXITiLuVrbwPCITqKR3ySdIHEjAE99TOUspxrz3bdY="
   },
   "androidx/datastore#datastore-core-iosarm64/1.2.1": {
    "module": "sha256-l2ux5x5HqiUTO/KbcOtuFUcfb8Puhyj1O6bm8DVC2EE=",
@@ -671,97 +671,97 @@
   "androidx/navigationevent/navigationevent-iossimulatorarm64/1.1.1/navigationevent-iossimulatorarm64-1.1.1": {
    "klib": "sha256-lVmW9YFQ+wFkrYQeQdQYHzQtPdfq+3ED36YK/Lca/X4="
   },
-  "androidx/room3#androidx.room3.gradle.plugin/3.0.1": {
-   "pom": "sha256-T2y6kkt/t20aOnFgSgFd0PCaGdN3tx8LvQHR+XfKWss="
+  "androidx/room3#androidx.room3.gradle.plugin/3.0.2": {
+   "pom": "sha256-6xc4UPo9yKhtHi1twCOUZ/3+npxkzb5m0PVKOUvMkK0="
   },
-  "androidx/room3#room3-common-iosarm64/3.0.1": {
-   "module": "sha256-RfgMkREF3F6KciLv/w/w5SLZSvg0Rss8S0aGqOq3Nu8=",
-   "pom": "sha256-nSlp8Pt5ddDOQ4s5hoYU741aNm6yPEjq4bcU7UMzrs4="
+  "androidx/room3#room3-common-iosarm64/3.0.2": {
+   "module": "sha256-Wnj9GGmOJs8MMP1GZnyKBYdhi454lnWeTtmp4Ec+YrE=",
+   "pom": "sha256-EkP2Yn1lXYpsue7b9w/LjHWp8ZmYmcNRVATZdh7K9pE="
   },
-  "androidx/room3#room3-common-iosarm64/3.0.1/metadata": {
+  "androidx/room3#room3-common-iosarm64/3.0.2/metadata": {
    "jar": "sha256-Z+30gdaixFEM7Xrf4+Qk5Nj2OIRRsSPicDwTxRJDRoM="
   },
-  "androidx/room3#room3-common-iossimulatorarm64/3.0.1": {
-   "module": "sha256-0CbUi+VLati+wl3HSALEPHVp3B9WKl16lF+bYJmAAbU=",
-   "pom": "sha256-bqJHyEWHzdalVu8DDgDXWUq/kZnL94xNVsi1XJKsFYQ="
+  "androidx/room3#room3-common-iossimulatorarm64/3.0.2": {
+   "module": "sha256-ufSt2P2pwh4oRK/mOhzWab0rEMLXtYPpJHxgsJA20fc=",
+   "pom": "sha256-PLO+gUW1o5rdLIM/6sF78ym7lGxdLpToGWLRODsE31M="
   },
-  "androidx/room3#room3-common-iossimulatorarm64/3.0.1/metadata": {
+  "androidx/room3#room3-common-iossimulatorarm64/3.0.2/metadata": {
    "jar": "sha256-Z+30gdaixFEM7Xrf4+Qk5Nj2OIRRsSPicDwTxRJDRoM="
   },
-  "androidx/room3#room3-common-jvm/3.0.1": {
+  "androidx/room3#room3-common-jvm/3.0.2": {
    "jar": "sha256-i77GUB/cRNxD4B1KpDsrUJwVfDPqG9IROZyk+CMlLcs=",
-   "module": "sha256-cq8kSf4uzS0BQqCQms2LOovpgPVtfMZjXAH1CelAPIA=",
-   "pom": "sha256-8zpU+QDTg6X9y1s3mKHvdl98bMD5QY7SDa2x8lWrFkc="
+   "module": "sha256-QZXCPj9hFhUCyochQgO1N12fpzzDRq3x91aI7f4WHB0=",
+   "pom": "sha256-g5sTSQAVWvt36h9LoPYaZV5wddlm4+RD5ntgeVL7jZg="
   },
-  "androidx/room3#room3-common/3.0.1": {
+  "androidx/room3#room3-common/3.0.2": {
    "jar": "sha256-CCM2YSe8+A/jBgWS5wKleltuKHIdHN0+RshwvwR2dyw=",
-   "module": "sha256-gwijWdK6mmYwiokvi9a+rYf8AQ2cXzYbGYXCU1miOy8=",
-   "pom": "sha256-1VFBtUVxGG32KlPabrrwU8k5srtg7+S8lyrGJmh4IMY="
+   "module": "sha256-T6y6EMoFMyKLpdqX9/FYsHj7KD5TkppFSQixD/cKVko=",
+   "pom": "sha256-uyekltUzzwcQPwvDtXQjq+HW7CWFdkGs0HWSnvLwLOY="
   },
-  "androidx/room3#room3-compiler-processing/3.0.1": {
+  "androidx/room3#room3-compiler-processing/3.0.2": {
    "jar": "sha256-1hIpDl3hvtwdSUmW36Cs4qcrVHXhOccjG+0j+7BO9S8=",
-   "module": "sha256-PL4c7PdAjSEu6Om1+m2iXmVyyr1xQIb1M+h4HtF0HCc=",
-   "pom": "sha256-Hj3hMkxBuSLtZC39YqRNX0Th5eZs1UeQZaB1lbC+h2U="
+   "module": "sha256-605KShA2CbxmII9htMDjB25vlsXzPd8UeorC5xCipwA=",
+   "pom": "sha256-uoq514AKf/M4PHWxBgu5elAxtgCnKP2FmxsmqqUZ0rg="
   },
-  "androidx/room3#room3-compiler/3.0.1": {
+  "androidx/room3#room3-compiler/3.0.2": {
    "jar": "sha256-VHWKrt4GARus8AuXV9AJqvxtBB/q1Cc8UFzDEzwpsRE=",
-   "module": "sha256-KK5w+zsQYjtq9GTvpQfDj2skrwL1Y0euFRjqq+SGqKU=",
-   "pom": "sha256-R4DpFVB90dFpR5jaNbj0a5w6p9wZaGqop2FWt3xgeqo="
+   "module": "sha256-qi5qFI88zicbuzZ+QGF6k1Kc2ZOCrb9hkT/bm2Qyq8w=",
+   "pom": "sha256-0uvUxbDYHN8MpzxRrOQlUTMFHPg6KbEcjfHsOVE3kjY="
   },
-  "androidx/room3#room3-external-antlr/3.0.1": {
+  "androidx/room3#room3-external-antlr/3.0.2": {
    "jar": "sha256-P7Ur3wf1JpltqNVOR4alda6OUweJV5K1O4muA/jbhbI=",
-   "module": "sha256-L9YhOHQK7t/BzfSjqPJCvSH992T0neb1HQ3V7Q6skIU=",
-   "pom": "sha256-0Dmtq26pVnJTYAO9fPo2lEedmJoOYcVgLmoB4gAEGxg="
+   "module": "sha256-F1Jhc2nmB4E0H4TGqub5Z1xYduQCP1UxQ+ufiByA7Go=",
+   "pom": "sha256-/yr6XFa0L83g2RjbsziUTF0eceaLsTqO+QJrD0wQNM0="
   },
-  "androidx/room3#room3-gradle-plugin/3.0.1": {
+  "androidx/room3#room3-gradle-plugin/3.0.2": {
    "jar": "sha256-HlhgO219cXPO+Pj0Cb1034Lwf6fJNp8mi3KYPJHW7fQ=",
-   "module": "sha256-pOEviyTkOqGMF8d9rZZwvBrThgcIK5gZBTkutyfzRqg=",
-   "pom": "sha256-pYIs7NbiyoenOzgJLcKqqp0AGcgTQKHqP4tMPsqRv/U="
+   "module": "sha256-1J5rM7brfnxa1R5JDBAGehDwXHUec/J8D7UpnFZO2bE=",
+   "pom": "sha256-zNeJvYcKegH6hZfWzaiyq92mPdfTzUQvoG8QHO5eFIQ="
   },
-  "androidx/room3#room3-migration-jvm/3.0.1": {
+  "androidx/room3#room3-migration-jvm/3.0.2": {
    "jar": "sha256-mqoCKcvKbOxLmeu8R8YcjxEx+NwTjeWLlrKAtLrXAG8=",
-   "module": "sha256-Qj1Qz6U8i6lJab9Ju3tstR5E9iwLk5mg62tVo7xW3GI=",
-   "pom": "sha256-ngfT8ljUGG8kiF7Y7pmwfZEhBS/C3ku/f6+83x1TS+M="
+   "module": "sha256-8SqH+4zSbA0KjfwLihlQ+6Pjaud9hMoE+juI2l9W7So=",
+   "pom": "sha256-jO5f7NG3L8EWxkjQGzyOY2bplthYwtG1W33ebJzVJrk="
   },
-  "androidx/room3#room3-migration/3.0.1": {
-   "module": "sha256-B77Omvzx7ZpZJBOD4MtoVcMgk1VbPs5WyMkJUATiMvA=",
-   "pom": "sha256-gIAiju09BWSb9RgjVo/UP+12VD7wFcIBKGK+hx7eAVY="
+  "androidx/room3#room3-migration/3.0.2": {
+   "module": "sha256-oho1xUmwwcNdpsP2kFfMboQcEyY0tPXYt2h6f9FFP6w=",
+   "pom": "sha256-mOko+1EGe5FJku4750ofLDqc3o3PQzetCF1KLygjLJs="
   },
-  "androidx/room3#room3-runtime-iosarm64/3.0.1": {
-   "module": "sha256-ylAI1y3mivLoS9m6CQTS8XLlhLkaGI5Zf+Nr0Shb+6k=",
-   "pom": "sha256-WwbW1Su6OLzEC2bP62imBvssvPmDoIYc0/0U+ktcfVo="
+  "androidx/room3#room3-runtime-iosarm64/3.0.2": {
+   "module": "sha256-GN4q2fEpgNqelUNn4GNqgpZx4vCefBeO4cWbzMYhiA4=",
+   "pom": "sha256-czmjy7RAsBOBZ6vxaiMgwdUZyuP34RzhcW1KGqYIYpk="
   },
-  "androidx/room3#room3-runtime-iosarm64/3.0.1/metadata": {
+  "androidx/room3#room3-runtime-iosarm64/3.0.2/metadata": {
    "jar": "sha256-r8JojbcTOYZxoJBVDMjrbo4dC0SYqErLgqjieFNfkOg="
   },
-  "androidx/room3#room3-runtime-iossimulatorarm64/3.0.1": {
-   "module": "sha256-XS6wAQVNUQJEv5jgeTYOfBM01ePmPJ29xZzFd8MEFMI=",
-   "pom": "sha256-trKrD7VevVS2oHRrdRaUER2FTgcpy20fX5GV9zOU1VY="
+  "androidx/room3#room3-runtime-iossimulatorarm64/3.0.2": {
+   "module": "sha256-6/kwWTOOc8QR9nVCfMnLRaaYSsN06bMzCk8/S+lu6QA=",
+   "pom": "sha256-i37iGpeewKKlszwYpB0EexJ+vUco6ndVqHUTr9ChT7Y="
   },
-  "androidx/room3#room3-runtime-iossimulatorarm64/3.0.1/metadata": {
+  "androidx/room3#room3-runtime-iossimulatorarm64/3.0.2/metadata": {
    "jar": "sha256-r8JojbcTOYZxoJBVDMjrbo4dC0SYqErLgqjieFNfkOg="
   },
-  "androidx/room3#room3-runtime-jvm/3.0.1": {
-   "jar": "sha256-fXJGUUpoX7a3UeblLZkglmACRGL6sdIW/YCBmpOWDB4=",
-   "module": "sha256-oCgbrxXDGJfhUiOaLulWUcaQg2ei2Wu8z6GlOklFWSM=",
-   "pom": "sha256-aVKLPkINC1yPbkf2IIyzvXTk/u+kdxvzAIMbHKpFeFk="
+  "androidx/room3#room3-runtime-jvm/3.0.2": {
+   "jar": "sha256-0y7P9LmY5nTd7BCms8rOwQddaBbmZjS+DpvE7dIrOAc=",
+   "module": "sha256-9xnxhmsuRwYF4jjkHaDIMq3NYOpFfAqCtEHNRTK5Jjk=",
+   "pom": "sha256-YQnYwHxSLeBlh389iKf6BlHGjpWzZZ7J+wEDfzbti/4="
   },
-  "androidx/room3#room3-runtime/3.0.1": {
-   "jar": "sha256-uJF4arO1+UDNMk2RswDIF24gLvc9J0WUMe5TOaWYCj0=",
-   "module": "sha256-Up8taG/1Bh4UgIAXfkeW6GFnET0NcJUBWBt1uV5UgJc=",
-   "pom": "sha256-yL1NDdUOMOPkhQZmJzGniwiYxdwIrrNUMkWw1N+5HmE="
+  "androidx/room3#room3-runtime/3.0.2": {
+   "jar": "sha256-Hs41B8xWrXJXdGPfY9FHuGP9lJOYQyDS87brHlpL6zI=",
+   "module": "sha256-PcbK2Ts11f78fYaldRmOwz03ego5x6JscYCBiXqF1LE=",
+   "pom": "sha256-tl+DqtF6Uaw6pZjjhLO4MCS8CJxqNDpntr03eL5bfII="
   },
-  "androidx/room3/room3-common-iosarm64/3.0.1/room3-common-iosarm64-3.0.1": {
+  "androidx/room3/room3-common-iosarm64/3.0.2/room3-common-iosarm64-3.0.2": {
    "klib": "sha256-JRVC4HDPcHvVklH4qNAYjVLIAEBtbIk1zwSw0IN3vH4="
   },
-  "androidx/room3/room3-common-iossimulatorarm64/3.0.1/room3-common-iossimulatorarm64-3.0.1": {
+  "androidx/room3/room3-common-iossimulatorarm64/3.0.2/room3-common-iossimulatorarm64-3.0.2": {
    "klib": "sha256-vZJVv4wCx6Fq/S8imguZw60VW0Yic4v/ljWuBtdNxIg="
   },
-  "androidx/room3/room3-runtime-iosarm64/3.0.1/room3-runtime-iosarm64-3.0.1": {
-   "klib": "sha256-T9rd6hMNcCVHbdfxve5p2JzzEGofdEV5HOZtEpXth3w="
+  "androidx/room3/room3-runtime-iosarm64/3.0.2/room3-runtime-iosarm64-3.0.2": {
+   "klib": "sha256-yrW/iM4o0yF9xLkbn8wDBROM81sReVmlAXtkYAeiJ3Y="
   },
-  "androidx/room3/room3-runtime-iossimulatorarm64/3.0.1/room3-runtime-iossimulatorarm64-3.0.1": {
-   "klib": "sha256-i+nV/ixAWn8O4U4KHoxLo3mN7xE3iKMYfMdoOPwgKNw="
+  "androidx/room3/room3-runtime-iossimulatorarm64/3.0.2/room3-runtime-iossimulatorarm64-3.0.2": {
+   "klib": "sha256-WS+ZkTrqNYGJI0X0p0Yon97dA64ekh52dQke1L2U3Sc="
   },
   "androidx/savedstate#savedstate-compose-desktop/1.4.0": {
    "jar": "sha256-wCqYsMKzXN3iRcC/5uf/RTx7bQal64aB0lt/VLh06kg=",
@@ -950,128 +950,128 @@
   "androidx/sqlite/sqlite-iossimulatorarm64/2.7.0/sqlite-iossimulatorarm64-2.7.0": {
    "klib": "sha256-Xtm7uPfcM0uYNte8uY4dn2UtXwOGlAZPrp230r9JW0o="
   },
-  "com/android#signflinger/9.3.1": {
+  "com/android#signflinger/9.3.2": {
    "jar": "sha256-fYISbJSDtUAXOmWwNU/ifwZ+yFyOZGdnlYc2QKBrKI0=",
-   "pom": "sha256-CSYW0eNrT/5fw1klNlR7erkRpgSIpDlbLmZuVVQNUqk="
+   "pom": "sha256-A+WKoTitDW6sefNGzf7bJchECkFxQ+/y2fOR4Zinpvo="
   },
-  "com/android#zipflinger/9.3.1": {
+  "com/android#zipflinger/9.3.2": {
    "jar": "sha256-ChmE0UzIBw9zTdzFqUfxIt/uNkzb4YWVr7aRqoA4kOA=",
-   "pom": "sha256-FGbpNWjSTGsySL/b5Mg7D1XgW2G5WAyJRYKf3kZgCr4="
+   "pom": "sha256-Bew9Gs7dMsajgmhHcbwU6/313PsnraObceyvdiqmTks="
   },
-  "com/android/application#com.android.application.gradle.plugin/9.3.1": {
-   "pom": "sha256-lnT8wnuCmLIRWufuJYNtv1yZyKHcRzVhtRZ6GsK2a3o="
+  "com/android/application#com.android.application.gradle.plugin/9.3.2": {
+   "pom": "sha256-rmYSda9VfBcLaMIqraLd6u9HM6YeJzyscHAFGaykFAU="
   },
-  "com/android/databinding#baseLibrary/9.3.1": {
+  "com/android/databinding#baseLibrary/9.3.2": {
    "jar": "sha256-lroqXwAIRtMXrN2Q3mp0KXAaxWVz3izMhCPSukBEb9k=",
-   "pom": "sha256-EokmuyH/5wL4nsO8+Eplulg0dJDNWCUHLjyS+G+Od/8="
+   "pom": "sha256-tD9wOMwREzFAmAkJziQ2S8o4JLCfBAlZfxaJPbiQ6gU="
   },
-  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.3.1": {
-   "pom": "sha256-zA0uAddI+V0od8ZzLSzk/Rl2SGQbe6dj7KMVoy1rnRc="
+  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.3.2": {
+   "pom": "sha256-I6gGtFhwCbS4YTi3hpgExzSkagS6Fo8ITerOoiOdxyA="
   },
-  "com/android/library#com.android.library.gradle.plugin/9.3.1": {
-   "pom": "sha256-kKf14FXa2ErEOLBYmbxfHgRCQUkIm/HhrG+aS1ClTA4="
+  "com/android/library#com.android.library.gradle.plugin/9.3.2": {
+   "pom": "sha256-O/9gdXL1spseaXLlwCxE84Sw5xJaLV/hnSnKb/CMM0Y="
   },
-  "com/android/tools#annotations/32.3.1": {
+  "com/android/tools#annotations/32.3.2": {
    "jar": "sha256-MukCJq5Me1ntYbBmia6DVrqwgM159laUVf2SklQ5ozk=",
-   "pom": "sha256-Su4/tPXrrJ20JGWiIHfsHmz7J5jZopeZljsgwkLyel4="
+   "pom": "sha256-K37dh44fDY900TdBW4QM8SvhLEG3cOn9/JxzJIsyG7E="
   },
-  "com/android/tools#common/32.3.1": {
-   "jar": "sha256-LLXftf/xRAiPGIh8Y8jnNoA07eMedBNAWsMlHR65oUc=",
-   "pom": "sha256-JrqSM5TvGcvT4qUxqIwBjR96hz7mG64YeAtccaqSmQM="
+  "com/android/tools#common/32.3.2": {
+   "jar": "sha256-zbbe5XThrkH0B7bF/kwXWq7yJrQXKuUu6yb1toMS2xA=",
+   "pom": "sha256-LPgABrTM39/kdw7fcrJqNXatMNd8kfNQdJRd7oXvlgE="
   },
-  "com/android/tools#dvlib/32.3.1": {
+  "com/android/tools#dvlib/32.3.2": {
    "jar": "sha256-UuJ/E2TNtdT1MfUuTuxa5I2gQNqpQX1PBt32oXmaBl4=",
-   "pom": "sha256-oWwMX99GotcWPF8MylNb/9VtxfLw4H5nTiPBmWUaqAY="
+   "pom": "sha256-fqHHJjCv94rs2g1unoxMUQ/7azH6XT7ur0Ax53qKj8w="
   },
-  "com/android/tools#repository/32.3.1": {
+  "com/android/tools#repository/32.3.2": {
    "jar": "sha256-uUcLsB+9j8rUhH4dEJZ7IPqTJVNhwNKyED/G3P8TsXc=",
-   "pom": "sha256-I5WOK1KCf4u6/ffnRX9RHq6GqstfaXJXXWxKCCGf3wA="
+   "pom": "sha256-h3a3Bh2eLWfpn1Ilk79Z9LSmDE8wLx3K4L4IJpLLsQQ="
   },
-  "com/android/tools#sdk-common/32.3.1": {
+  "com/android/tools#sdk-common/32.3.2": {
    "jar": "sha256-fTQwgkEHHkgvR8y3xbpT6DhYNmkFBhl5rk7UYjxtzdY=",
-   "pom": "sha256-p9Lii7VvfZWScm63lumPFicwRmxupyLM7Bi+19bC5n4="
+   "pom": "sha256-n52kfH5IOfkK7QjXfK56GRUlfit6c/95NTu4Nhqp8Yg="
   },
-  "com/android/tools#sdklib/32.3.1": {
+  "com/android/tools#sdklib/32.3.2": {
    "jar": "sha256-RDPKN52wqfe9Cl1bkxsKxnF0exB5FwbcDUKjSNrLt4I=",
-   "pom": "sha256-6w/o5i36EakHdlmM57bxHj8XNRq3X0IgonHTVWbF+eg="
+   "pom": "sha256-nvRYlErLfGHpYQ3ZdCDcgNHEnRk8t1mZDRdFgEfK+zg="
   },
-  "com/android/tools/analytics-library#crash/32.3.1": {
+  "com/android/tools/analytics-library#crash/32.3.2": {
    "jar": "sha256-ieM7Pq8F53V2yIyhSkWMR9/gc177+kjuGOX6hflfbyo=",
-   "pom": "sha256-MXeJhfsOZK1mEGb0Ai0mtp7crCH9KBbr7b0zm2RCSAg="
+   "pom": "sha256-W32ipPWHMaR99HeB35I9ohWYWuUzJcNrUn8a4s2L/ms="
   },
-  "com/android/tools/analytics-library#protos/32.3.1": {
+  "com/android/tools/analytics-library#protos/32.3.2": {
    "jar": "sha256-6eP1AhuOxkFpsumkkjK76LKiPi3PMSI/mCFjIWsy0w8=",
-   "pom": "sha256-CKnyxaNvGJFOcpQYt6kZyhorqg3aN+JkLikHkE7NINs="
+   "pom": "sha256-4c9FvBWJOVij8C2qeJAIVmzbLZXNbiXeao0pTrmOkN4="
   },
-  "com/android/tools/analytics-library#shared/32.3.1": {
+  "com/android/tools/analytics-library#shared/32.3.2": {
    "jar": "sha256-FyoDexHa4PLLa1xHoAHJAa/PNjHGN1JvVF5FF7lztos=",
-   "pom": "sha256-lY0cItqasU4SOGkObKuhWOZqBRgKStJnL+1BOvcv6cw="
+   "pom": "sha256-IFKVZM/QsAnmAoDJb4GCMuHw1umpK+yDMBla2/P2r7o="
   },
-  "com/android/tools/analytics-library#tracker/32.3.1": {
+  "com/android/tools/analytics-library#tracker/32.3.2": {
    "jar": "sha256-8IPoJieYHb4TErXoBelHDSa0/1bQmuj93M6Phi0ugHo=",
-   "pom": "sha256-g48pgttR8kzTCJXEeBJCjwxYT83evL0G/1oSeDHktnE="
+   "pom": "sha256-+TXq1rPLCIykP9oqnhp5UOnrevhbHPUq2di3ZLeTyqk="
   },
-  "com/android/tools/build#aapt2-proto/9.3.1-15703166": {
+  "com/android/tools/build#aapt2-proto/9.3.2-15703166": {
    "jar": "sha256-W83XH954Y8aMZ+5Kac+GIG+9Oi3mb1o+RiXOX7Tq0rU=",
-   "module": "sha256-o8WXbWWnh4IrQn0RQRDG5qt/qvuAcQeMM4BLskYDh4I=",
-   "pom": "sha256-+Baxu8UUqqY1UYZbNQQSs1OZRiYowdwLE4DsghYlKzI="
+   "module": "sha256-K9hUCIt3I/vpNRQ3GZtjNp/cutsolhSnnul/E9axh04=",
+   "pom": "sha256-dqkYT2XUBVUXxFjIAodV5uwnX/pmULnc6It7MgnBv+U="
   },
-  "com/android/tools/build#aaptcompiler/9.3.1": {
+  "com/android/tools/build#aaptcompiler/9.3.2": {
    "jar": "sha256-qqPajpWKyUwzUihCJMgsDxU9y8k3bZ3cDY6TUIeEkwI=",
-   "module": "sha256-BxWgM637xsA0NJ5Fh/wSYy8vo/76hZF041CTnOko4DE=",
-   "pom": "sha256-kHDXzZm0mqeu4/3jogAZPEXCvdRkhaX5/p3/Og4OOJQ="
+   "module": "sha256-iMQbrUZ8Yc5to6ci3LSi5Zi/kNMiNF9D9PG5zxvYeCQ=",
+   "pom": "sha256-MN/yvAgbpjcVomid63l/NbiZJfpacM5WCHxMUEC9Ack="
   },
-  "com/android/tools/build#apksig/9.3.1": {
+  "com/android/tools/build#apksig/9.3.2": {
    "jar": "sha256-VizQqIiQlg0uzkjhFsYfEociIvHcwwaJB5k4K8AZsgE=",
-   "pom": "sha256-d++GaP+QFATu4vPowhI1D24yHu/ZCHVtJr+qVuPwNO4="
+   "pom": "sha256-Fu1El8G49jV9Eg4Jg1FIpB7R2EPc0tQiKt+NrvdCLII="
   },
-  "com/android/tools/build#apkzlib/9.3.1": {
+  "com/android/tools/build#apkzlib/9.3.2": {
    "jar": "sha256-pxRphRErupEYwEsOl0W6tzamZzqBQ/FGfC8+TCYr3iQ=",
-   "pom": "sha256-dGpOQfFztE+vSoFe+lD+ZtD3zCdiZjknZUsxBEc14FQ="
+   "pom": "sha256-Iafgq5+4oagiLcZ5GzbhQpPs7c/JGt9JnWLTVpayLd4="
   },
-  "com/android/tools/build#builder-model/9.3.1": {
-   "jar": "sha256-8do5jdQNKJrlZgIrBXx8572Ttg0NdH+ZONtkXwyHK/w=",
-   "module": "sha256-FWVoWoCVsXD8jYu7nBGX3U9L3FUuVBrwbzySiIFSoOg=",
-   "pom": "sha256-rgtHtqCsI1SLoJaomFEKEVUAlK/+YJPVE1I1BDYV1R8="
+  "com/android/tools/build#builder-model/9.3.2": {
+   "jar": "sha256-nLuZCC88Q7HMZSZ2Jxv7ZCqJ1yDszedyxqS7BDmPVJ8=",
+   "module": "sha256-e6DlAOiHmH3bNvS36o/N4NwZ+fRjwPGD0xX1v8TYzqg=",
+   "pom": "sha256-0iejMWZwix5BrBgjbJ+LZ5l9ILQdwB3y5FlWAm4KEa8="
   },
-  "com/android/tools/build#builder-test-api/9.3.1": {
+  "com/android/tools/build#builder-test-api/9.3.2": {
    "jar": "sha256-PN8Mr4sqEE62I51Oo+labCC6Lnb6CtETTI6T53V71DI=",
-   "module": "sha256-IhOs5hBmNc8XDhw/aSznBT56oLJCBJDZgRfag7Evg8A=",
-   "pom": "sha256-yQNOMW1P+N79xh8dOgJB/SK01Wc5h/Qe+BooSWl/Vd8="
+   "module": "sha256-c+YSohpB8BQilnrDWLAGzqDOYfPjGVzhEhl7cwAcCgA=",
+   "pom": "sha256-ASmqA6HfvzCjNGXO3WbpRMwFdJ3qnhU7t+Yh0HoTxe0="
   },
-  "com/android/tools/build#builder/9.3.1": {
-   "jar": "sha256-hz4On+2odi6tD/HOYMMMwr8cCFnhOSRacjJI2ZiwCfo=",
-   "module": "sha256-LmEbS3sL6/33lJfM+JnnL2BThTcCVjcqSiLM6bTKUoU=",
-   "pom": "sha256-1uwopMlNEWJ/flwz53SGhZXqb3/dNUtrKYeptc6HUdA="
+  "com/android/tools/build#builder/9.3.2": {
+   "jar": "sha256-IN0WaIm4EIJDsBl3m9/s96CCCK5BZfiKKjQi80rp4oI=",
+   "module": "sha256-/aoGrSlU0WkMX2nBS0F9NegOHq91WAMBZ4Glik7yp04=",
+   "pom": "sha256-JBh58PiDTWosVtEldnioaEcYfq6ifeOGVR+3a4XUQIw="
   },
   "com/android/tools/build#bundletool/1.18.3": {
    "jar": "sha256-zK0YUU/ZfbAQhWsrvtQPSB+LqTSTaMl65U1y41Z9AXE=",
    "pom": "sha256-+mdLOblsrpgBXzhQ82bP6wD+bHrqLZCyDAF7kOCZba4="
   },
-  "com/android/tools/build#gradle-api/9.3.1": {
-   "jar": "sha256-Iv4StzDJElqDSo0Ax4RTzh+UtTiDMePTHXhAnXKYgS0=",
-   "module": "sha256-GrsKs4U3FN4h1YnUp6jXwB8siLenDnYE+WLwuCzfomg=",
-   "pom": "sha256-lpwraf+XSG7BGtcEbZxC01yRNTkZsLrtozxz/XdpuQY="
+  "com/android/tools/build#gradle-api/9.3.2": {
+   "jar": "sha256-CQYmayNwOSQekFyWiA/rtXhLuR5X7w75HeCOq4oymyE=",
+   "module": "sha256-dFt2z16uFynUEMWAF1Obvq32Xz+Nhzp9MesogNitdto=",
+   "pom": "sha256-kxsuQQlsAMGdaMkZkw61yQo1ha5PbdO5CYjDHp7OIHQ="
   },
-  "com/android/tools/build#gradle-common-api/9.3.1": {
+  "com/android/tools/build#gradle-common-api/9.3.2": {
    "jar": "sha256-X4zrFzgDdwfRZvebE73gUgJKY/xSuK0RrSy8eA77uNI=",
-   "module": "sha256-ZUQS6Y5s7ZQNPTCGKGYvwf7Heql5C6wpHEHQm+pqHB8=",
-   "pom": "sha256-npZjthy8rwlAJ7txjESy5pQsOdIsvAPH2kuqyxmKj7Q="
+   "module": "sha256-fVC0rXrO2H358Il/R3gHdjw1q2v2x0z4YsaAK7GLJIw=",
+   "pom": "sha256-70AHww2/Sa68mo+/W6xfWu6LXRLowTABz8NWIF1jW0A="
   },
-  "com/android/tools/build#gradle-settings-api/9.3.1": {
+  "com/android/tools/build#gradle-settings-api/9.3.2": {
    "jar": "sha256-IoR+ifElKUwwHVHuW2Ab9UGk4MU4MM3P6oMARs3GImc=",
-   "module": "sha256-BKJlGiunlPSerC40HDCN2fTROJ9Hw1JiDaM7+DSHIm0=",
-   "pom": "sha256-f7G2OJ3uoHXqlVnJ33QSpALlobqp5iKE6fu5PzrEqUw="
+   "module": "sha256-cSI5cpSnboVK9ibqcj2BoYnvMQlrkmF7Ctwp3on97y8=",
+   "pom": "sha256-hK6jjfrjT7czywXDTLf59kmOiaU39BgeGcVsvUvi1jo="
   },
-  "com/android/tools/build#gradle/9.3.1": {
-   "jar": "sha256-Sun1XO8RWXjef1AuSeoWPonHioq0CUNQSjfJSLlOrbU=",
-   "module": "sha256-YjfuJG0h/lxjeMsGGindxEJqTw3PG8ZuckVqSFvTIYI=",
-   "pom": "sha256-MQuHrVDZMsfOiKQk6YKNRgU2pSSi+RwrFlaRUYPEJt0="
+  "com/android/tools/build#gradle/9.3.2": {
+   "jar": "sha256-86EARQja6wDEU1vVYgfH7C+VikDXVDRmN55N5ruUeHM=",
+   "module": "sha256-bwWx7jixdXUIy0+z8h+KjQStwpG4MykUtRx017s5hdk=",
+   "pom": "sha256-2or37NsjZdmRDPvZFu+VcYNkjf/lGWgRvjYuo0MDHKQ="
   },
-  "com/android/tools/build#manifest-merger/32.3.1": {
+  "com/android/tools/build#manifest-merger/32.3.2": {
    "jar": "sha256-41/3qgpLKWYNWLCmZ997VDqoX38d1GKh3SsCGjoXWjA=",
-   "module": "sha256-iyvToBePbjJfO5v36oe2kmVos49K0v9SXbWLvV7ZMS0=",
-   "pom": "sha256-bhBSu+KElFzeDHjodFct7+pNmXgkXMAMd0pqwO7zH/0="
+   "module": "sha256-cYPAkwo8n5xVd6cnJsrC2d85PxqjgXQ/l+uQDWddAOs=",
+   "pom": "sha256-/lcetRGj+PrTVUruUwFC/rxSWx2wV2YWwyKkUk1vHzo="
   },
   "com/android/tools/build/jetifier#jetifier-core/1.0.0-beta10": {
    "jar": "sha256-Jqu0oTkn2QYhacUEyelP6A6a46T3tauIdasAdTapH14=",
@@ -1083,26 +1083,26 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/32.3.1": {
+  "com/android/tools/ddms#ddmlib/32.3.2": {
    "jar": "sha256-i8jt8GN6m1IP6/g7ELV/MSDeX18ylcsjLJBGT2XUQxg=",
-   "pom": "sha256-GTO4SU/N5LCx730I57Is53Nisx4w/lIq1AogfBWuZqQ="
+   "pom": "sha256-V6kVScb6q63OuGz9GF65vhIc88dK7BFMLedL/57YKUQ="
   },
-  "com/android/tools/layoutlib#layoutlib-api/32.3.1": {
+  "com/android/tools/layoutlib#layoutlib-api/32.3.2": {
    "jar": "sha256-Ek8E66gAM+UIB0igV5cAOoHJBt61t2Zjq8KJ0AmUPoI=",
-   "pom": "sha256-dN3bgr+mYYG1jkynMoj3y5wnY3ADpb3sjEW2hZLZR8k="
+   "pom": "sha256-VquDjzEX5MwDIMf7Xg76ZvhjAz8eJk/1+fRGEEIUmFI="
   },
-  "com/android/tools/lint#lint-model/32.3.1": {
+  "com/android/tools/lint#lint-model/32.3.2": {
    "jar": "sha256-26dxnsK6n36AAUfdIftXvmXg7zFaNzVvaHjYEiLoL8Y=",
-   "pom": "sha256-6oSnaf3jICQmmMjqtQtM7TLKLgLLnpLu6pRvkBrlCKE="
+   "pom": "sha256-lg5/SNjzW9vQX+d8MbQSkQn4O5dN3tci+jQf5sqNEW4="
   },
-  "com/android/tools/lint#lint-typedef-remover/32.3.1": {
+  "com/android/tools/lint#lint-typedef-remover/32.3.2": {
    "jar": "sha256-4oHpCm/8gxgA5kUXvo8bIwpjZ77CJvGwzhqA1Fc96t4=",
-   "pom": "sha256-UGyBfXGfsH0N8TXhiIjexXF8HJtwGlq5Eb2Ja1fLmEI="
+   "pom": "sha256-ebfIweYFYKoTyMExsZ1UI+roIMN5NEUqBSIWb3UXvNE="
   },
-  "com/android/tools/utp#gradle-work-action-api/32.3.1": {
+  "com/android/tools/utp#gradle-work-action-api/32.3.2": {
    "jar": "sha256-3od3Omd+h/YZx1HDBq9u5zoEp7JuXyBf/yh3KNivSs4=",
-   "module": "sha256-Qz18BGs0B5EMKIPki6SUUekol8IDHavU34U+xalcGoA=",
-   "pom": "sha256-VzjG3Xe21wuEoO2Piowmweb/UbeLhq3my8Z75uTF6y4="
+   "module": "sha256-9MRgBQahVm02+xqdJ8GH9JI2nArmcTUjq/9mcVuh1xw=",
+   "pom": "sha256-HYB2KVCfK27TrEFkWvCxkEPIsmJY0Q3FYJUVzf0rhLc="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -5099,9 +5099,9 @@
    "jar": "sha256-cU30voGVRf9N4fNqohg+DeqUtMjN98op6ciZGbrzY2I=",
    "pom": "sha256-89F2jvL7UxBIPb6R4w6fo2x7Pi/e5pRaCLujEBQtKcE="
   },
-  "org/jetbrains/kotlin#kotlin-reflect/2.3.20": {
-   "jar": "sha256-40b6PD/0RR9fcHoxKIf9TIVV2kjMFfqdsrqTwz+J+BM=",
-   "pom": "sha256-iwC9L+srtVON85aVQXTZ3cDsVA00ElhjA1ObHpZVwzM="
+  "org/jetbrains/kotlin#kotlin-reflect/2.4.0": {
+   "jar": "sha256-8NjokIYk60R4uxMen4hzZmgNLiOXQRleVI+lyQaWO5A=",
+   "pom": "sha256-nhge5PIdScXIVQw8/KcZnBdZCo3z0eopPjlnmOTxCEI="
   },
   "org/jetbrains/kotlin#kotlin-script-runtime/2.4.0": {
    "jar": "sha256-GW6Oy/Y9r0d+NOZ8L4ce4jKue/izd0Mth20bv50nPeM=",
@@ -5138,9 +5138,9 @@
   "org/jetbrains/kotlin#kotlin-serialization/2.4.10/gradle813": {
    "jar": "sha256-4OaeExlPOkj+csXh0MGHTQbWmjtLmmHwqSubufRQAVc="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.3.20": {
-   "module": "sha256-fV4z3nFM3ddQeGQgmMvL7pfBg5jQNLd9MrSwdLlQOTk=",
-   "pom": "sha256-/Xtj7fb31urrwWoYVgu7koszQlYepcnR92kZiw/puYg="
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.0": {
+   "module": "sha256-sDh/gRgDrxUU8aojhbRgw7gTxvQ861bPreavqiBpedg=",
+   "pom": "sha256-/RpljtvteICsPgoNvSCuGkbJh+QK9UTjprEQglu+/PU="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.10": {
    "module": "sha256-Xa9+3NbWMF0LASG+WXqdUElrq/0pkL32sI/XACWpTdE=",
diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
index 32722a7e210e..6486c9758d7f 100644
--- a/pkgs/by-name/ru/rush-lyrics/package.nix
+++ b/pkgs/by-name/ru/rush-lyrics/package.nix
@@ -34,13 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "rush-lyrics";
-  version = "6.6.0";
+  version = "6.6.1";
 
   src = fetchFromGitHub {
     owner = "shub39";
     repo = "Rush";
     tag = finalAttrs.version;
-    hash = "sha256-8BdlNUQvPm8bk9X0JG00NYy/EANSHvh9TfqMIK1jJhk=";
+    hash = "sha256-bUsr2JKAXZPNfRoAnbo433ojfioQ6v6IzNCzUaYMqAA=";
   };
 
   patches = [
