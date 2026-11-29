From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rush-lyrics: 7.5.2 -> 7.5.3
Date: Sun, 29 Nov 2026 15:16:09 +0000
Message-ID: <595074.patch.48bade785e87@nixpkgs.nixlore.dev>
In-Reply-To: <595074@nixpkgs.nixlore.dev>
References: <595074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595074/commits/48bade785e879895eda14a4b4d3f66f795e6caae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5722648f8aff784d5843d4180e674dc5d2693e64)
---
 pkgs/by-name/ru/rush-lyrics/deps.json   | 736 ++++++++++++------------
 pkgs/by-name/ru/rush-lyrics/package.nix |   7 +-
 2 files changed, 382 insertions(+), 361 deletions(-)

diff --git a/pkgs/by-name/ru/rush-lyrics/deps.json b/pkgs/by-name/ru/rush-lyrics/deps.json
index 0b63f4ef01f5..ae9fb4465ac9 100644
--- a/pkgs/by-name/ru/rush-lyrics/deps.json
+++ b/pkgs/by-name/ru/rush-lyrics/deps.json
@@ -51,67 +51,67 @@
    "module": "sha256-mAOREpmtfxBJH7AM7QZ3H0dLv7UNLLk0sExeV79pFZA=",
    "pom": "sha256-Wn8tmNFKL4YHDqKdhJDiYpn0jwhQtpG3lU0293kQ5T8="
   },
-  "androidx/compose/runtime#runtime-annotation-jvm/1.13.0-beta02": {
+  "androidx/compose/runtime#runtime-annotation-jvm/1.13.0-rc01": {
    "jar": "sha256-1a+8UJkZSS3fu33d1ICg+8te0eZBosP7UtF9F4mSG4k=",
-   "module": "sha256-rS5xp3Q9lKudb33r+8eFO8wIIesxBtziglVlvXs+PR0=",
-   "pom": "sha256-NrPRu4cnMM0ST36U+lOLi8cc7phpYzmfKb3+G5PypTQ="
+   "module": "sha256-6zEU5jZ+kEbEFwLAyJ3k4P9KBJiC8NguCvvGZM5ZvbA=",
+   "pom": "sha256-p01N8HIJ7HvIFIQCppNelaoIRQ1KdxNBuuSu27kC5lo="
   },
   "androidx/compose/runtime#runtime-annotation/1.11.2": {
    "module": "sha256-NhSpP6QePns7dSfjf64wXhswojyyKF+s428wXbuC9Fk=",
    "pom": "sha256-Smd2+thKJeT9sP3AaLiAilcuXMDpvscSsilMHjmsCTY="
   },
-  "androidx/compose/runtime#runtime-annotation/1.13.0-beta02": {
+  "androidx/compose/runtime#runtime-annotation/1.13.0-rc01": {
    "jar": "sha256-PR3IYU0Jv04IRSckS873oO61VteB05tT6Y+evMg1424=",
-   "module": "sha256-rnIoIRrDKoA95DKYPUoMq+cWptmJvkML3nD/kqA8x7g=",
-   "pom": "sha256-KVU61FBBfmiBcNHo9LQFh8a0AnRNYHKn871vSY5ojKc="
+   "module": "sha256-zx9a9L48u8Z1yDn5myqskHIwcKda5jD7BQqvYvhNW2Q=",
+   "pom": "sha256-yEL3lkDQyGcT5weVVDNwqtwFjabCUYaZF0oeYwZa5g0="
   },
   "androidx/compose/runtime#runtime-desktop/1.11.2": {
    "jar": "sha256-aVUa7o+SEUkhgW89mqpmBiEE2yKO1XEKZmb3rb36/jw=",
    "module": "sha256-b5bQGrIJuGKdS8crPLYqzT/hKshtjg/0349RsopLKkQ=",
    "pom": "sha256-EtXDwmN11h2Sv/Bn09S8gJ5H3KE/I9H2BuVUcBJ80Do="
   },
-  "androidx/compose/runtime#runtime-desktop/1.13.0-beta02": {
+  "androidx/compose/runtime#runtime-desktop/1.13.0-rc01": {
    "jar": "sha256-tAxuYmaannQIGD1/NIVTHFHoc82M373m35SUCX8nwW0=",
-   "module": "sha256-SVq4i66C938pPoSr9HxM67CAi5r9tij4xfMN5qIBPX0=",
-   "pom": "sha256-Xzk80+FKzOL8N49n9nuytVw7StNx6VAUB+FbTq/uSuU="
+   "module": "sha256-fRlfcu7XmB1LPmXNpz3FMU0KLO1AYN1KMJxUhWddf8w=",
+   "pom": "sha256-76PU86AMs21WzR6P7NWZ0PdBz/dd9VSi8zuwl35rMpo="
   },
   "androidx/compose/runtime#runtime-retain-desktop/1.11.2": {
    "jar": "sha256-m35ip98zPDPv+eGm1sJQik2P5LekN3gHVTj+PaS8RIU=",
    "module": "sha256-jnF2lFlOIuU+IBhrzSS9g6J/QcAQP1sr3LPsRXNCQn0=",
    "pom": "sha256-x7EjehNSlhZPkgt+FUwmSyv9rQVSVQBDdhV4cA6jNdA="
   },
-  "androidx/compose/runtime#runtime-retain-desktop/1.13.0-beta02": {
+  "androidx/compose/runtime#runtime-retain-desktop/1.13.0-rc01": {
    "jar": "sha256-e9yl1Pte64lA7yEF2jOj5QYk5KFGDif3iwTNnZgmHyg=",
-   "module": "sha256-Nenmjw5Dm94gD9OpkziDSwtIvlwPpLPMp5sJVj5fzfE=",
-   "pom": "sha256-mWxcmJ/JJcer4ZsGXELbzKmfbwfU3PLDzgLnWNxwhrc="
+   "module": "sha256-2NYoDrGfSTrZ6bWf7fsaOvNfomb16rTBPY1TMllzlHc=",
+   "pom": "sha256-r55nCFnYmZeP31uA4cqN2E4ffOWxZCjWy5NdyS+cAbU="
   },
   "androidx/compose/runtime#runtime-retain/1.11.2": {
    "module": "sha256-zetoCiKgEn2QY9hj1syYoi6BIXIeGHCZYdU9EpytGHI=",
    "pom": "sha256-H9Opc9dmUGpvO9tc80BY7xISKV3219XNeSPWtkXPoZw="
   },
-  "androidx/compose/runtime#runtime-retain/1.13.0-beta02": {
+  "androidx/compose/runtime#runtime-retain/1.13.0-rc01": {
    "jar": "sha256-wKcgkLEPUBCqdAe/gN+ZVss59tId+povfXlVUjc6Gww=",
-   "module": "sha256-tnIQgugQxEXdTja7pO1d/uZ8VrVXBex8+XALIbaLEOw=",
-   "pom": "sha256-8TyZp25U33Ss0ouLSjp/N7nt1dlP3brA2wbXRYgSMz0="
+   "module": "sha256-svRnZ+s11IGHkylJpUCr6O7/Yeq4fz6p8DNSVEiwjl8=",
+   "pom": "sha256-JHYFV+DTD2NTprJ3gNtCMO8oBIojJmP2i6dkCpqxSkU="
   },
   "androidx/compose/runtime#runtime-saveable-desktop/1.11.2": {
    "jar": "sha256-saF+bCJt67Qsoif1gEWdnZ3qYtQqqOaF71bNfOdwsaE=",
    "module": "sha256-qRjbULEcx/dEJhf9My0a3Ut72bIqIOpMfYHfAeZNe1g=",
    "pom": "sha256-nUKDfFDNQ3n/5QKT55cT1APh4+73w4HEES6XX24TtDk="
   },
-  "androidx/compose/runtime#runtime-saveable-desktop/1.13.0-beta02": {
+  "androidx/compose/runtime#runtime-saveable-desktop/1.13.0-rc01": {
    "jar": "sha256-njxbF8mTsQvAgsJ3xQdLYy5XcBy+wuqLiqxqmIlr96o=",
-   "module": "sha256-Ksn+lkCmRikqf9YxYIkazzfMst6qj88CvLPiXCebdjc=",
-   "pom": "sha256-TtjAG3AYFMZS6gdFHXlJcNpWowcDu+b3TbQExq1oVaM="
+   "module": "sha256-0ct4Eh7P9rJt29VcN4YY40NpRWAk11gUFtTulBEwxjE=",
+   "pom": "sha256-pql/zrmlBC+Zvn85dmrf7G4NLaY02hML16zpCk+tmCE="
   },
   "androidx/compose/runtime#runtime-saveable/1.11.2": {
    "module": "sha256-L0uS8+cbpnQ5rVI2sge9WWYmzNVb7nDYEfLU1+CApk0=",
    "pom": "sha256-70hZYCbjOYhPNdacUpiMQqyWb0vINRa/X3zyEyh8oic="
   },
-  "androidx/compose/runtime#runtime-saveable/1.13.0-beta02": {
+  "androidx/compose/runtime#runtime-saveable/1.13.0-rc01": {
    "jar": "sha256-HHfXf/qqBwSsxd1hnfrNiDLv6kNWvk7+TfmJA2uB884=",
-   "module": "sha256-lbgmE6RQWmmi0POkor19wbCTjSqF66lzknYBCGEYltw=",
-   "pom": "sha256-MmQu2lPkeFS+tek+jRdIkZ+afB2whQnmDqDPbcEM+3Q="
+   "module": "sha256-1Vpkv9TrD27+S7O5zjzyLsgRbw70wdjTyH1j88jU9xw=",
+   "pom": "sha256-ywRFYHWwKLaEIdyYnd4+gO79z17B/Mo8glVk8uftCqI="
   },
   "androidx/compose/runtime#runtime-saveable/1.9.5": {
    "module": "sha256-U27v7Z1ajxdLteMIqJ1tDpO9S/y5eEjqNZZORVtww1o=",
@@ -121,18 +121,18 @@
    "module": "sha256-aLriuaUArmOAm45H/xSZcnvBSkJASOBVMum55WOqoG0=",
    "pom": "sha256-Zqsry2Myf6uC84jtBvgW/CIyfhdSEaibFIPN5CmLgAo="
   },
-  "androidx/compose/runtime#runtime/1.13.0-beta02": {
+  "androidx/compose/runtime#runtime/1.13.0-rc01": {
    "jar": "sha256-BT/eHT9uZFfQ4x+XBDSbgiPC4/rXBtBn1nYKWojUsFE=",
-   "module": "sha256-0AssbLxaqHaOtz1Yri+nYlg15yQHBRAuMnQ8PFSjiCQ=",
-   "pom": "sha256-8QNYpjjqf1FSaaUbypzezm0GYXs0+SSnPuxONP+2cRo="
+   "module": "sha256-V/92EPfyj0F3LRlxjmoqpmFWTOpNl95oMJxNLM5lqE8=",
+   "pom": "sha256-7+TxvL3E+O1rRSmW+D5wzs6CM/Db/7qyytGAff6vLFI="
   },
-  "androidx/databinding#databinding-common/9.5.1": {
+  "androidx/databinding#databinding-common/9.5.2": {
    "jar": "sha256-goFjgqKp3sTwqxfHnO8IqeT+S5fYlqwg1/IVtt14ixg=",
-   "pom": "sha256-QL6T2G1dWA+Bes5O9IqhaXIgaUAhP9INvTxIuX7UKvs="
+   "pom": "sha256-8VBitBmXEeJDmL3PElohwlfLgKCq+vyZoq6/bYbE56U="
   },
-  "androidx/databinding#databinding-compiler-common/9.5.1": {
-   "jar": "sha256-2ptaApfX0NOPooIrAdD9In5B6WiDy995zN3U5a9XL8k=",
-   "pom": "sha256-haW7TyLJDc9w6tMlcFkyV87Dfnfa6ncas2qeAKebsIE="
+  "androidx/databinding#databinding-compiler-common/9.5.2": {
+   "jar": "sha256-lYC6amOXX6xADt+qo1Vel5AVp5RH/iaCltUYOsrk0HE=",
+   "pom": "sha256-LpHXoUapA0QSYFZTHAcFF5g6kDy4bQpWDdXYnGPe5KQ="
   },
   "androidx/datastore#datastore-core-jvm/1.3.0": {
    "jar": "sha256-ICnB/Pxt/grMJEvP4QsF4zopFbY4RDG0/D8ABexzqRU=",
@@ -505,128 +505,128 @@
    "module": "sha256-WVYE8FWhJQjsPHdPLZDF5WQUumJGx1QXLZyVyKAOwE8=",
    "pom": "sha256-44ow/pqcy1dVMbJl/sjiMge9qYGJd6rklfP+dLnJ4fM="
   },
-  "com/android#signflinger/9.5.1": {
+  "com/android#signflinger/9.5.2": {
    "jar": "sha256-fYISbJSDtUAXOmWwNU/ifwZ+yFyOZGdnlYc2QKBrKI0=",
-   "pom": "sha256-2lffPHwoZcjv89C+8THCSAI6aZjT8iP8z7wIJ9x0qO4="
+   "pom": "sha256-sHMipnrdYMYbTBARVE68DxFP24t0NuJ2FKjJyhpRNYk="
   },
-  "com/android#zipflinger/9.5.1": {
+  "com/android#zipflinger/9.5.2": {
    "jar": "sha256-ChmE0UzIBw9zTdzFqUfxIt/uNkzb4YWVr7aRqoA4kOA=",
-   "pom": "sha256-CRK5Pa+PbGhJQpcvXf+D2RAXKyRB0PIcvm4BdeBF2ow="
+   "pom": "sha256-7TJdyfiKJnAn/3+01uQZN6yIVGs/Aflc0cMNdsVZ2Ec="
   },
-  "com/android/application#com.android.application.gradle.plugin/9.5.1": {
-   "pom": "sha256-ZHrqxcU0f1juLaATou9qI4MB2k9qnUKMGhLT6JVnB2Y="
+  "com/android/application#com.android.application.gradle.plugin/9.5.2": {
+   "pom": "sha256-U6ccSEcjBHFQ7iHhJxW+Yy89WVhBL7jN1BOGm66j6p8="
   },
-  "com/android/databinding#baseLibrary/9.5.1": {
+  "com/android/databinding#baseLibrary/9.5.2": {
    "jar": "sha256-lroqXwAIRtMXrN2Q3mp0KXAaxWVz3izMhCPSukBEb9k=",
-   "pom": "sha256-F858NVJ0bhzrTTeyd0xxx/sNsYFSTRaWnFicO8Hw8wc="
+   "pom": "sha256-JgJcIWg1VjIPjAsKPQNCdjrkveMsyL4g6tc2odoVG+E="
   },
-  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.5.1": {
-   "pom": "sha256-h7ifxaKqDOFN2ox/FD15etsgZb6XEbcpDyBH06smla4="
+  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.5.2": {
+   "pom": "sha256-n5ccJ+A3xW6QuFxBjRNpp+i77JRKUBolm24YKS95DLA="
   },
-  "com/android/library#com.android.library.gradle.plugin/9.5.1": {
-   "pom": "sha256-WtOdWym7C8Eu50PdFp8XT1i4KwQv5vkNZPSRH5PULrQ="
+  "com/android/library#com.android.library.gradle.plugin/9.5.2": {
+   "pom": "sha256-O+VcI8g1i0gKx9+bsf+CW94r0HSXx/P+PmahlH2ejCY="
   },
-  "com/android/tools#annotations/32.5.1": {
+  "com/android/tools#annotations/32.5.2": {
    "jar": "sha256-wsivrpCqcs8blONF95P0fkxGM28e1bBQOvxhMmA1Fjo=",
-   "pom": "sha256-muFk6+t0qAl1IHpXinw5ItzTkzwZ7F7v6qY4Vr5zasI="
+   "pom": "sha256-AbP4H+bGNwIGPNt3VOZUuH2vShGI3IRmPVl1G/zUzyk="
   },
-  "com/android/tools#common/32.5.1": {
-   "jar": "sha256-z5wp6qHDkL4/I1oIlj30edD3ywJ9T+kzR2LBvVTBmhY=",
-   "pom": "sha256-Glo5+rv+I/vkCNenCj0xuMn2Ddv+9IPCJQIIaV9M0qQ="
+  "com/android/tools#common/32.5.2": {
+   "jar": "sha256-XFhdMoQWeJgDkqBbQuj/vA7CbniSyiEpgvnjD0oHpDg=",
+   "pom": "sha256-anEyXFvxMTp2KKQkoYgPQ9h9Vn2xQu7FtKyVTbdoPbk="
   },
-  "com/android/tools#dvlib/32.5.1": {
+  "com/android/tools#dvlib/32.5.2": {
    "jar": "sha256-/5EKc0m8fyLtJgHuSK0npsW9J7WfgsRhChLQpMRov0U=",
-   "pom": "sha256-kQ2DnWpLT4PLr/RB7G/LiFKS4EWD56YSB8/yDUSxS6A="
+   "pom": "sha256-XQFatq01e1fOPJibrhtEusWOG5HtNLdf1B9pqZ0ptS0="
   },
-  "com/android/tools#repository/32.5.1": {
+  "com/android/tools#repository/32.5.2": {
    "jar": "sha256-+kdvyZRWEHjKB7LSLXIKmOWKa75PsZThABj++fFwUj8=",
-   "pom": "sha256-Pj29Tjnsma/hM0cdl16cZkFSvumbrCK5LbyeMOFaLDQ="
+   "pom": "sha256-oHjIPmhmRCXgwAWbuV4LgZUISdgalqjzHlOkLwemuhE="
   },
-  "com/android/tools#sdk-common/32.5.1": {
+  "com/android/tools#sdk-common/32.5.2": {
    "jar": "sha256-HDGuTa1f0i1sq8k4y9JKSELBM80kUvna+MoySJyQmwk=",
-   "pom": "sha256-WoiScu0/XNpeTaPKWVilVgENmBaytFJCenbu0dQKV1w="
+   "pom": "sha256-HPp6INuHcDErCZcmoVDLayOoT838RiKL0/U1wOkik40="
   },
-  "com/android/tools#sdklib/32.5.1": {
+  "com/android/tools#sdklib/32.5.2": {
    "jar": "sha256-SezFIi7VLjZTGRNYCJMtfyeaIhkEquxcz6dSk3NIctQ=",
-   "pom": "sha256-UfuF5+NPbMi/l6wD/TsUx/6DZUf8GQBqBiVPmxx65iA="
+   "pom": "sha256-DjzVa4t/AKZMPv4xqHKgSopZ79fJLJkdzeibtYlZAsk="
   },
-  "com/android/tools/analytics-library#crash/32.5.1": {
+  "com/android/tools/analytics-library#crash/32.5.2": {
    "jar": "sha256-ecDn1TMmMbutPABYaF6QJwpMLjB8twTZMfr8DY+wOtg=",
-   "pom": "sha256-g3RJCKLkQFvnStSDSuVcnAXUvykM0GLB0iNGHug6S9c="
+   "pom": "sha256-/vfm30NYdQa/SRulLWhv0INvkVUYa+mDbHN1saCDCa0="
   },
-  "com/android/tools/analytics-library#protos/32.5.1": {
+  "com/android/tools/analytics-library#protos/32.5.2": {
    "jar": "sha256-FPjVgAdFSxk/8YnzrGdDNz44TbOzJlnpMU3WjZLReHY=",
-   "pom": "sha256-2+uEj1ArEwGOQLFOzB3bbmDlDVIs1P88r74lFoecpNQ="
+   "pom": "sha256-ZqSo/wKTvJkHspSKug4gYOhw/+WUqinIizkfMW6AO80="
   },
-  "com/android/tools/analytics-library#shared/32.5.1": {
+  "com/android/tools/analytics-library#shared/32.5.2": {
    "jar": "sha256-JC35EJ3gius2+8d6sm2y7ka5sCKsTvU/GrnLCPf0F44=",
-   "pom": "sha256-UEMDVu0HBICfa8VySqAFRNOZ2wPeKPyzss5dFQf2GZE="
+   "pom": "sha256-3dpDEnO6v97mYnMWcTXj+0LNeMBkpKKuF3lXRAUjnq4="
   },
-  "com/android/tools/analytics-library#tracker/32.5.1": {
+  "com/android/tools/analytics-library#tracker/32.5.2": {
    "jar": "sha256-lZIMdprRdc0Q9TS3bpWc5kZijd70gJ0VHCD6IL1aauo=",
-   "pom": "sha256-rrZUU7PglYIePv3XEEdwvFI4WGnLT2LinzWSmyzGsWg="
+   "pom": "sha256-8lNaM7KdmrAB0MlIJVjxY9g1qWSkfLLFRrr4TG4l1z4="
   },
-  "com/android/tools/build#aapt2-proto/9.5.1-16666295": {
+  "com/android/tools/build#aapt2-proto/9.5.2-16666295": {
    "jar": "sha256-sYMakQD660aqNTusWxRFGLrqbraRYmWJaeIuYp9fj1Q=",
-   "module": "sha256-WYhcdDGoFUPXwIWGKzoibX3oa0/EMWyCcPYNZBKJBgU=",
-   "pom": "sha256-ayXbj1P3G/5VKuj6fPBfLsI8E2czCAzl02dg8nuxEKc="
+   "module": "sha256-g9Ywj/swEUih6LIyICPjA7jLjgstNstHYzWKFBphiyE=",
+   "pom": "sha256-ItVEah4VLqxiQ2bsQc3uPm8bof4ittf+Mjk8Q/3Map8="
   },
-  "com/android/tools/build#aaptcompiler/9.5.1": {
+  "com/android/tools/build#aaptcompiler/9.5.2": {
    "jar": "sha256-A5lt82CC8Q8cce5X/XU9RZNbyTUuYpUpS0cq3v/rNcg=",
-   "module": "sha256-ONruelafLeq0iPWQ7dfB3Sp6RWjNRkeD0Zem6IrrYL4=",
-   "pom": "sha256-6bH8TkVeLY+A42qiQRCcuEQH9mb+pclV2pZxoK4hxRQ="
+   "module": "sha256-jMpmpDYxiAyY2lDiX023m06XYKeDITPQtRffvjYC3KE=",
+   "pom": "sha256-a6s209D9u9sEbNDYn5GxiA73aNjBYV+uG+gk8GbEuCw="
   },
-  "com/android/tools/build#apksig/9.5.1": {
+  "com/android/tools/build#apksig/9.5.2": {
    "jar": "sha256-euLlmAx32FPjUTB07nyCK73NzeFmiInRf6p/6LyKqCE=",
-   "pom": "sha256-IMrCrXWj86IV3nJf3rwMmHAxexHctDCRRCzlyo1/cJY="
+   "pom": "sha256-6XrAsbsIWRRkdgg1pSN/X+t3XFvFHSf0WV88DariEbA="
   },
-  "com/android/tools/build#apkzlib/9.5.1": {
+  "com/android/tools/build#apkzlib/9.5.2": {
    "jar": "sha256-Znounf/1br0ttE2HRZ1mGFhXnp6WY2XH74+GHbPWMbI=",
-   "pom": "sha256-QHdKxruf8yesa4MLwYnfD7xmoJ/ZwJZo66RQEdMXUoI="
+   "pom": "sha256-48yDl/qySb6+UpHr6L0oVeatsgucL/EIXqfF6HXpM9I="
   },
-  "com/android/tools/build#builder-model/9.5.1": {
-   "jar": "sha256-d/qYSOniVISdd2BVvOLd7vPrl0bvk/Fkn5bLwahMdSg=",
-   "module": "sha256-pReY/4eZyxaq1SbHLny76cBYE7GTCAvdfr7x7V4hnDs=",
-   "pom": "sha256-SsAcjdPXFuvlz+o0YAISVrFNymfy3ZXglSkgrxEFVMA="
+  "com/android/tools/build#builder-model/9.5.2": {
+   "jar": "sha256-WHwL9rKLcbnYTAEvAJtwl0LcDsj/50d9ojDm5Ad8U6M=",
+   "module": "sha256-evPX15D2VJM+GCJhLx4at+gWUxFGbDP/EOV6gicN6fU=",
+   "pom": "sha256-wgvyZyK/EbkaaJe5gt1ekC1qnNkA4TkfISqYDZcPIEw="
   },
-  "com/android/tools/build#builder-test-api/9.5.1": {
+  "com/android/tools/build#builder-test-api/9.5.2": {
    "jar": "sha256-PN8Mr4sqEE62I51Oo+labCC6Lnb6CtETTI6T53V71DI=",
-   "module": "sha256-Q3XpQjlaqcK5c97spQlH2rtbuqOfRgFGvlPIru6Xh9g=",
-   "pom": "sha256-vwSj/1Jp52h8qnPoMxbaq5xxUDDMHDo+Ld8JJRB39ic="
+   "module": "sha256-1gnbpirNacjqRk6gVkqJoNgp1nInoS0jz9hlNyCuhXk=",
+   "pom": "sha256-LGx9jEMzmPA06NKUqcBxcr5sFcIt47csfcH+DZqJ0oA="
   },
-  "com/android/tools/build#builder/9.5.1": {
-   "jar": "sha256-lmMoDcqn9M/Gl7lNbuD/XZ9NELx23wguT3NtpLCQyF0=",
-   "module": "sha256-lWN3j5ramrHrQs4MtIWxDDgAXgePWSBhPOpAP5KfWus=",
-   "pom": "sha256-p9pRphOsOlyZC/q50oYg5MZW5dy/Xy4LpOOIDumeSVI="
+  "com/android/tools/build#builder/9.5.2": {
+   "jar": "sha256-H9zucAQv7rnYPQJ74g14gDgYJFd3d9uCjepe4kuXjkw=",
+   "module": "sha256-qv9gGAnw0S4CePtDmyCUnrGRL5rkIII2Afd85++cYUM=",
+   "pom": "sha256-A/NYG6UfdhLAqzoWcGCzP9gzCJBZPdDitSQQ+a+Zro4="
   },
   "com/android/tools/build#bundletool/1.18.3": {
    "jar": "sha256-zK0YUU/ZfbAQhWsrvtQPSB+LqTSTaMl65U1y41Z9AXE=",
    "pom": "sha256-+mdLOblsrpgBXzhQ82bP6wD+bHrqLZCyDAF7kOCZba4="
   },
-  "com/android/tools/build#gradle-api/9.5.1": {
-   "jar": "sha256-4VOSQknSM6VxrGtDLCScVjnR/MucrMWJ9Dz/611OE/g=",
-   "module": "sha256-M+i04AU39x5VroczamjecaPBcW4m8D0Rbl+XpqOQWWs=",
-   "pom": "sha256-UuUagMdZEPocNC9/b7URsX+M/86Wx2aCSFRSBiAw270="
+  "com/android/tools/build#gradle-api/9.5.2": {
+   "jar": "sha256-2TeeKgsQ8elHtfuxcmbqDVDGpoAFbkbd20T3JEZpLRE=",
+   "module": "sha256-5yd9ciGD4HGAgzC+OA8NIxYnivWjiN/cZDo8WGpaDPk=",
+   "pom": "sha256-SJtO4BUbeXycl4xp95d2GLp9p508XIjr3n4yi1JT90I="
   },
-  "com/android/tools/build#gradle-common-api/9.5.1": {
+  "com/android/tools/build#gradle-common-api/9.5.2": {
    "jar": "sha256-TQugeyV4dcpjgTFv9GOnb+6q1vs52BC6J9tt/okGZ6M=",
-   "module": "sha256-Kk6r2c6OE2ac29ahMC+hzt8rt2UDqBJhnwssWheWpl0=",
-   "pom": "sha256-GoObddx6a8NUKwPM+K1KyqzxZFl1EEiAssKJwdagIhc="
+   "module": "sha256-ewvXgmULREzKk1ZonPIY4ZJ8pMm7+DCR0cjWXx/t9Xc=",
+   "pom": "sha256-0JlATyyor/Xt0W6XPbpWRlPs3kGcjzHpnEHmgA5diCs="
   },
-  "com/android/tools/build#gradle-settings-api/9.5.1": {
+  "com/android/tools/build#gradle-settings-api/9.5.2": {
    "jar": "sha256-IoR+ifElKUwwHVHuW2Ab9UGk4MU4MM3P6oMARs3GImc=",
-   "module": "sha256-+eVgcMSJd6vtZgIMrl3lR/ZfYByRopeT3+cuudn2qOI=",
-   "pom": "sha256-5Rg7qcQ5/Jch93Ko96UtZYbhSMZmrxJNL73eXb9Fu9Y="
+   "module": "sha256-OgIemHyZfMefWOIeCzqjQ8O1koYGKURbNTLsaoKskfY=",
+   "pom": "sha256-uD84dHXuD61bwrgOq/mnRd2NObHhPYozvjV9daCxEdI="
   },
-  "com/android/tools/build#gradle/9.5.1": {
-   "jar": "sha256-n1A7T9tOIjTRg+VsJallma8dnfR/IXGqYcxZVQ3zVP8=",
-   "module": "sha256-NpZhkzy37iz8gM8krOvr0kjuDLKKJwILU1c8weiy8AI=",
-   "pom": "sha256-J/ecVIkNhwiTI5aW9hNqQCYAG1xZvWur8s1ukMD1Ow0="
+  "com/android/tools/build#gradle/9.5.2": {
+   "jar": "sha256-9KESAQsGD9OTbB7cT1nisHK+nYeBoBzT0ZyVmYnpCyk=",
+   "module": "sha256-4VQnBz5NAXsh5TZ7sF0po+UCTqkmv6jAkr2+saseVY4=",
+   "pom": "sha256-VOqN1pqGqY9r8akzcJ9BWQTN58yb9uPwM6eHJ//y2IY="
   },
-  "com/android/tools/build#manifest-merger/32.5.1": {
+  "com/android/tools/build#manifest-merger/32.5.2": {
    "jar": "sha256-12qEpW5N0eXSnjhipaYDqNWyng9/CfjiLKXueBHZUV0=",
-   "module": "sha256-l1yXFhuwvPIdOymjf1vpkRP1JLoY5Z8ndMjs68eMwPQ=",
-   "pom": "sha256-3TCq299HEhMtqaoMmYxGQZwh9sM1eGVXr2Neor7hn60="
+   "module": "sha256-pZPFdkhPvUFOKkuL8NSjKERjsIF3U2iS9kdv5Sfz6XM=",
+   "pom": "sha256-1t68xnHd9Nf8Zr8uf0P5OUm3MHy6NvOSu36He/ZYgdA="
   },
   "com/android/tools/build/jetifier#jetifier-core/1.0.0-beta10": {
    "jar": "sha256-Jqu0oTkn2QYhacUEyelP6A6a46T3tauIdasAdTapH14=",
@@ -638,26 +638,26 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/32.5.1": {
+  "com/android/tools/ddms#ddmlib/32.5.2": {
    "jar": "sha256-qBbVuxIHf8syDJSc9GlWqD5o++uRVYGGO3fw8lInHWU=",
-   "pom": "sha256-wpBXOIvNe4jwPIcB3JqtzZaMEX81XXpp20/8Yu9Yxyg="
+   "pom": "sha256-VGjVkWF8hIqg89PivoRSZ7clT0/fu1POHKZWQpCONv0="
   },
-  "com/android/tools/layoutlib#layoutlib-api/32.5.1": {
+  "com/android/tools/layoutlib#layoutlib-api/32.5.2": {
    "jar": "sha256-JNnQh3qVbr1uWGZAFHvGvVLOkE8OardAvgiZJx41RUM=",
-   "pom": "sha256-7Zk961UJthcI432sTWdsKVv+D8AG87E35LCxMoamMS4="
+   "pom": "sha256-PK7ML736yknXoUvT729XJe3KsMAW3+6PYwovg0y5irU="
   },
-  "com/android/tools/lint#lint-model/32.5.1": {
+  "com/android/tools/lint#lint-model/32.5.2": {
    "jar": "sha256-gawfA/OQ8KqDCNOJqLvkI4+b2EP/cFVW9oVk9u4lfPE=",
-   "pom": "sha256-eKHoy8pwxL55uSc+fmhg+y3n9avtM2fOYmUYKQn2tjA="
+   "pom": "sha256-JFtE8NzrXOoVijBHQ1N6/QpFiOpwJfqHXBW1LYMEdMU="
   },
-  "com/android/tools/lint#lint-typedef-remover/32.5.1": {
+  "com/android/tools/lint#lint-typedef-remover/32.5.2": {
    "jar": "sha256-4oHpCm/8gxgA5kUXvo8bIwpjZ77CJvGwzhqA1Fc96t4=",
-   "pom": "sha256-0WVEqnVvHBMU0HXmverGfWNm2LQVghMO4SPzsPzNI7c="
+   "pom": "sha256-pGqTS9clZeSrLVAkPYBYFKeJv9uRAecBVu40p/Mep+M="
   },
-  "com/android/tools/utp#gradle-work-action-api/32.5.1": {
+  "com/android/tools/utp#gradle-work-action-api/32.5.2": {
    "jar": "sha256-9JtoaFMUH1i/NGUdSS78zEq6xd4EmrrB+ZEHuHRyPCA=",
-   "module": "sha256-+s7JadZ+TaIguQu0JNhQ77tRGhh8ryME4XYsaoijCBc=",
-   "pom": "sha256-fOmIXZQEWQdGtLJRJIHcK6x3MxZtyx/A3EdfVPgyBlY="
+   "module": "sha256-N8Igk3farC+kQQzeGPUklkkJ0Qrmg2H0MubnkAlk3Ak=",
+   "pom": "sha256-ycXxQt3FmXDwHeXeEWjQVkbM/UT6hgLymrr5fME6SYE="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -735,23 +735,23 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.11.0": {
-   "pom": "sha256-8EXZL/AWG2VO5rlZFIw/xz4YiZvNg7T05+vHxlGV1Lw="
+  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.12.0": {
+   "pom": "sha256-rpu5wPyjtfcwLuVQX8OZF0Zt3ZCpvyTgqjb+8BodI8g="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.11.0": {
-   "jar": "sha256-g4Tzj28x/ZAq7K33iIdxENa0AxzVwn4GYESx5zg7Chs=",
-   "module": "sha256-oTu/fH2Bnqyd7UqCPHirXzL5qENbMPGlaDAIcZojbl0=",
-   "pom": "sha256-nSWQcXEbVB1oaqIndKwmF9Xg7UXGaMc+IAY+iPwry54="
+  "com/diffplug/spotless#spotless-lib-extra/4.12.0": {
+   "jar": "sha256-c1x7WAXMftMDCCGbl3H/ibeFNZKn1rB+7e3DLbOS4fY=",
+   "module": "sha256-8Q7+qlz1/vkU7hihtJtKHntXS82jX7bP84B7pL5qmm4=",
+   "pom": "sha256-XuSKqFnbREO/bWKjUkVmtPV2FXlKOFz75u1Qsv+R8fw="
   },
-  "com/diffplug/spotless#spotless-lib/4.11.0": {
-   "jar": "sha256-2qdiRhwk/u95D4Pp6fKiSISyq1ydJVNxnN/kjxvRXDY=",
-   "module": "sha256-YrkGppV4epuXHFxNF7bjoTt8viyVUwek5wYMyP5+mp8=",
-   "pom": "sha256-zKE+UxAqiEJY79BuB8Ucf+LLU6uqCnF6+Y+VYuUWkEA="
+  "com/diffplug/spotless#spotless-lib/4.12.0": {
+   "jar": "sha256-7xuQeE2ZtaK6T3LSbrphN1qOlNVE028UQGfZRfrQHrI=",
+   "module": "sha256-gaG8FYg8Fra4XIBvDinS+ayCDOo8EEu2iD6dKE1oywY=",
+   "pom": "sha256-vedpt19g5qp5bGxIhM+aX0f9D8OuPjkvPYCvNS223CY="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.11.0": {
-   "jar": "sha256-NxtekPO/cNmyUTwhp4lLYaW7DptmOZVyiPhn7dYOht8=",
-   "module": "sha256-RpBf+awtCM9+NM4PYcG5oFmVFH6wsNuTyB5gPAHHHz8=",
-   "pom": "sha256-8DOvCdEDMbk8WZ+h4S0vaOM1YHjeD7Wa/EBSlG9sP7w="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.12.0": {
+   "jar": "sha256-fjyJ+mCd7/1Cwtx1VQYFKx0jaJsbhEAY8ZuD3fI5XDs=",
+   "module": "sha256-Qc9oXoSULL5Z7C2P8D1syvLw/RsvOIOq5pDG6uhAs64=",
+   "pom": "sha256-WSdkeS8j/LCuSNe9zdXL8nSYwZI8xWhySEuUpqRdJoE="
   },
   "com/fleeksoft/charset#charset-jvm/0.0.8": {
    "jar": "sha256-DjFsMXYnKAwlM3LhwrxfA3CZLzz6omt2bu11ckOdnjs=",
@@ -1391,35 +1391,35 @@
    "module": "sha256-r47Cbzag83hN4HfkIUgh96EVS1RuFZEba3YZmzNqPIM=",
    "pom": "sha256-ybI+IQltbdj+K3ATr0SlejCwIm+xAtwvGWNF02vc+Ng="
   },
-  "io/github/vinceglb#filekit-core-jvm/0.17.0": {
-   "jar": "sha256-01ocRLR7ZWZxLo9uc0B3jDu29JthSWFS2bxkElOH6ZI=",
-   "module": "sha256-FsHGiEthYB/mNuzecatqfqPqvtYjzYgbF1dN5JoSfrc=",
-   "pom": "sha256-nI6nXasmQvX20ucUOoAoYYuUy91aot0Vu/4Gnzpk+9E="
+  "io/github/vinceglb#filekit-core-jvm/0.17.1": {
+   "jar": "sha256-LKOFaT27WWD7gOLF5n+D55qoyp8tSSY5dvMCbr80+RY=",
+   "module": "sha256-BeMW1R4GZmy9HPA9dugRtBbzDHjtAiHhKYBTfm7xEQg=",
+   "pom": "sha256-TDKedlakywW8egSHx/05J5q7De/U1z7CMebGJvYC6dY="
   },
-  "io/github/vinceglb#filekit-core/0.17.0": {
-   "jar": "sha256-1+gKEGaz/+j8iOl7YIo30KO68LuTEkmG5UXAsa0Fq5s=",
-   "module": "sha256-svglvFQix9Y2+UwwaWSnKaRUD8ocRaJ9WSfcPLAW4M8=",
-   "pom": "sha256-y8k5XFvO/NR/yJL0/AWcmyhqu134w8ur28IvxxeLWv4="
+  "io/github/vinceglb#filekit-core/0.17.1": {
+   "jar": "sha256-zwMHXWY40ZKVy8hydqu2q7LYTeofFFCWZ8m6Afbf6vU=",
+   "module": "sha256-nOfJwf8dVmoZIzxHeAcy2QHlBkPrXltTV/0TsO2+lQw=",
+   "pom": "sha256-0eYkyqZlCuJwkzjW7jtCTvXnqgb6r7feJjNHL0MdDUg="
   },
-  "io/github/vinceglb#filekit-dialogs-compose-jvm/0.17.0": {
+  "io/github/vinceglb#filekit-dialogs-compose-jvm/0.17.1": {
    "jar": "sha256-3LxLoltJP1UBrgj4ajnhwptRhX9Xr6Z+Z2g/r/Ksj20=",
-   "module": "sha256-5Rdhn0WfZ6+hxAwTwpkxFpERv79aqKsvFgWR/gp3TYI=",
-   "pom": "sha256-N/Sf2UvTIbE4zsoDSTnkT09NsgBlMMr4REVFPi1JzJ8="
+   "module": "sha256-98Im0rYER9SGmLrfQT2RR0PmGsh7LpKhZ7++LzBU8Js=",
+   "pom": "sha256-WQXgX387wNhI5KL8r6vHxf81BLg1N6VyWL7oPqEDLTk="
   },
-  "io/github/vinceglb#filekit-dialogs-compose/0.17.0": {
+  "io/github/vinceglb#filekit-dialogs-compose/0.17.1": {
    "jar": "sha256-9+Xk9oF5IlvpZNiUqud1jTKH1l3AB6GbFy4Ad/7QLsc=",
-   "module": "sha256-PYY4m1yeEbwmymFcE22MR1Kz4NEz0AKYyV1OepVuZHA=",
-   "pom": "sha256-WAaJ4ArGHvJRMM7psPT2Zjwk+pfg41jLAijmV4iXgzw="
+   "module": "sha256-x+E6FvSB31LA9lHWJ5qd6Y8vNunqFcOex3kiotpVrVs=",
+   "pom": "sha256-nxThPd0NpvHdkmPZGmm1eSx1NbhMguNpz2SaoS3RZGI="
   },
-  "io/github/vinceglb#filekit-dialogs-jvm/0.17.0": {
-   "jar": "sha256-HCr6gAGpzF8TbCWlOFZXPGUzTN19I1KmyNqL2RqYNVc=",
-   "module": "sha256-mqaNJgvJ80yCQmJIZpuqqy/BSC2wmaW3EwCeO6q2v0E=",
-   "pom": "sha256-ennu7D9vZO7YBCvOfq02XeFaayD5nR/vpir9LLwp1Es="
+  "io/github/vinceglb#filekit-dialogs-jvm/0.17.1": {
+   "jar": "sha256-DUmdjZxbHehJQlR2FeTt7KkpPpyIKI9ai2crWMr6Ix0=",
+   "module": "sha256-cayuFt+Z/yAN5mgaO7bBDV0AVlkWyLFkRWwfiZUlRIY=",
+   "pom": "sha256-LpYjzTz41AnFBZlHPbDNDsBFUyfbRgcGUmDpxVzA1rA="
   },
-  "io/github/vinceglb#filekit-dialogs/0.17.0": {
-   "jar": "sha256-s8pZeq+rgxhKjd5XNuWMcJ1n9KBuLE5mrY2qLOcNjas=",
-   "module": "sha256-SZiRJpmcwwksw8uhm8RbrLlHP0N1OZnt/eVpY19rLHQ=",
-   "pom": "sha256-EN1+KRgIZu9vs19meE4I6HT4IfW5oD8VV7aXNyVmvPk="
+  "io/github/vinceglb#filekit-dialogs/0.17.1": {
+   "jar": "sha256-2J1wFgiqR15JeAtsIxNyjUSDJckkBIL+eVtR9B9z3d4=",
+   "module": "sha256-g7qXG/W7v4CQ7L8RO5VD+VprylnwCJfEyzmspV/veZM=",
+   "pom": "sha256-fQnqEjCP0anadnCsvRCQyZ2Tds+KZt0vEcCIGINgNS8="
   },
   "io/insert-koin#koin-annotations-jvm/4.2.2": {
    "jar": "sha256-P20bANPgfW3F1m989CzdtSVhB4tKMFENUhtONhcwdXM=",
@@ -2264,12 +2264,12 @@
   "org/eclipse/ee4j#project/1.0.5": {
    "pom": "sha256-kWtHlNjYIgpZo/32pk2+eUrrIzleiIuBrjaptaLFkaY="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.8.0.202609011348-r": {
-   "pom": "sha256-ysVspgJQZtG1GH+DT3Xn5zqV0wy00FQyzwnlErd2feA="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.8.1.202611041320-r": {
+   "pom": "sha256-c/ZmqbWNzl24SFqzhiX1+FYxOTJb/2WHdyydK0tPMfE="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/7.8.0.202609011348-r": {
-   "jar": "sha256-zGOXb5LoBY0FpUPzIKYjeszy8Xt0WrIJRvJGrAtU39Y=",
-   "pom": "sha256-COjUghQksHuzaUZnAAs7LO7owNilQsvOyFMlz/QYkbs="
+  "org/eclipse/jgit#org.eclipse.jgit/7.8.1.202611041320-r": {
+   "jar": "sha256-rMoJp350RA/SSvcsivTEluQmUNgJKkaRopNdnOIdBdc=",
+   "pom": "sha256-Gr6+qCCyGepfzwCTt27IDtwtw7+mbY8M2z2ixoUHsAs="
   },
   "org/eclipse/platform#org.eclipse.osgi/3.24.300": {
    "jar": "sha256-SncKpKeN9lOvhxBzyLTd1WiEiV9fxx0QxAtCiax8i58=",
@@ -2554,18 +2554,18 @@
    "module": "sha256-EDr/lxeZ5f39CnwbfP+nh14AeCiVbZI4jY2klAunJpg=",
    "pom": "sha256-arVn4TxkQp/Nf640T5m8TIEAVEAwkHWe1afQLloJu9c="
   },
-  "org/jetbrains/compose#compose-gradle-plugin/1.13.0-beta02": {
-   "jar": "sha256-W16DgMp9PPdPChnakCxDH3CZrncu1d1d+kR9wch4Dv8=",
-   "module": "sha256-PBHq3q3C64SpyraSdqAOzZZ4r9vR0YQxKLdnA09m/UA=",
-   "pom": "sha256-fOuuJk45tqsiAlLgF47CklhQCPvGAWgCr7Ahq6hFXss="
+  "org/jetbrains/compose#compose-gradle-plugin/1.13.0-rc01": {
+   "jar": "sha256-X/IO8hXPW5sPzgM3ZRNW6ttS1ADJV6sezx4H0gFs9eg=",
+   "module": "sha256-q7D+DxD3dip1vA0bsJz5bsPMnAOe08tT755gXMxTvSE=",
+   "pom": "sha256-2gRC8thZWcEDS4jUnA4puOd145PrO9wwnfm4wJ8N51w="
   },
   "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.10.0": {
    "jar": "sha256-xJox16AUlF1BzaY8zpfbvbn+FOPScaTKfalmhKliDTY=",
    "module": "sha256-eoAK9PgqA9hgqpGo/7A7tqcK+1drO5hViYDYrS2PhZ0=",
    "pom": "sha256-L5XgUVmwXnU3x6doAaena/TqatKAlSc1KXtSWvAGtfc="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.13.0-beta02": {
-   "pom": "sha256-S2KTwAL+a6RyQpGUVlwS8Maekzi+FoNYbxDd461w8mo="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.13.0-rc01": {
+   "pom": "sha256-Orb1iQWc+sXJCxHCEjjRX/ZdEug6q0DqoUDpUGmkYEw="
   },
   "org/jetbrains/compose/animation#animation-core-desktop/1.10.2": {
    "jar": "sha256-QcAiDdvFXLiX/rDVgWt0j5wRFiFx8SdDwEtQ0NhNtig=",
@@ -2577,10 +2577,10 @@
    "module": "sha256-RcYWgKu7S0Pjeu6AGADn+McNYQVsbhHNOAZhSiMEHmQ=",
    "pom": "sha256-z3Gjr4mGYDoAyTVLm3Ql8zAfGfm4Q2C4xPsQCQ4NXW8="
   },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/animation#animation-core-desktop/1.13.0-rc01": {
    "jar": "sha256-WBNzTVlr/0NM4tQ1Cv7TCHDXCKQj6YceC/Y+SEkeQ0Q=",
-   "module": "sha256-ex6a0WDG/IrvB245NEzEfmnynE4i2hqUQoF4V56CAzY=",
-   "pom": "sha256-lT8AjtXR3rsnDCaiBSXVdyImuR1M/OET+jp0XqRnjX0="
+   "module": "sha256-ATSUJIYzc0Dym3foAWyB7UYpidTm9+SsvwygLD9a1NE=",
+   "pom": "sha256-e5J4dOVea2kNawlV84j4dHJA3BiruEHVGPx0xR244VM="
   },
   "org/jetbrains/compose/animation#animation-core-desktop/1.8.2": {
    "module": "sha256-qxOVOtDhVv+Au9EXooS4EVYN46LMXQKvjWGDKM5xbIg=",
@@ -2598,10 +2598,10 @@
    "module": "sha256-PNhXR4ESEdkz69mwnAZ47QoTdEJUTUWXfH+0y7xpYeg=",
    "pom": "sha256-WZd8s6w6nSmzcDTmf7HB0OpggME41inpqaQ3XzlBvio="
   },
-  "org/jetbrains/compose/animation#animation-core/1.13.0-beta02": {
+  "org/jetbrains/compose/animation#animation-core/1.13.0-rc01": {
    "jar": "sha256-8VfDdquxgMbIZLaFf1cA1Dig+ZZTV1tiSqE/beZlJbU=",
-   "module": "sha256-YkeG23XD0ZdgDJBG8cl9rl4XjtvDDrMWnDM91AVTkB0=",
-   "pom": "sha256-THDWmyDSiLW2YVPCQ+aky8fyJ7yg+V+M6vWI/nDam9s="
+   "module": "sha256-Yll8Ow05qNekIIuHe1SeidHLFReFgyv8FlbbeNy0g2U=",
+   "pom": "sha256-Po6cmnfCIGzddLFeKr/VNOxOim8Z6Ex6JzuWfq+/5DI="
   },
   "org/jetbrains/compose/animation#animation-core/1.8.2": {
    "module": "sha256-tRGby7/TKMDcD8yKRynXk6g3vz4naSP1bRCtvifGSMk=",
@@ -2621,10 +2621,10 @@
    "module": "sha256-Xspxyb3gALsU4gUE5VfMPUzoVZdEpiowMTTdCyImKsU=",
    "pom": "sha256-1cmnfoKnK6vZ+nAcHGdj76d5LFvxdIo2QCT9r8ooOXo="
   },
-  "org/jetbrains/compose/animation#animation-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/animation#animation-desktop/1.13.0-rc01": {
    "jar": "sha256-Uo9iZwrCRM1zZ3vHvEmbGFpsT+ZzWMS0DlzgaZqUwqA=",
-   "module": "sha256-k3eTswMI2hoH/gzBFi0hNtSlnVcduz/bfNyxzxftZQc=",
-   "pom": "sha256-S0kAYe2Y9UgZRFH5J4uD1i7GdLJ5sp7N/019bP89qbI="
+   "module": "sha256-zGtgg+FDK2SOPQugGN/ARraaWzKkPnLEKwGHTI0Sjgw=",
+   "pom": "sha256-qK7oLUwcaAk9CAHsNVPZOpJmtxaoc8/fAaG4aOg+YUA="
   },
   "org/jetbrains/compose/animation#animation-desktop/1.8.2": {
    "module": "sha256-vPH6Ul9Vl5pujum2UCMjOhSnfrY/4byJQwiTZTJm2I0=",
@@ -2642,10 +2642,10 @@
    "module": "sha256-hddIC1HSPOPPHTVqZMIzXWdXZxVOXvlsfzLq+o8OsIs=",
    "pom": "sha256-d50b/Qi0HKFp+g7M4fRQthYgM7eAZ0vlgRfhgBxRqz0="
   },
-  "org/jetbrains/compose/animation#animation/1.13.0-beta02": {
+  "org/jetbrains/compose/animation#animation/1.13.0-rc01": {
    "jar": "sha256-+mYKVtUE6MmapREj7rzJsajSMKNv+6jEn0YwKGMKf7M=",
-   "module": "sha256-5ib7vkgr8RuHURzPVxSlP6Lw8W1PJ9FwsUPeTFwwV6k=",
-   "pom": "sha256-2gCteuKp7drtIWZ41zqzkY/Pp3JbjcWTct7fZA+vpAk="
+   "module": "sha256-0oR8PHOtPT7tAw0cSfTdtVcntGKEl/CaAAhsCM2pU9A=",
+   "pom": "sha256-sFo+Ch6xnM7Z8Q6hIvJ+Kfk2P/YoJF7bni7L5pWUUrY="
   },
   "org/jetbrains/compose/animation#animation/1.8.2": {
    "module": "sha256-7RvWvOaffnnQdwZqUo1qKbH89/lh8CxTR5HrMl+BRmE=",
@@ -2674,44 +2674,44 @@
    "module": "sha256-wg/4XvLT1WWTJUY5RD+AXD3gGygz4nsWcZ35SwQzUXU=",
    "pom": "sha256-B2F/aMr/i7Q5yzuD48EjjBSquPUmHsTDv7bPCE4Khzg="
   },
-  "org/jetbrains/compose/components#components-resources-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/components#components-resources-desktop/1.13.0-rc01": {
    "jar": "sha256-UCUEE7kd0Tk9lWLkV4xmwIv3gC1Uu4Fb3FvwJ0qbY54=",
-   "module": "sha256-Yb4GN7a8GZTtsFNN963nReu10LW6RHFY84gVZwL1d58=",
-   "pom": "sha256-NdVoB1qRxB7l6k6DXkOalSmMgQ5GmkuOxBc0Xls+TaQ="
+   "module": "sha256-oJrN9iDPVtdmCyZQE7E4iAM/1cVn7L9bJ8u6/CBhjDM=",
+   "pom": "sha256-oBTQUGA6uxg/C4u+zIyxLheIL83NM48mjxBziJghbl8="
   },
   "org/jetbrains/compose/components#components-resources/1.11.1": {
    "module": "sha256-FY0UPT9BXVsn8nHRP4waqwbfl3ZeCTfyMO8H3Z1L8zo=",
    "pom": "sha256-cSuuPBIodvYHy1kelwhZtLfoCscNiahBgimEPY7fv/c="
   },
-  "org/jetbrains/compose/components#components-resources/1.13.0-beta02": {
+  "org/jetbrains/compose/components#components-resources/1.13.0-rc01": {
    "jar": "sha256-Y8d3aZ3ChlYlgCSuPSbgLfWr2R+MATyMZldke5EZRSU=",
-   "module": "sha256-py7agyKTCKtRPOK68b9dLMtKM1jU4LtNqwTaqjcdMQU=",
-   "pom": "sha256-qEwsaEBfFwTwCHPg4XoQdvMk/Qvmn6v0kP8Jim6RSms="
+   "module": "sha256-0CclJqDT+NjkTZjOX3C/LOynA1/iyQvQB/3Kgfjjh+s=",
+   "pom": "sha256-WJTlfpAC8LRU3tWCUXnFOhsZ0WGdu8ps6iHliv2KqAc="
   },
   "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.11.1": {
    "pom": "sha256-H9Q2XorYZZKgFLJ/TF0JdLiY5dVwjf2tFwon3D74u2A="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.13.0-beta02": {
-   "pom": "sha256-tfHZOA8q75eRd82ZCPI1+Wwbx9E+LeJC91pnLq67gwY="
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.13.0-rc01": {
+   "pom": "sha256-KWfsi2+Y+66dUBiXPlS8QDeE6EmWwcJA2pYn3zgAtcc="
   },
   "org/jetbrains/compose/desktop#desktop-jvm/1.11.1": {
    "jar": "sha256-nz0iHhrM1sfGSsKg18gFNTe8f0lZLETXK3ZkNN/OdEA=",
    "module": "sha256-L1zMciy73iVgOeMSEsAm9zGL5IU9/MnF3U4fwtxgOMU=",
    "pom": "sha256-lfOCogMYZh6K4DpAdHjqUKaRYI0nQtOnEPxqeR7O1yk="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.13.0-beta02": {
+  "org/jetbrains/compose/desktop#desktop-jvm/1.13.0-rc01": {
    "jar": "sha256-zPdNYNbUirfYnsoozyh67MQF6dU2vsh3x25BY3maT1A=",
-   "module": "sha256-Ogv36kcckmoQIuOb7ZMR8YyJtXOeAIGDJ+5b8MiX7u8=",
-   "pom": "sha256-PkvAk0lbFQtFQnYsS4KRLQE9UyhdulHWJUt7XhaNNDw="
+   "module": "sha256-7liKB+NTwj99auM44NEt25ZftXftIQmOinCFqTHm0lM=",
+   "pom": "sha256-r22yv1Op/ODFhD4RBKBHQnZ46Uo6lsSTq5AERhyzfnM="
   },
   "org/jetbrains/compose/desktop#desktop/1.11.1": {
    "module": "sha256-91Hc17faBt+lcbSQJQ5+johwxpmegVieo4OjjrWb300=",
    "pom": "sha256-DTBaW5mD5ygF1YrGVHuDn4SkwIbC5cN2JvBQgz0rwD8="
   },
-  "org/jetbrains/compose/desktop#desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/desktop#desktop/1.13.0-rc01": {
    "jar": "sha256-FYbciOwaF305iDF3Ini+Y1s/1QUGxOZ4HjJluFmyi8U=",
-   "module": "sha256-R1DkAVQ/1DHGG7pRWWA/OFKvc8BGcCAcPeVUlBOoYWg=",
-   "pom": "sha256-9ot1p2q+gHNxWKM5GZSSscMVrLcvEoWpSwnEHa4vuyA="
+   "module": "sha256-ssdteb9YQCsmrCjyKkcqoXXJhHJSs1dK4zter1RIHDU=",
+   "pom": "sha256-w676z9NStgH9nbopvBPHU01CjS0DEQMQoFr0AhTHOHw="
   },
   "org/jetbrains/compose/foundation#foundation-desktop/1.10.2": {
    "jar": "sha256-Opt7+ucvGpKoEj0ykLt9f2HZLlzeh3r1Nzw+XCys6ys=",
@@ -2723,10 +2723,10 @@
    "module": "sha256-MYn6H3Eb30h5ewnt7DbxxEYDG21s/HiULXJY3wFH7bI=",
    "pom": "sha256-OkA9BQm/hR0p7LqSdJW1wmn+sQCYXBcfdjWF7uIAtWk="
   },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.13.0-beta02": {
-   "jar": "sha256-5ESIo9qJyo17tBg+2Zwm2eh2oLrxbqIErc9ItMvDBzU=",
-   "module": "sha256-mXj127AXWm9awzKfFFGbl7wI8MFyUdwl4C2iXoGOZmM=",
-   "pom": "sha256-PYclIYr0NbO32TMfnu7gaRqiYCFFoZMoRHpkWcMaITo="
+  "org/jetbrains/compose/foundation#foundation-desktop/1.13.0-rc01": {
+   "jar": "sha256-eULRLnFd36xgHfLplK3e+ViRVmXNL+s2zMAHQpfgHDg=",
+   "module": "sha256-Uf6MQrr2v7nQgb0+Ta7M/YGTiji9NyjBn/6avV61yUo=",
+   "pom": "sha256-IBJKsn9sOikV9Jc9fqWS3zPwDSgtw3WqEc6nmZtUlTY="
   },
   "org/jetbrains/compose/foundation#foundation-layout-desktop/1.10.2": {
    "jar": "sha256-jY4ABiqDoUdAn0L5F5g5TDwiHSKHeVPv99CoF2e10Pw=",
@@ -2738,10 +2738,10 @@
    "module": "sha256-0o6VTq2HvE4cIg0Tm8FJVUHBjdEWbK9U7cj+Au/OeVk=",
    "pom": "sha256-eQO2y+HHwzMm1B+6pWm5G60IKPCTeQNArkzQERkqhe0="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.13.0-rc01": {
    "jar": "sha256-Q9pJuVILG6S29LYI4v9o4t3f7uhyH6HEly9EihKo/Es=",
-   "module": "sha256-Go+UizbvkoWNvNsB5XJntKq+o7+mWXunfX1dXJUud2g=",
-   "pom": "sha256-YP6S3eyxEnR1tGRkqwFfGKn8RiAteGHcCsml+vElmCY="
+   "module": "sha256-0AVCYIlnGx/HXZ3k/oesi7Vz0li3YoxYgJ7aMXDtNx8=",
+   "pom": "sha256-qpm5ZQxUKHxeU/5NyC8WMkHxbTIz35fug/2lNYhgWVQ="
   },
   "org/jetbrains/compose/foundation#foundation-layout-desktop/1.9.1": {
    "module": "sha256-FU1HM5lj37fwIQFaFKC/ko49n4QLNINuByTwtWgUmGE=",
@@ -2755,10 +2755,10 @@
    "module": "sha256-QuPM5CdYs9tRHynzfhhoD0wsPKbY/Zr/Pbar2Z7BJQk=",
    "pom": "sha256-1EJsKsBwAIzN/MPV/NGtBbC9xMu9+ysFRVWDnQHV9Kc="
   },
-  "org/jetbrains/compose/foundation#foundation-layout/1.13.0-beta02": {
+  "org/jetbrains/compose/foundation#foundation-layout/1.13.0-rc01": {
    "jar": "sha256-nQwcDtSqpIo/H53B0UzJ2QaAYGrXyEMLtQ0IJZTV7fY=",
-   "module": "sha256-HtF1juWWCu84Set7IVguDKTtALskUODavVDY0ufRUsQ=",
-   "pom": "sha256-IUas9IL9fO8nxmRXcVB/iuq0pNnxC/97mtb6N4iao6U="
+   "module": "sha256-0OHr9bpoRVdeIwJ3PzLz0NAfCWW+TPEpiVwk6Bk/Zuc=",
+   "pom": "sha256-qlloT46pnvC3LlgYjYqT+qUNS+zjSnPmVwe7vWkP5XU="
   },
   "org/jetbrains/compose/foundation#foundation-layout/1.9.1": {
    "module": "sha256-5I4B2ii6BVQk8sorcbbU5Ez9k8Dx70iTqlvZH6A1lHE=",
@@ -2772,85 +2772,85 @@
    "module": "sha256-6/fS6fGq7hC1sUyJpTPIB/Di9YJl5mZlD3cq4eEM7JM=",
    "pom": "sha256-M7AOmYx1WEw3v5OSfg45iXySV2LBNVoDl3T6+4Ly7dA="
   },
-  "org/jetbrains/compose/foundation#foundation/1.13.0-beta02": {
-   "jar": "sha256-VE6QXygoQhu7ZtEbZNROpQcpbMF2+DTz7KhDPST91tE=",
-   "module": "sha256-lUVh94CAMquq4FBnPhBEeumHNlATOXy9UbppGc4Lsb0=",
-   "pom": "sha256-ZlzrAL3byZeMvfKp4V2TZxjnZy4aGaciPyp/qNlCW24="
+  "org/jetbrains/compose/foundation#foundation/1.13.0-rc01": {
+   "jar": "sha256-qPutbNMvngwyrE++Yv/mRT8KbokbobUeDlzjKdmb3SA=",
+   "module": "sha256-gv4Hx+dQKsKOLYKAwDEwtUtR+7Ff0qNcYHd40glnKSw=",
+   "pom": "sha256-xNgM8B108V92DYVEadtjn0yp6QNEPak5haPP3E4pDIg="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-agent/1.3.0-beta02": {
-   "jar": "sha256-FUIbXlqMXMeOjSRI+lEIjlAS6iDpY0EAStanSU2XQsc=",
-   "module": "sha256-jYuKjR42pTRIt8eb7WEQ5qAuVJfBAl2lJrNX8Siv61k=",
-   "pom": "sha256-Ik+qwd4otVOls08G5Iq8j3dEjWYMGMjBm2dy9iXqr38="
+  "org/jetbrains/compose/hot-reload#hot-reload-agent/1.3.0-rc01": {
+   "jar": "sha256-4cqAMppdGzrloWYqoRsx6UrjSIjxLQu92e6gZU7U+Y0=",
+   "module": "sha256-Lll/DXhI9gShTFRKK2iIZ9UNweHfHUbbm72bO5ZSALY=",
+   "pom": "sha256-DP2qAMMlVS3y/Ox0vOb16p82t3YFLuMY4CXGpM5aEDc="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-analysis/1.3.0-beta02": {
-   "jar": "sha256-admnHiYwvIZ9bFomcgLw5kDmL2aSNMOifHaezg4Qovo=",
-   "module": "sha256-rgEsG0d3tRfXg2fwbLfI6y7gmaFItK70eKT0x7MOJ/8=",
-   "pom": "sha256-r/5SHWBu3qKb451QzGRaKtdsf6fEB7ktgSzGhsuFFGE="
+  "org/jetbrains/compose/hot-reload#hot-reload-analysis/1.3.0-rc01": {
+   "jar": "sha256-3MRbWAF4FXvMgi5YsiSps40q0+GqgoBw1AQfjNPM49Q=",
+   "module": "sha256-OVOhIQMl+xyV9kbNxDb9hDJbOh2wRri/wg/Eg5j8DKI=",
+   "pom": "sha256-Pl3fC93tLjuQES/RL1gi9N+IRK9z+YyB79hoI0wDSNs="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.3.0-beta02": {
+  "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.3.0-rc01": {
    "jar": "sha256-9QbjmAxn+HbJUUvgIJW8rTvv969P3tu/WXlD2G3wcPM=",
-   "module": "sha256-lEW9NIFks8ZbJNOQ2TinUdmI+bjEzISt3zzsg7O+vgI=",
-   "pom": "sha256-iYxCXlOByrG41AyMNjFX4W5kDonnbG1pfexh+Z9S1Yk="
+   "module": "sha256-DSSfIIsAINYcQyMYd3yegsaXlvLUvWAh6WiS9RaDsjY=",
+   "pom": "sha256-6ARSAu/Q/8EQreb5pgs+jpmS4dqRK/IVacL5auFU3AQ="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-annotations/1.3.0-beta02": {
+  "org/jetbrains/compose/hot-reload#hot-reload-annotations/1.3.0-rc01": {
    "jar": "sha256-pegeEYe6ut0xH5a8FJtMNqK013MTrA5+kTybmRR3wOk=",
-   "module": "sha256-Ag55/EKte6o+1iMXyvabc1ckbINXT9y02/PUpiAnje4=",
-   "pom": "sha256-I3MOn1XHpw3T9gkytzEmTr5O+jGrWfxO4qVzYDBjsaw="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-core/1.3.0-beta02": {
-   "jar": "sha256-IGPbpAWCobZsj2tbOmS3QPllzYjx/RgNzYB/Nc1aJ8E=",
-   "module": "sha256-agxsrhqvGIwzfK4z/8I18lEW7nmkPBpGy0onAqAAGMc=",
-   "pom": "sha256-4cAesoHVUbiXAslehn3wAWEn91Vum8XsAzBeHLwyrfU="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-devtools-api/1.3.0-beta02": {
-   "jar": "sha256-8VTtSAeU9Ytd0JggCeza0TwPRVzpjQUQyik7FYWcMc0=",
-   "module": "sha256-33RvDp/JrIq1ha45/BXJDjQdBSpOondgFihO580TJko=",
-   "pom": "sha256-DonIp6WXnk2rPFt/TjVwetf+hM+C7qJTeRK7t5guhdQ="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-devtools/1.3.0-beta02": {
-   "jar": "sha256-7UrhSzO4P2/Iks4MMIseCsoHQTtHwuwr6YNTjkJY8X0=",
-   "module": "sha256-JzJ2Dgjd0ZGY5fThusEA900jZBFYVpO5MEY/NbUMxlI=",
-   "pom": "sha256-qy7CEwNCQRpe7NceKmqH1PyNcbDIq+HyoSrNjwJ3X5Y="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-gradle-plugin/1.3.0-beta02": {
-   "jar": "sha256-wfYAM1PSw+nDCy+mvfOWdlfGeM4A7osaKL0Eoox/Rio=",
-   "module": "sha256-e4enmPrnoqc9oZu2TXOkGdfs4t3cfacBo/UReOATLq4=",
-   "pom": "sha256-bZR2IlmiNo5Hzi6fP/xXTHO6yXDwdnQMH7aOXOAtVcc="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-mcp/1.3.0-beta02": {
-   "jar": "sha256-M7/WCyRkbMVV3YrRJi48Vg505jbchZtWFQKDDsLde9w=",
-   "module": "sha256-CZPyEr2zD+YY5WjU4r38+uPL3Lxvt4jXkVKIFlBBuvc=",
-   "pom": "sha256-pg85CKLYXIGvZONC7MKHrY615yAbtLEC2wgnEyyIy6k="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-orchestration/1.3.0-beta02": {
-   "jar": "sha256-seGKW4pYbCcEFFZfJnXd5G9AnZUkB4PI/SUZ8KlZ/P4=",
-   "module": "sha256-9c1r0Cr/MdcYs6S+6w9VmsMBsBx4QOltgny42U2Gks4=",
-   "pom": "sha256-vxs3eKx7gtUt2TA5zOaXZkW+K4/sDidlyfWQ9HTSNAs="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api-jvm/1.3.0-beta02": {
+   "module": "sha256-micsUCwzQBePN7MuhUXNisu5ExvUACr/4Qs5yQKPwZc=",
+   "pom": "sha256-GT4dfaN2xPp7BvffnmEuy64G74UCcoOw8NT8ppAIKc4="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-core/1.3.0-rc01": {
+   "jar": "sha256-UnVbTawuRXEjdvsqEFqPuehAmolauxGygLdQBKtWGcU=",
+   "module": "sha256-F9xhgoVxXMg4azHdenMDh+dvfh+U1LS/DaYa6ohAHCU=",
+   "pom": "sha256-X1NCwZ0jToLsRqnBQnzolq2kQ3ZSUofgGAiQC+PgQ24="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-devtools-api/1.3.0-rc01": {
+   "jar": "sha256-mxV2mDfuH5hSjWwqCbrdHZNtawBef7tkTH5gk9JgAgg=",
+   "module": "sha256-wvoemPDFneBBxPviDU6MYDc4VdItCalPNLbHFYajPvk=",
+   "pom": "sha256-vcGQUzFLzVa0aElXBUG0IylIhmuQsjen5DsqXLElMKQ="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-devtools/1.3.0-rc01": {
+   "jar": "sha256-uOuITUZl6SPep5PRVfLBtd9KHMl6ia+puKlWwXO66N0=",
+   "module": "sha256-5I4QzJNRTMDDNbxvylViIulSKJo6uQhQgqCDaVHhSmE=",
+   "pom": "sha256-epEVXTEn0hDQeI9ZjIp4JVIsSCr//m1FTaBELynwvbA="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-gradle-plugin/1.3.0-rc01": {
+   "jar": "sha256-GgNX4ju1aNgux5vY4RgGYev8qvkeLHvzL3gQ+zzMfsE=",
+   "module": "sha256-5Hc5OBWQZ6GQv8AOeoq5DrTSpNJU6XZ7jiAxldbPoLk=",
+   "pom": "sha256-fCmem/2ilpvtj8cwliLScTTEC9ZrWmMb4WcTrEnv6RE="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-mcp/1.3.0-rc01": {
+   "jar": "sha256-zfL2GKsg0tN1uA8aetOy20dg+wljLJooVxlp/TGpn9U=",
+   "module": "sha256-UHCFTGdITwoXZxFTHJrBFM16LRMFegbb30QFGFUNuk4=",
+   "pom": "sha256-IGVHfoRlBBjAll+bzLGUxqoIjN61fR2a6oQdlQFZTIc="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-orchestration/1.3.0-rc01": {
+   "jar": "sha256-BUPOEoQvo6Hy0RdsSnAkaXNxIxBxFz7yDSOS9pvTR3o=",
+   "module": "sha256-UJplJ3lG+Ew2/6Z6GTyTo9QC+LFZ0ub/OBSZE0KMC5k=",
+   "pom": "sha256-UIlAjp8364Ji3LqH73RpiaRTwwI0woJ2DjZQyfBQcPM="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api-jvm/1.3.0-rc01": {
    "jar": "sha256-VZULFPN7q8+qofWwGuOnuSICaK5Qdz3C6yYGp5NFx8g=",
-   "module": "sha256-8Q5gVv6pntXFbWuJPgTva28u4DpvzMACB8WsSWabRxA=",
-   "pom": "sha256-FDkKRJzIrtpT00d9uhSc510R3p3AwB5I1o1ZYqlVE5w="
+   "module": "sha256-iIQhdZwQvib+lRZUUoFvu8hSvLKTNVZuG99bE3lTSq0=",
+   "pom": "sha256-Wx7sal/WbY7L73P4JYxRB33G5BbDt02G6EV0DqYL+k0="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api/1.3.0-beta02": {
+  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api/1.3.0-rc01": {
    "jar": "sha256-EbyT08rBkVwpgax6pBAFkrW9DqAD26CxRHh7ykirStY=",
-   "module": "sha256-JytVGJCGebi5wBiHHal4fWTi7m7RAwzrjyklfwbCeLE=",
-   "pom": "sha256-vLdZAhPfn3+1WLwj1fnYQJw0CMI2ry/NomPu2JUdB4I="
+   "module": "sha256-n+96I4eOLatO13lIrDUBYNfPtrRiLO1I282Jrmi3BII=",
+   "pom": "sha256-0vz3WIxRWN0ftpNLt1KclNSlepUYhFfEwBh4EKYy3HU="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-runtime-jvm/1.3.0-beta02": {
-   "jar": "sha256-1s5ciR/G+UhuaTvxXmUALwZihL7dtf21zwxiftKpZVs=",
-   "module": "sha256-c1EeH/FSmyT6l3STZq2qPzacitRpgrc5Vrh/chxjt7k=",
-   "pom": "sha256-4V7QRglgLF5JRfInuj82bkTsTUztHKXT9wrlMMbtE14="
+  "org/jetbrains/compose/hot-reload#hot-reload-runtime-jvm/1.3.0-rc01": {
+   "jar": "sha256-8QvJYnpZLFAXSUvEY7D1S8X39FFkgX5MtYY69G9xp7w=",
+   "module": "sha256-zo+c9S96lVierG1wHGCVL8+89ZFrzrRMyVV/RFVJ5Vc=",
+   "pom": "sha256-80z1SFKXS2RuIPCIagACJcFkW1Q43EdL20Yf5jz1b1w="
   },
   "org/jetbrains/compose/material#material-desktop/1.11.1": {
    "jar": "sha256-/NiBITYov1Cx4niSXbiS9VLCO9Y7x+25m5aHkMngl/g=",
    "module": "sha256-eP9qdfrxc7Vef3T7jy78/lUf/yqcARZd4d7jXtkuPNw=",
    "pom": "sha256-FHmRJK0j4aKzEb8bcDUhns561uU2w89JMnwMmc11fYk="
   },
-  "org/jetbrains/compose/material#material-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/material#material-desktop/1.13.0-rc01": {
    "jar": "sha256-K3oRhdxDwJwlQ4xjYgGr/Ug93Urhz/bsgcUcFI9R98A=",
-   "module": "sha256-awfr6dYSNgcBb2px8QvfiSQ8fRDEAzMBXY/+cNZ/wKY=",
-   "pom": "sha256-eokDRT0no1CTbEfV+GpBtTsQ44VQwF3s1lIlzxNFjA4="
+   "module": "sha256-lUPinTeepv7/AgguAbckB6fWQa9DrqRXmf6n6BCFsKs=",
+   "pom": "sha256-q/0rcju4Lz0vc9iNUyXE0BMiH5L+vDhthSo367dj234="
   },
   "org/jetbrains/compose/material#material-icons-core-desktop/1.5.12": {
    "jar": "sha256-7jqTNDei3XlJ4NnFcTh8wpdtYaen9ZhJDblUVu2P8B8=",
@@ -2876,10 +2876,10 @@
    "module": "sha256-VIlnE1bPlsJY+xLEmuYL33TtHYW3CxLpv+1ASkVLKhA=",
    "pom": "sha256-9B1CZZeqEaa2HiYVkhzylupzSobj1mQnKTuAGzWMOZs="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/material#material-ripple-desktop/1.13.0-rc01": {
    "jar": "sha256-OR3c0OjEkcvtprzgBCOpZYOBjN498PmIQFwDfFW4SnQ=",
-   "module": "sha256-mU/KtJW7N536NPWXTs4C6JBy3rWVnaMB4fqfgxYta3E=",
-   "pom": "sha256-CTrGSvydUow5oIKFPNhM+4O1DEZ6lX6qeUOEPRcOoo0="
+   "module": "sha256-dzcbbpTIQC3lzZMkdTiWi63/bqTYZ9wq1ZkablUWW9Y=",
+   "pom": "sha256-KjWKIWusZtUN9y/SJX1xhPfzgAdinCirv0fxh9ow0aQ="
   },
   "org/jetbrains/compose/material#material-ripple-desktop/1.5.12": {
    "jar": "sha256-alADYML/sY6CmLKPuRJwoFyyQ8X1CUf1dOZc+Nk9Jok=",
@@ -2894,10 +2894,10 @@
    "module": "sha256-4cXp8ji+k3PPrs17nYPvvpU/zFzheZYrr6PyIAWJIlg=",
    "pom": "sha256-8S2WkwTwAJJVQoC6ah+0rpuZ9LAa5FjpI12aIEXXrJc="
   },
-  "org/jetbrains/compose/material#material-ripple/1.13.0-beta02": {
+  "org/jetbrains/compose/material#material-ripple/1.13.0-rc01": {
    "jar": "sha256-biWeD1DgiJpYnxIHrl/a8cY2x5Faj5dMRIOQLLz/mPU=",
-   "module": "sha256-8Hfu/lcOBaRb3nfWSfOSq6d9bG6Dkhfkd9/i/lThOX4=",
-   "pom": "sha256-U/xblIj4bVg1FFnbxYWUDuui1YnZ3SNKvbaNaxmIuKI="
+   "module": "sha256-YQkBr4H9x7GiKpEQNTQfASWGWO121Eiu+xPSrzaqxq8=",
+   "pom": "sha256-sNmTDy/yU3W//I3+rJ4FHhKJJrN3e5B+bdQUGSfzIvA="
   },
   "org/jetbrains/compose/material#material-ripple/1.5.12": {
    "jar": "sha256-Y5HHORvwp+3X+QTKYiejB1F8csO7/KkuAANJ3RQhgQ8=",
@@ -2912,15 +2912,15 @@
    "module": "sha256-zRVOaYXpFUjuCLjIQBdJk3lFDotRHstXL1n4rMJASeQ=",
    "pom": "sha256-L9p0J+ElR+kEUII0E6WGjo3SMSvmROY6pjPtojWn8WI="
   },
-  "org/jetbrains/compose/material#material/1.13.0-beta02": {
+  "org/jetbrains/compose/material#material/1.13.0-rc01": {
    "jar": "sha256-y7nqDmry/e5bomNRVyz1DsZSfm+ceP1JOgq2s2R1Zmw=",
-   "module": "sha256-Mc/7C/wWeMNYXgbz65obKejd3tPC+2nuSDN93FIy2IA=",
-   "pom": "sha256-mGOdK7RpnlP8zg7Eg90yBNWgLZXdPSAJSp/0tL8INIc="
+   "module": "sha256-UufLNoPWSMXtXInkjG0KizLucoQ9dVaeVugnb0EDX8M=",
+   "pom": "sha256-kcv0Q8RAkkk846K2APcZp3F9CVtdHWTu1rp0Ea2ZcbQ="
   },
-  "org/jetbrains/compose/material3#material3-desktop/1.13.0-beta02": {
-   "jar": "sha256-H1c8bfRGEJgkVKeN/uBzrfcA0jHPSNZNUmX7wOuJbaM=",
-   "module": "sha256-RekNdKRm6FMgahOtBr7G4sGX5/6rPd6FdORP74YAzhw=",
-   "pom": "sha256-0TQ1CqeRfzcLyGRDTsQtVfItaNNFyLe6+HdoiwKvrYw="
+  "org/jetbrains/compose/material3#material3-desktop/1.13.0-rc01": {
+   "jar": "sha256-otrRULyjWrJts2UK+yVyiK8zt0ElnJ3VHqyjZHAAQYQ=",
+   "module": "sha256-rPAdPTGIY7BeFbcLXKkWpZGI0uIrGplkb5Zn1Gu8yBw=",
+   "pom": "sha256-iHyqB13jJi+trWl7YPFpdX+X8fFPa1BtaBbfEjhCwO4="
   },
   "org/jetbrains/compose/material3#material3-desktop/1.5.12": {
    "jar": "sha256-YT5NtlCh397WcQq1SzMWYdrcMjhM3lVkHCGrSJJGKn0=",
@@ -2932,38 +2932,38 @@
    "module": "sha256-8k6gvUIXSQX9Mq+I84qKTRXYBlQ8qxiyT/5mnxjnWY0=",
    "pom": "sha256-2uS4gKerRfs4sPOijcOSbbWiOdGxfn6i5xY3+WMLtUw="
   },
-  "org/jetbrains/compose/material3#material3-ripple-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/material3#material3-ripple-desktop/1.13.0-rc01": {
    "jar": "sha256-zge+QZs/662RtInR2pKYIfCX/0jn6E1sn2kjYBRuPb0=",
-   "module": "sha256-JJmIe2V5eUK5uOyV/TnP7iNE3OhmspzM84GAgG1Xm+g=",
-   "pom": "sha256-IEuU7v+3JKzbpNn7yMqt84lKZGxALfDWaEyJK6IU6xs="
+   "module": "sha256-JOQFZUaPcKuoIhVblxWwa2RCKgz9oM7Qy7hiat73ddM=",
+   "pom": "sha256-aQR+tQPQlN8ojHCFrMUta7T9G+IBAeeR423k5e3p2PY="
   },
-  "org/jetbrains/compose/material3#material3-ripple/1.13.0-beta02": {
+  "org/jetbrains/compose/material3#material3-ripple/1.13.0-rc01": {
    "jar": "sha256-nVh+ht/5uis+1IFqvS/gmTFYvLnqQ/8M72YGv4Fe5ys=",
-   "module": "sha256-7ZpUS7cfF4m9Qala4Kd73lZF7MDrX4DhffTgsbdxJbo=",
-   "pom": "sha256-Agp3oFrauV+r7L+vi5cafcZTURy9tXuXKQ9H37tDkU4="
+   "module": "sha256-O4myJpilsa9j+cIDmqTn7gO2j1bgD82q4DBrFg0R+Bc=",
+   "pom": "sha256-D4ZvgU8CNv2KEwuxw0VrAFCzHrUGQlOdh9LyVDv/AC0="
   },
-  "org/jetbrains/compose/material3#material3-window-size-class-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/material3#material3-window-size-class-desktop/1.13.0-rc01": {
    "jar": "sha256-CxXLmNCNh2xnMWvE+Ku3AwRm9rYxDYbWZ+ai/hThr2c=",
-   "module": "sha256-Qh7UbSZGB2VfpkLzm6MqCEdhED9GK0crfCaufNy3wIQ=",
-   "pom": "sha256-h8m+l2LSnRYh0EveiJb+fvy2G8xu1HtMyYnT7Z/7WBU="
+   "module": "sha256-6M9enjQ8naJTc2d4MpNlf3Ky4iimeUuDUXospowp668=",
+   "pom": "sha256-/b5GvjDqw0y1JGNzCpd8P8Unmk+KhvbzCAFiuW6rG+I="
   },
   "org/jetbrains/compose/material3#material3-window-size-class-desktop/1.9.0": {
    "module": "sha256-Dw2e+OGQcrcTxEoxFvKmjLni3v5CAi5YqgR6OE2iYtA=",
    "pom": "sha256-sEJTXJeaMudgRf54ZOBGslR8Wx01MbtVMG+vheYJGZc="
   },
-  "org/jetbrains/compose/material3#material3-window-size-class/1.13.0-beta02": {
+  "org/jetbrains/compose/material3#material3-window-size-class/1.13.0-rc01": {
    "jar": "sha256-rTeESZ8x2AYIDVHFJa21gfeXucX8qVhicwsj1xyHJV8=",
-   "module": "sha256-X6rFvFKjP96iH5OB5NCZJsNOgANtQgaVXKrACI/A2Hc=",
-   "pom": "sha256-iGXs14+tLTg9rYSXyrd3MNf6aUSWeynkFfyw0pMYs7I="
+   "module": "sha256-DH+LQd2PgfLQ2xfefnm9J6qst261KW3VnXFwqupuRY0=",
+   "pom": "sha256-T5rVuwrAN3Aa4spXQdK3E0hiszk9EmjbeZjhJzFeCNk="
   },
   "org/jetbrains/compose/material3#material3-window-size-class/1.9.0": {
    "module": "sha256-sN1j2FHQRRRxildclAPMXz+A7qVfnIyX+I+7tlYeaQ8=",
    "pom": "sha256-gIhqZZEWv/fvkx96bNC3s3SmF9VAPBduA5JG9k536dE="
   },
-  "org/jetbrains/compose/material3#material3/1.13.0-beta02": {
-   "jar": "sha256-J6fs+lop6/Hwj9W95BVDF+l/wLm2jBbi/xJtkokOBcs=",
-   "module": "sha256-hfdECkfUc72mRYrY1O5xIk5hUNZtm0v4Hwbou4ShwYo=",
-   "pom": "sha256-p8o3tIi50NSTNbymErUyRmLWPLeavyUj9TaooAwU5+U="
+  "org/jetbrains/compose/material3#material3/1.13.0-rc01": {
+   "jar": "sha256-5M34J6nnHw7eSs2O6WEZnBj4rcHog4S9LoaNyDE8PUc=",
+   "module": "sha256-oE7KSIvjOqUMfe/q+PIYj5L/aC50JYnIFZ8LEh3n7us=",
+   "pom": "sha256-vz9qvIxL8K/7CzkI8yDSNnkjm00vr61JU71cEfnkXcY="
   },
   "org/jetbrains/compose/material3#material3/1.5.12": {
    "jar": "sha256-dVydwSBBwa0MVBZPRnhkSiHIAxdx2gZ+TttR2hezeYU=",
@@ -3023,20 +3023,20 @@
    "module": "sha256-IqGKlVggz4zIxmQPUf2+feRncV6suiXMU4aIPZQrzWo=",
    "pom": "sha256-+B5PSD8GxVjXclg/KNig9bPrpZZw7phPluQOEf7lmOk="
   },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/runtime#runtime-desktop/1.13.0-rc01": {
    "jar": "sha256-s05AUOPmC7EoUdcuyn6MNvFVes0YPedoHLrddPKJwfU=",
-   "module": "sha256-oUU+mqnkSfaUkdX3Qyjh3sjHQ2jGB6upY/Bbtg7eczg=",
-   "pom": "sha256-DtomMrjZN+4sX6MMpZFiA0otSCsS04ys/UfcuV5w4zU="
+   "module": "sha256-JODgbJRKkC9qdOUsZKlLKD9idNqo9G+3OSdacn8TnpY=",
+   "pom": "sha256-44jhVOdjfV0olTzVRgLPnNxKkxPZmfJ0Ndr+bgjil2A="
   },
   "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.11.1": {
    "jar": "sha256-dpbBXdI94BQNgVDxEV9Z0qIRMx47qiQ/QYR0R36Ylxw=",
    "module": "sha256-nT3r1HAKUl7E4JspOOwX/mkw+AccE0/FTVqmiOkHB5Q=",
    "pom": "sha256-90MTqloWvsPZAbjYKYHNKgci/dwqxqji5Psne/hTTOI="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.13.0-rc01": {
    "jar": "sha256-VYMNpnuyHKZ2ad63XaM3tetZcZj3/EwwldqgvOP6bDo=",
-   "module": "sha256-oSlvUItbkgny84J8K81NRFvF6MY6VXvrapSjbFbQ6b0=",
-   "pom": "sha256-+ELwQLO7eRvLPZXDJDCLcoIU9931dPLXrOWRUCdavGo="
+   "module": "sha256-XRQk22Asw0/fu2OXPuWW1vHYTEcYCUhhYZdqXFLGQ9k=",
+   "pom": "sha256-Ain6ZJOyULWz309OuHDNA6wWVXMcsl323luStEpsJNA="
   },
   "org/jetbrains/compose/runtime#runtime-saveable/1.10.0": {
    "module": "sha256-arj+tNQ/o5qZMoaY5NFHk+iu6nCcWmYc4bDfYkkbY+E=",
@@ -3046,10 +3046,10 @@
    "module": "sha256-cG31drzu1+6WQLpyHHWZwitc5Il23mW+vYXFaSfGtaU=",
    "pom": "sha256-oE+rRUIsu/z5rnu8/DT4dIpbIev067rua1NAOQE5TnY="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.13.0-beta02": {
+  "org/jetbrains/compose/runtime#runtime-saveable/1.13.0-rc01": {
    "jar": "sha256-AQHAWhGbOixJ2e9M4NDcMJBpPtE2DSK7gluKY7lDhgc=",
-   "module": "sha256-KVzDl+mI3ShbT4xNNTVzheON2vxhzGudmDS2KoX1Z9w=",
-   "pom": "sha256-uVgpd63WbpiO7PwcC38pqyszo8oD/2/3zJ2OBSL9mbE="
+   "module": "sha256-/CDilmMjFhSLrnSjNi1M+mN4rDvpjVklRsNea1qLXUk=",
+   "pom": "sha256-UR22JNg7kw96tOsOrkWBSiSS8Cx0gIdYwq/zv/jFoz0="
   },
   "org/jetbrains/compose/runtime#runtime/1.10.2": {
    "module": "sha256-YVvm9uNuWeiDhCSGqspbi1NTFq+r8ltTi3nlyy74is8=",
@@ -3059,20 +3059,20 @@
    "module": "sha256-K16b4y2ouXH+yhrdU/OfXGb/rKuBCzFfXmJzPe2wEF4=",
    "pom": "sha256-ZiHJEdYlb9Em5YpDnSjnIWnD+XYJ2CGOeUbirgCf+Us="
   },
-  "org/jetbrains/compose/runtime#runtime/1.13.0-beta02": {
+  "org/jetbrains/compose/runtime#runtime/1.13.0-rc01": {
    "jar": "sha256-3oSmrBw/JYMX8nMNmlZ98BpGlqavyBCZzgUfBZpaars=",
-   "module": "sha256-ZjF6u+AO4pQWHPZLa4tIC/T6bIZvEGpzBhdA/l6Ew6U=",
-   "pom": "sha256-HdM8AEqq8RdZUiIiabalrcqw1jwSpo6H63rAH2iK4LY="
+   "module": "sha256-zhVQ8k6bkhbBqSEvrU8sV5JdxJZZHHJRTB1J3IR/ZAY=",
+   "pom": "sha256-JqEctjPyet3TA6n4v9MPbFA3CIk5PlgKfl3XrQApSQk="
   },
   "org/jetbrains/compose/ui#ui-backhandler-desktop/1.11.1": {
    "jar": "sha256-AH+5qD+kBbi/4d2+/vPdkp3qK+QpU+ZRDORvhf9jXjA=",
    "module": "sha256-0QGxD3yuXegOFJdTyNg7lRaSLm79BCJaM5wJvdrEVGk=",
    "pom": "sha256-KopUqbkj11gjfd/ZXm57NxJ2gIYDJOWN0gjlqGGH+5Q="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.13.0-rc01": {
    "jar": "sha256-oZ9aSV9j27lQYhOxfYKf9mjqJuFmh7nZnRsNanc1G1U=",
-   "module": "sha256-qqYfxJKHtLBhXE1vhGg+ffBEdpWLPfsR1VFHniHLG3A=",
-   "pom": "sha256-CzDGdSZ8h2zZLo9PM+RLVuqcWC3l8dlIEFPdOjB9/mI="
+   "module": "sha256-NlUp/GLfyGw52EulmqG8afwKfxNtBZkeVEavA3+iRxw=",
+   "pom": "sha256-ui9pdZ9/QOAtq5ci9xfUYUUxIyqruQsUzybUDj8WhrE="
   },
   "org/jetbrains/compose/ui#ui-backhandler-desktop/1.9.1": {
    "module": "sha256-B/5T7nWjaQIwmn4TUcls5lDMyFJ0D28QMgevNPR9QV8=",
@@ -3082,10 +3082,10 @@
    "module": "sha256-TDymAUhUKkHYT5IkioExCUqgXOad7SLB4KkL5kIbGt4=",
    "pom": "sha256-ro3VqyhA7HVN3PsFy4H4erLHf/NkFkA+7MWWr1PwDXQ="
   },
-  "org/jetbrains/compose/ui#ui-backhandler/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-backhandler/1.13.0-rc01": {
    "jar": "sha256-zZlrzbjBfIAV6y0GHHQhYAsq+4VDVfL6Rg5QoKhA0OA=",
-   "module": "sha256-Stu+l++qxbcRfYH0l0ooZ6/C07MpgQ+LpmNCP89bvFE=",
-   "pom": "sha256-A/uFO5M8t5qkdrYdWP/dyr2yUx147dPRoCZv8pglxfA="
+   "module": "sha256-thi8cABO3uG+UMyZVioGmBWkrhZvsvP2ZwkYsAFetw4=",
+   "pom": "sha256-SkJwopYq8cGaKtM3Vw4C7bunK/ZhWYMzOKc3+DuPbck="
   },
   "org/jetbrains/compose/ui#ui-backhandler/1.9.1": {
    "module": "sha256-Md+hhs1xs1XLG+eGB//VJW3Mg8/xFaJg6k1pdJIJJYI=",
@@ -3096,39 +3096,39 @@
    "module": "sha256-J26MT45zVFyDgdA1SQcvu7hsO5j0fzqS5N3mO3hwGt4=",
    "pom": "sha256-OBBx4nN56euSbGNATHbtIm+4+CEQ+PJkMANFYkzQwtQ="
   },
-  "org/jetbrains/compose/ui#ui-desktop/1.13.0-beta02": {
-   "jar": "sha256-HEO3Sq82ut7ZLh6lMMRL/3WcIgO1KRvwCL+UDGKSAyA=",
-   "module": "sha256-NvSvort7TT1qOXj0E6wDRiBU5Kltf+mpXFv6Kt+AUJg=",
-   "pom": "sha256-pNlAk1ZWJK/7fqv1TeHIAuWrv0GNhdgyBDozPN2hdYY="
+  "org/jetbrains/compose/ui#ui-desktop/1.13.0-rc01": {
+   "jar": "sha256-2Tl2ffiHUCdJjsgJ/IMss3NcjXQcUHS1DE5yXUXqhgU=",
+   "module": "sha256-62adqx8D+UV9fa4nHLzd1UDGrqoVdHmfYglEFVOgBvM=",
+   "pom": "sha256-IAQhk2fFSV8JL73TnPLB+Td4Fo8X9+7eg5dpRZnWXZ0="
   },
   "org/jetbrains/compose/ui#ui-geometry-desktop/1.11.1": {
    "jar": "sha256-rW1VV1cnCKzuvxqmJsWQDo/OYfBAptXZcbGtylhpq4w=",
    "module": "sha256-nkZ3Rd+KER895SD6pftnlFFEdTCrmbak58QnyEww0ig=",
    "pom": "sha256-4TnWipls4mpydKoJrfPl9yGtjse0gnVzz7N6Bn8rMAs="
   },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.13.0-rc01": {
    "jar": "sha256-Lo+r1JZgynKDVnm2InzDJXyyzLTTphHhdJzgDto5krs=",
-   "module": "sha256-TEBLuDiwyxhql47xrun3HW14wjRCsJKrahO7zYPbceA=",
-   "pom": "sha256-fTmT2FLnw9SlO+2r+pudy347Ts1qIkK10mTKJR9On6E="
+   "module": "sha256-gztm+SqR+Vj+ph0w1uDhJ1hmP8yUOyVI7gPbiP1SD3I=",
+   "pom": "sha256-catn0d1xTrAdEmoG2lgj/JZknOpQU3m3gDcTqfgqV/8="
   },
   "org/jetbrains/compose/ui#ui-geometry/1.11.1": {
    "module": "sha256-8frXRcmYYY5Tgm+iSVfYjhwKFueCs/ctNxYAA78MerQ=",
    "pom": "sha256-uhc2rmi4+mQZMdUpkwXoPRCpzn0cZOWIbUyfou+AJEU="
   },
-  "org/jetbrains/compose/ui#ui-geometry/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-geometry/1.13.0-rc01": {
    "jar": "sha256-4F9wjhpYkCgWE7StP0ZmLbxstOdzm0evi8IfXqK/3sA=",
-   "module": "sha256-xLTWGvjSVub9F5TmzvzOHShw23Hmb6DFWfLUfGnwjOM=",
-   "pom": "sha256-q1o1e6r9jS3HyJ+XdWniXHp8R1uVqlKjtnw6UBL+HnU="
+   "module": "sha256-lgY5RYrHHYAmeBycgQlZvy934QBfJrQtaBgXh3Wuef8=",
+   "pom": "sha256-GIu2/Oyofnc5t+FNmodYO6JUZCl1hmr/RmQMSSNmWt8="
   },
   "org/jetbrains/compose/ui#ui-graphics-desktop/1.11.1": {
    "jar": "sha256-x9diDHjw5kBS8fKN9UqWmzbPSRjnlltWaHWFVWk0blk=",
    "module": "sha256-eMKnTI0R9NfIxAE9ksmqkhML4wYloE7VvyK7UkziRcM=",
    "pom": "sha256-sbg9CWCygnJssIXQPwsmx2CvmcQ1mgeuiIqmAOwZ+8U="
   },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.13.0-rc01": {
    "jar": "sha256-8Hc18EB/8cMgsMRwuGpk9zZ7Ptw8G2nk7aXlMTQQK9M=",
-   "module": "sha256-Tl1ckYB/B+l1Ay5qtQith0offWDtvCDlJAeCe9jNdSU=",
-   "pom": "sha256-9hnwD4oA4qrJo61dsZJ9n/F0RWyFJPxEmlqkcSJfRKg="
+   "module": "sha256-v+6pBl/AFGkVmzPHb9ua2BnP+SsdSyyl1VgYWb7AjJk=",
+   "pom": "sha256-3i8do1fFIbzb2g/DyVHXEa2QwzwDcvncjl7jACZ+zpc="
   },
   "org/jetbrains/compose/ui#ui-graphics-desktop/1.9.1": {
    "module": "sha256-tpQ8gMILb9kA87BdGA9sM57hr/lwzCwkBynffqLVrcM=",
@@ -3138,34 +3138,34 @@
    "module": "sha256-26V/jt8uDPbelpKYFQXGi+Tnj+7yhS7c2s/JFfs68Sc=",
    "pom": "sha256-d6XkNSQTllS293GgVBAofQEc7sjnq3roZCcE/Up5L2o="
   },
-  "org/jetbrains/compose/ui#ui-graphics/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-graphics/1.13.0-rc01": {
    "jar": "sha256-5toGO+SQenMW1QDxDHX6Krzurr9C9dFU6W+SyHxJGew=",
-   "module": "sha256-mIBtSjcCjPn0Q5Ag0IprAPC8o/OhSN9Y0ScQGGtwMaQ=",
-   "pom": "sha256-FWJ9JEA+fJ98bl5D01H2zGYVgjmo4XISjM16N/jmPDY="
+   "module": "sha256-VrLbrgwjEIHqded7zMYH3nkIVgTiLrSxL2QTGD0pksc=",
+   "pom": "sha256-NmCGxSEm0mIpeBwjFqiuUmid6d2RB1p//iYvm177YR8="
   },
   "org/jetbrains/compose/ui#ui-graphics/1.9.1": {
    "module": "sha256-ttJkrI5cSN1PbxPZ/YGQeA8aOG5KEL2Qw7sFVlLUdAE=",
    "pom": "sha256-Fg1bjrRrnNaYMU32OM+sNDC5aC3fm1RAG3kWxjd7z6c="
   },
-  "org/jetbrains/compose/ui#ui-skiko-desktop/1.13.0-beta02": {
-   "jar": "sha256-JOD9xARd4negvtqrbuG6xlfaBkYUffIhxqn84OpYkqk=",
-   "module": "sha256-VKbGgdrOSqknVqR16k9+YyjgoqMSOIYhaG1vV9P7xi0=",
-   "pom": "sha256-uzlIex0CFdDFKTG7Uz2KpWHztgdQ3tAUsmD3ynIq3+I="
+  "org/jetbrains/compose/ui#ui-skiko-desktop/1.13.0-rc01": {
+   "jar": "sha256-rUorDox0y2JQPQFFPFvT0F/Cn4A+vH4kxyNdes8ktvI=",
+   "module": "sha256-q+045S6OdkW6xi3Dcz1K6nXtdnSvGEOEoOVI371jGVU=",
+   "pom": "sha256-gbAaBoBcqzQogTOdG14LiqQ0lBoH938z7oEK2QP9u4Y="
   },
-  "org/jetbrains/compose/ui#ui-skiko/1.13.0-beta02": {
-   "jar": "sha256-mV0E5SIdEbMt6tjPaZvNvgpSYBahtFZQzPyp0G5Psqo=",
-   "module": "sha256-A3BREOKQVjwZY58ecn1NRag+z4pYtS3X26mePkEYy4c=",
-   "pom": "sha256-3ny4Jkf+ifZa2NoTGqYd02Cw8PWzDx5ezXx6wNfXW70="
+  "org/jetbrains/compose/ui#ui-skiko/1.13.0-rc01": {
+   "jar": "sha256-sStWnphr3+l1gMO1Z+HdgzNZxU7HokfnynKwF5XRrHU=",
+   "module": "sha256-M1+ZU2PiFKE8CX9LsK1GRUUIC+z4dt0t7X5+KPNNw3U=",
+   "pom": "sha256-i6GvjQq+CQIxqRdwNQrqIyv8akJ1QH48UAc8sv/jsso="
   },
   "org/jetbrains/compose/ui#ui-text-desktop/1.11.1": {
    "jar": "sha256-wajOseh1xvG7LmfsqHePwEAn3WGPMaafiGNoy9017uw=",
    "module": "sha256-9scak1ko0uAWzsZveE52qtzUKhnXaKyBrXpFUXSgt1I=",
    "pom": "sha256-hcEWmHvTA0hEYx1kLTP9goNcuZqc7J2bZ94s4wNDQNE="
   },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-text-desktop/1.13.0-rc01": {
    "jar": "sha256-Y/qNv/tjX6QyNqBuFjV/aY3sToviumCj4xbc5rSoLb8=",
-   "module": "sha256-abTBEarh4YcZ8c4cyAAAQavwEcG9iCJ5TJpp27NEkAw=",
-   "pom": "sha256-dLNx27DCigWW3dnYlQHd3398Tyo+i6hriNNQFgj0mqA="
+   "module": "sha256-tql888TlUSF5bFOGPMUvULeT6kAm4bmOCQ+r/5AluL8=",
+   "pom": "sha256-ob4nufEIWmlvASyvMlDhBv6nlRRapbISQqoLj/g++5s="
   },
   "org/jetbrains/compose/ui#ui-text-desktop/1.9.1": {
    "module": "sha256-g3cBvn0yU8FDn4EYNZMj5dH1oR/2oaIXoERAfl7arxM=",
@@ -3175,10 +3175,10 @@
    "module": "sha256-YymeOu/iaYtpeI/e/NDyz6C41ybk/Uxw0119qvexek0=",
    "pom": "sha256-LoyJ7XELS9uTjWgqHFaY+ubFVMleMoRCAchw1mAEpNQ="
   },
-  "org/jetbrains/compose/ui#ui-text/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-text/1.13.0-rc01": {
    "jar": "sha256-S8HpUbuRKu92cSWCFk3g9qM/yML8z3yzL/SCSplNeZI=",
-   "module": "sha256-L5TMbuBicxsXRxgOrzLa7rwYs+kDyxk11FnpqKoOnbc=",
-   "pom": "sha256-Z3r0AW2G21z8D0+Uct8pFPj7+ebQCZp+uNwG7FUD5+Q="
+   "module": "sha256-Z0UqK0rumGNcSndR6E7Lh8fYgHhR6EEpOjRxyem58NA=",
+   "pom": "sha256-EGNNu7w8+hqvjpSm5S12gnxC9WHjO7bmpilUNepi18s="
   },
   "org/jetbrains/compose/ui#ui-text/1.9.1": {
    "module": "sha256-lEvw4Xg0uVarRga3jgXG90MxqSVAcnYJ0Qq1cjd6F9k=",
@@ -3189,34 +3189,34 @@
    "module": "sha256-EtH9xNyF1SIYoD3GzD4QHchll8+PW9APQvBYmUqHVXE=",
    "pom": "sha256-tTgw2EyCDGaI3pFSDEL2l3dQ00gqJKLfOQWS86F3/9A="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.13.0-rc01": {
    "jar": "sha256-jwGsS+MBqY21xKI5mAHNoPcZyjRNtvM8ZZK+ogGSxU0=",
-   "module": "sha256-Eij6qDxB3eQKL9RsMXBPqp2+DYVIIVLXkk/Jms0GCSQ=",
-   "pom": "sha256-WoxAtdarrXhJo1O4FCQg0zX4U7HurIiid6lPPbCRrhs="
+   "module": "sha256-xtVzDPVJJINWOgZh22STwcHhR6xlh23SAfDumtTZUrw=",
+   "pom": "sha256-8AyDKFtTaqHa9fA4qcJXwk1cIwsHbsK/N3l2HEh2uIk="
   },
   "org/jetbrains/compose/ui#ui-tooling-preview/1.11.1": {
    "module": "sha256-eI6dM0RECTpSX6AYmyTJak3yVxX5NhV11yxzuVAyttI=",
    "pom": "sha256-n+vWaCE0Zl/E6ucbMa3AtpZcHO6nOaBH1PoovUdi06o="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.13.0-rc01": {
    "jar": "sha256-WGn9hORaM0l4ttHVk4wZJnLPEEI8xSwdRPQG8MrPGmw=",
-   "module": "sha256-lKHDrGXpz3XDAdFvrUU9IM6StIVtVEqVLTrwGCsuJ7s=",
-   "pom": "sha256-GXTU+Ih1dWnxLyLrhV3aZsOiLOu1KeqQ8oQ4+9Sf4Pk="
+   "module": "sha256-1+82pCevo6i08+BUIW76bvskICznkJan85Nli/5da80=",
+   "pom": "sha256-dCdTM0kl99Lmk6qCX+wtQCPNV/U2g+iSdHWD9s4OBlk="
   },
-  "org/jetbrains/compose/ui#ui-uikit/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-uikit/1.13.0-rc01": {
    "jar": "sha256-axl+MetJAS/Qvc0HxVjrXVpXYkZoXpVBvD0rcTNa7ug=",
-   "module": "sha256-2t0gqfjwGx4rG0XBYYidGMzipP4iEW1v9U5wSCSWpik=",
-   "pom": "sha256-fuBRWNv+eB3O6wgXfjC6uAbztIYYD9pY7ADPo6Rzwro="
+   "module": "sha256-Kkjgerme73pHISlKeaDCbfZfIav6QjbfJyMO8vVgR48=",
+   "pom": "sha256-x9htR3rKEylaWDpxE/uvCfuJg8HqI0ceXwsxN8OVfMc="
   },
   "org/jetbrains/compose/ui#ui-unit-desktop/1.11.1": {
    "jar": "sha256-nJGGiwvZZ9ZPcm7cMZyJXjWYcaRO9+ddxp/wytRqwNo=",
    "module": "sha256-mmIUrNREcxfb9da5Xj7DopDK15Gca8W7p/n2ETT/LzY=",
    "pom": "sha256-QWbnNxm2rjaMRwE8mTjZ032FOOmST2YhsxRj92gg83s="
   },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.13.0-rc01": {
    "jar": "sha256-GK7QBlvJ42EAzZinE6yVR5lOM0+34AFvRmMdhUvT0BU=",
-   "module": "sha256-ghN6X+w2v1b5QnnVlniAXxSVPd4xGw8dPt5wNds+ifc=",
-   "pom": "sha256-ljtlNA1dDkryESB0STuWnnshTbifj1DtIPSTbLOfxXw="
+   "module": "sha256-BMlOo2oCGL3ySAb/jla/4VLFbMRaA50Xm1jDpwtqEhA=",
+   "pom": "sha256-tC3RL63vltVQbtPfO3ohhI4gDuW5oAXLeIy1bybmgjU="
   },
   "org/jetbrains/compose/ui#ui-unit-desktop/1.7.3": {
    "module": "sha256-Tscp7nc71qd6x6bKCayPqPUFejgJjclUnYSm44ml7pw=",
@@ -3230,10 +3230,10 @@
    "module": "sha256-zR8anUPkHHrlt9gVAEbd4BPjxlayx62fol4c3gI2gLg=",
    "pom": "sha256-4CbxFkMTGn+jwtZzTgP4JX4+NS6eHxJpxDUh80EwiWs="
   },
-  "org/jetbrains/compose/ui#ui-unit/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-unit/1.13.0-rc01": {
    "jar": "sha256-6iKhmCvwtzSD662xL4dgAj+Ts5tf0goiwYMvU9Ej4s8=",
-   "module": "sha256-f975MaBV/ON9sRdEJAe8/vE1aZKG2FP/2/Hj2+FBkfQ=",
-   "pom": "sha256-hfNtSklgrIfz3E0yrHS6RR1qqDj87/V9yquS/pXvUBk="
+   "module": "sha256-5IwIh/C1Bp0yXd7Q5nDifo9L1NBEneVrF3UW0JjcBbA=",
+   "pom": "sha256-6T7RILDoQZvP/AN1fJVMnAS4s/EX3Fmum8GlG/bTkWo="
   },
   "org/jetbrains/compose/ui#ui-unit/1.7.3": {
    "module": "sha256-12BSTnbgmCj0oa3tvG89ZGZ+g4GP9A2G8MXOANlIrWg=",
@@ -3244,28 +3244,28 @@
    "module": "sha256-Y/eRvdSFrp2hu+mhKs192NlJRUi3rSxih7OCfgh99yM=",
    "pom": "sha256-x1kLUwQm1IyRQ+KYivDfHuWzWuIPm5kjrILdiJw4L8w="
   },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-util-desktop/1.13.0-rc01": {
    "jar": "sha256-JINTJJkugOOV1EhEqzwEyrSMqKb+wTLz3hgJbZTbbow=",
-   "module": "sha256-m/lDX6lfxGmI78CfQnU565UZUF7MfRX4GuVkfj+hPJg=",
-   "pom": "sha256-eRv6NW68vJgPgFmQXqpy89zOcDDVroDTjUA5FHJOuSM="
+   "module": "sha256-eBilDGMgfvvix3wRE7NxxtjL7VMD3TGaLrtledNltqg=",
+   "pom": "sha256-EQYO/KrwaWZX28WQXXcva7OnHzfohEH+UAfWfrOegiE="
   },
   "org/jetbrains/compose/ui#ui-util/1.11.1": {
    "module": "sha256-j488kSfdGBmN9aMoBH7vbum/UU9aMNo9MD8D52ryrQg=",
    "pom": "sha256-adivGuv/w0tIRdaGyLuam1IJwDhhDFDDeBO6Az5dJhg="
   },
-  "org/jetbrains/compose/ui#ui-util/1.13.0-beta02": {
+  "org/jetbrains/compose/ui#ui-util/1.13.0-rc01": {
    "jar": "sha256-wohdCaf7ROFYCFsf3hVwKzGC/ux32V57oG+N88MnLLo=",
-   "module": "sha256-GmFCc2J+Fc8GtA5HudiBC/3HvGRhicZfnpE1chxh1K0=",
-   "pom": "sha256-f4FLs4FkeSNfmEHaCjoihiLPZXQ8t6dhXpRV86+NwI8="
+   "module": "sha256-rYn6B7kf1/laqqeCDjaEigV0N/WTWbjfj5jUHGhNErg=",
+   "pom": "sha256-cu66rk/Fo+X4yNRGt51p3keYEctAQ9RDxHUj1gc6CaQ="
   },
   "org/jetbrains/compose/ui#ui/1.11.1": {
    "module": "sha256-jOjNcE6cjIFg87/k3Ks2hqSNJUzQTMoyBHDn6HKifdI=",
    "pom": "sha256-XcGk1dMXvlIA7gRZYzaxb75Jl8MDNPwhzxvfn0xDETw="
   },
-  "org/jetbrains/compose/ui#ui/1.13.0-beta02": {
-   "jar": "sha256-0FDfHLbk5XxarvdWLJgZl374oVkqecqMlGHRvbjOxDs=",
-   "module": "sha256-DepIXtjozLVz27o39eRZ94/X+pmf+tfb9Yt7EtJsQF0=",
-   "pom": "sha256-y8lm5UQ8IQJi7U1WTFczxOi11AP6loy2hPvp6tfc8I4="
+  "org/jetbrains/compose/ui#ui/1.13.0-rc01": {
+   "jar": "sha256-YZmb9hQEEBuBzdWq1uLoR9I0TSF3GvkBE9pzC2Nsvt8=",
+   "module": "sha256-5n33aovNid4gidKhg7wz0mxN/ET2d2PBt/MmL4DKhnQ=",
+   "pom": "sha256-Am13xbJiH3wqCeu7i5UtCMa+3MJZSbLk5j0rk3eKv1Q="
   },
   "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.21": {
    "module": "sha256-57xh2r1DgfSo9Tx74wv7XMzZca8n1Vt8ObCjeyi+8k0=",
@@ -3693,6 +3693,11 @@
    "module": "sha256-bg1bxVGvKIRyg5eerohOnfGsSgldSM9nCQtpYe288uU=",
    "pom": "sha256-xC9KI5StvopK5ViFKPX2Tl1O3ddDQkCMLyU8xslcI6U="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.9.3": {
+   "jar": "sha256-H73X/3DqOGpVhGzh/j2PaoCzFanXWrEJi17ofpQrGgw=",
+   "module": "sha256-R+Ro/kqahMbSb8OspNicKhy8zTD+adVunJQNpOxRQXg=",
+   "pom": "sha256-VBc8jUIiMloau4l8pyFHpwzmlPI4Hm2IWU2yBLMrKXA="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.9.0": {
    "module": "sha256-hhg+j506LZqCiIN4+tb5V1hhk1nkXfty7K9sCwcmOFA=",
    "pom": "sha256-1DAvY5qQe0AlwH89LuQ+3KC369+2rtWA2k0gdjQLIGc="
@@ -3702,6 +3707,11 @@
    "module": "sha256-ACtgq7Zief9ZVJz6LnnHLI2uKeGbDEZJjtlZsOcClYE=",
    "pom": "sha256-kuCEpM0bw0w4gQNbC/dV9M44Tdg/2ddyZWCEuTEt3g8="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.9.3": {
+   "jar": "sha256-CvUQgQ3+NeN8v/9U8puCeXTrGUUaSIm0xG8yqWS4e2I=",
+   "module": "sha256-NEPRfAuqi5NGH4zoZqx83sVtnxJCwb+tF/r5i9+ovT8=",
+   "pom": "sha256-9ecNDWtL5XxdF6Lope4hzEx1jMMSC7rASgeBr5UmBZg="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.6.0": {
    "module": "sha256-tZuXjCxEJJpnRkGmlONaKs7LqBLah9NlpRZzQqjKU0c=",
    "pom": "sha256-3DNkYsj1BEkGHNRdXLHI9oC+VEGqgQ6UQR/4GQmdT2s="
@@ -3716,6 +3726,11 @@
    "module": "sha256-tToKE0wAD4MvTfJcRgRdaOYVMkkUHapOBs9VZCOH5R4=",
    "pom": "sha256-aaAhOJ7iqClIQtPdHEAIxcXfIMJdcmprrWZD70IM3yA="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.9.3": {
+   "jar": "sha256-oQ4KVqpPCzoTgdZ0f0k80P4PEImmYXV5DyaMRoMngW4=",
+   "module": "sha256-UsHQzhfNePqMtEPCjP2Rh7K6hGNAJEru7/Ql6J+BsRw=",
+   "pom": "sha256-8leTkbgWwAt5yIg/AZWTNUW8ABBvJDw2DVMce/9tTi8="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-core/0.6.0": {
    "module": "sha256-FIX7aljyQWnRr3PEFDAiUKx4u0axpD4Csa4hILKhJPA=",
    "pom": "sha256-QIZ+EY9KW7uz291WZ3DY8Yu07w02MtyE+WyZ+2vD6oE="
@@ -3729,6 +3744,11 @@
    "module": "sha256-kK017PfkovutRYa+tMcSQEgKB1ZPLCtcG773v3GJwb4=",
    "pom": "sha256-VKzgH5zhflCIiKWTQ8ZCzNUpgA8SZIay7GYBjV49/UQ="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-core/0.9.3": {
+   "jar": "sha256-FTCE1bBXmtgz9DqCsJmZp/+csXEGPwqjJrcgex3t/Vo=",
+   "module": "sha256-PVgczPxc2M1/6TmZkPNxKcKAy8U+k0gKb8m2FO2/Y2c=",
+   "pom": "sha256-QSqEGZC/NFDDku9QbF4nidnuWVQBEdb+zYvdy+Mm7yQ="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-okio/0.9.1": {
    "jar": "sha256-xapQ7H4/tmSRrRDEaim8sB/VZDEYFfdLKLZL41jb3EU=",
    "module": "sha256-okGLWp5zGqClO73wf/jT9CzwqL6FwhX7gLm+vFPJQgk=",
diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
index d2aa5d93542c..89f11f85d08c 100644
--- a/pkgs/by-name/ru/rush-lyrics/package.nix
+++ b/pkgs/by-name/ru/rush-lyrics/package.nix
@@ -35,13 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "rush-lyrics";
-  version = "7.5.2";
+  version = "7.5.3";
 
   src = fetchFromGitHub {
     owner = "shub39";
     repo = "Rush";
     tag = finalAttrs.version;
-    hash = "sha256-7JGM+EOe2keYvS0hdgN7Ye7aVuroG+/72veH7GpxrWg=";
+    hash = "sha256-I0bPNL9qoU9VHBwrHMVX2zJ3sDxDU+mGtKt80a66uTM=";
   };
 
   patches = [
@@ -82,7 +82,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Wrap runtime binary to prefix graphics libraries and playerctl CLI
     makeWrapper $out/share/rush-lyrics/bin/Rush $out/bin/rush-lyrics \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
-      --prefix PATH : "${lib.makeBinPath [ playerctl ]}"
+      --prefix PATH : "${lib.makeBinPath [ playerctl ]}" \
+      --set-default _JAVA_AWT_WM_NONREPARENTING 1
 
     # Install icon
     install -Dm644 fastlane/metadata/android/en-US/images/icon.png $out/share/icons/hicolor/512x512/apps/rush-lyrics.png
