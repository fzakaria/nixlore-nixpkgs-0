From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smithy-cli: 1.75.0 -> 1.75.1
Date: Thu, 26 Nov 2026 12:37:09 +0000
Message-ID: <593598.patch.dc00540a789c@nixpkgs.nixlore.dev>
In-Reply-To: <593598@nixpkgs.nixlore.dev>
References: <593598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593598/commits/dc00540a789c34d973b72118562c6dc5b6e07b70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smithy-cli/deps.json   | 1001 ++++++++++++------------
 pkgs/by-name/sm/smithy-cli/package.nix |    4 +-
 2 files changed, 522 insertions(+), 483 deletions(-)

diff --git a/pkgs/by-name/sm/smithy-cli/deps.json b/pkgs/by-name/sm/smithy-cli/deps.json
index b174fb72252e..cb35f8a421ad 100644
--- a/pkgs/by-name/sm/smithy-cli/deps.json
+++ b/pkgs/by-name/sm/smithy-cli/deps.json
@@ -158,48 +158,48 @@
    "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
    "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
   },
-  "org/jreleaser#jreleaser-gradle-plugin/1.26.0": {
-   "jar": "sha256-nuFhubb8vifYomUs9fFdxJdAmLjigyl5g857J1Xvbr4=",
-   "pom": "sha256-iY1P8hIRr5VNJ7qSkDAEAT9hOZPVA8jX5dhk2Bdhb5A="
+  "org/jreleaser#jreleaser-gradle-plugin/1.27.0": {
+   "jar": "sha256-oNJSvQSbsgWQQQvJIEpNH1P0LW9RiIYriCoZWM/6GYY=",
+   "pom": "sha256-zXePAOHY/z2R3GJp0fFzQCm3R4Ya3d0UMKUP6rzLPaI="
   },
-  "org/jreleaser#org.jreleaser.gradle.plugin/1.26.0": {
-   "pom": "sha256-4OZJKzzMTz71DZPx+R0Vq5eMrEPkfyoa/WLXx10p2jw="
+  "org/jreleaser#org.jreleaser.gradle.plugin/1.27.0": {
+   "pom": "sha256-Ny5R74qJZSbh3IPa610pqeEL+baCJXcKoy0+YFj7UAc="
   },
   "org/kordamp/gradle#base-gradle-plugin/0.46.10": {
    "jar": "sha256-0gS9FVYp4/yn9lmLSfAtwzHmi/YPwx5qkYzV9R8hcf4=",
    "pom": "sha256-7PILFk47meL67i812Qh38yWN0b9hd0uwKVyYUlVsLRI="
   },
-  "software/amazon/smithy#smithy-build/1.75.0": {
-   "module": "sha256-RuAINqr5XGVduoTfhMJIYB6rR+k1U8DOS7GjLyZIZ1s=",
-   "pom": "sha256-vZNHcqKtGxe7p8rj41Yksb07++Ktj73b1c2eWcETDM0="
+  "software/amazon/smithy#smithy-build/1.75.1": {
+   "module": "sha256-n54t8ppgQzS7lL4CObzZP6PNiyVMxtAOPlZ/9HApXfY=",
+   "pom": "sha256-uDLBQYphDg5rXPLSDCqjEYigkb5Dwa5J1MEJ5mQpYnY="
   },
-  "software/amazon/smithy#smithy-cli/1.75.0": {
-   "module": "sha256-+nMD7JiHimJT3aID/6FvNFa2gFowxbLKRtKZMATkCN0=",
-   "pom": "sha256-QlENZnIjNjG5j81Ssn83VOtxFLuNQU7bC4wlIykLb6c="
+  "software/amazon/smithy#smithy-cli/1.75.1": {
+   "module": "sha256-TE7RzDPerE+Dt0msOmXbYl7k43W66Cgswz5vifYP1is=",
+   "pom": "sha256-PhoXS0tvnECkOfwH2rvCQglCjHWEyvj0fFHmd2J8kUI="
   },
-  "software/amazon/smithy#smithy-model/1.75.0": {
-   "module": "sha256-+dgE0RSMGSVV+0l8aePbq4gIC4U5BDFjPByF4gEmmy8=",
-   "pom": "sha256-iXTTcbP9Q7fHsX6SRgBT4kYCAHjo5xoUjirrMg2At7E="
+  "software/amazon/smithy#smithy-model/1.75.1": {
+   "module": "sha256-cWyrN6SU0edzCqphIsbYJ8KqCeZlE7Q8B34In1HfFkw=",
+   "pom": "sha256-isTK6Jj3N2k1h6qi27oNseRvnuWwiGn2GCXhBG5Z2uQ="
   },
   "software/amazon/smithy/smithy-build/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20261112194311",
-    "release": "1.75.0"
+    "lastUpdated": "20261125195338",
+    "release": "1.75.1"
    }
   },
   "software/amazon/smithy/smithy-cli/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20261112194305",
-    "release": "1.75.0"
+    "lastUpdated": "20261125195343",
+    "release": "1.75.1"
    }
   },
   "software/amazon/smithy/smithy-model/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20261112194310",
-    "release": "1.75.0"
+    "lastUpdated": "20261125195337",
+    "release": "1.75.1"
    }
   }
  },
@@ -221,20 +221,20 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.10.2": {
-   "jar": "sha256-qA1noQ+cq1Y/9COWXC6dEN7wcCiHHxzBn+H5jrY/rMQ=",
-   "module": "sha256-goyEXXK61kjlB1SI3/Pqz8hfln7/6oBrY/J1TjOiAtk=",
-   "pom": "sha256-XVE3WpaIfRYlJPw3OBdhctFFNkpLBDCGgQQZD4aKmWg="
+  "com/diffplug/spotless#spotless-lib-extra/4.11.0": {
+   "jar": "sha256-g4Tzj28x/ZAq7K33iIdxENa0AxzVwn4GYESx5zg7Chs=",
+   "module": "sha256-oTu/fH2Bnqyd7UqCPHirXzL5qENbMPGlaDAIcZojbl0=",
+   "pom": "sha256-nSWQcXEbVB1oaqIndKwmF9Xg7UXGaMc+IAY+iPwry54="
   },
-  "com/diffplug/spotless#spotless-lib/4.10.2": {
-   "jar": "sha256-gDn7ywFu9ATeLZk5SGw+jlZ9VnJ8KzxhoaXNR14FEis=",
-   "module": "sha256-WIw9W9rV5vgB484/++NL8/eFKG8O+ClgwW5zUqFAOVE=",
-   "pom": "sha256-76R5U3Ncq5EyaDVHI9srlS9WSY109poBVoTEg6aPGzs="
+  "com/diffplug/spotless#spotless-lib/4.11.0": {
+   "jar": "sha256-2qdiRhwk/u95D4Pp6fKiSISyq1ydJVNxnN/kjxvRXDY=",
+   "module": "sha256-YrkGppV4epuXHFxNF7bjoTt8viyVUwek5wYMyP5+mp8=",
+   "pom": "sha256-zKE+UxAqiEJY79BuB8Ucf+LLU6uqCnF6+Y+VYuUWkEA="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.10.2": {
-   "jar": "sha256-vR1H6Bg4/5QlGzghMxQaBiNDeQFkplidHxuQ1sQgwsk=",
-   "module": "sha256-QjNK5L1Amg3a0uy5xY9JbvWXTZU/DCpFTbqrZFqUbqw=",
-   "pom": "sha256-JMNaxsCLS5pRI8oJ1E74En5uIx93hOBjEQDcfCRYhD4="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.11.0": {
+   "jar": "sha256-NxtekPO/cNmyUTwhp4lLYaW7DptmOZVyiPhn7dYOht8=",
+   "module": "sha256-RpBf+awtCM9+NM4PYcG5oFmVFH6wsNuTyB5gPAHHHz8=",
+   "pom": "sha256-8DOvCdEDMbk8WZ+h4S0vaOM1YHjeD7Wa/EBSlG9sP7w="
   },
   "com/dylibso/chicory#chicory/1.7.5": {
    "pom": "sha256-y7/nExWs0MF5Lp3syx0xAuUaVuGwsSMvfWrkK99r04E="
@@ -282,6 +282,9 @@
   "com/fasterxml/jackson#jackson-base/2.22.1": {
    "pom": "sha256-P19ZfHR02Q/icGBHfyQ7gEvscF3GD+yk3ifKMmOGRIo="
   },
+  "com/fasterxml/jackson#jackson-base/2.22.3": {
+   "pom": "sha256-GZH/NYhbOJ6ynCOuMYyOymZWKRUgW97qU8cipb0bO8s="
+  },
   "com/fasterxml/jackson#jackson-bom/2.17.2": {
    "pom": "sha256-H0crC8IATVz0IaxIhxQX+EGJ5481wElxg4f9i0T7nzI="
   },
@@ -297,6 +300,9 @@
   "com/fasterxml/jackson#jackson-bom/2.22.1": {
    "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
   },
+  "com/fasterxml/jackson#jackson-bom/2.22.3": {
+   "pom": "sha256-j0mcaowBe7mHoac7kfcFwi/iTsJ3fnBVx6KpE/FLVEA="
+  },
   "com/fasterxml/jackson#jackson-parent/2.17": {
    "pom": "sha256-rubeSpcoOwQOQ/Ta1XXnt0eWzZhNiSdvfsdWc4DIop0="
   },
@@ -323,6 +329,11 @@
    "module": "sha256-2nBmcafpaPNqosDDxCOXdRzkfMlSsmS8KnRG2iddjgs=",
    "pom": "sha256-NFUcbI1ypKIhX9Bf3PL05pPv+Z5uVGMr1XzyZ0R44pM="
   },
+  "com/fasterxml/jackson/core#jackson-core/2.22.3": {
+   "jar": "sha256-ilARJqOFslhBkV2DlQj4pm4qDbyKZwnQVe87PoUrCUw=",
+   "module": "sha256-Wb6ia6QiWSDtkhIj0agzZkf5Uj94Cq72NP+bKKxs4ic=",
+   "pom": "sha256-vHTBiyTz67/UJ0Hysps37KmyXlEub6et139pc87lC/E="
+  },
   "com/fasterxml/jackson/core#jackson-databind/2.22.0": {
    "module": "sha256-McdjazHtpftn3FUh4gHzyV2WiWX+YMECdW4xmy0YD28=",
    "pom": "sha256-dryzSDZ2c9C158+siWGxi9AIGrPBUaFui+UiEL7CMTY="
@@ -332,23 +343,28 @@
    "module": "sha256-BU8QUBvTY+X9iCI7aoKAEJ+L+gx2EGgeWGadVyC3GrI=",
    "pom": "sha256-C8j5jHvXIyvJAyT8Y8L1b3rpLe4r8NwwNmn04t6MH2k="
   },
+  "com/fasterxml/jackson/core#jackson-databind/2.22.3": {
+   "jar": "sha256-VW21Q54gYRQ0YEP2jSAEl9yWoLymKjYKgXhAkuvQ4Kk=",
+   "module": "sha256-HoaGa0IAavelXx8YCM/LuHo6KSoi85ChXTn4//uwsK0=",
+   "pom": "sha256-J6XGZXuVXQiNr1hvK+l2kiTjNhirT0RoKhs27Zj3uQQ="
+  },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-toml/2.22.0": {
    "module": "sha256-/3skrFLkvsMiKnsyTR3hlSETMYna/5iLRiG/4+bPQUo=",
    "pom": "sha256-eT+g9SICYPpmYbUWkadg0xVexLad5Hy0QsP22mJubus="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-toml/2.22.1": {
-   "jar": "sha256-mbF4DfLU0aAwoz0BuFTQ+k0XZ/rcnPmX3Kx5DS7tYhM=",
-   "module": "sha256-clhN9NhMZLJhai5bFwKUexLxPX9lazpht0b2VUayrzw=",
-   "pom": "sha256-jyQSQytc6Gkw4AMrb9fCXKi+29LFw4K8pnBoBFzKPpU="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-toml/2.22.3": {
+   "jar": "sha256-tk9b1RcB2u780aLD5Ph6laLtYd8Y+pya0q72ekYUNng=",
+   "module": "sha256-7JYAhkNBD3wxE9KRRbP/8QZKnbJu+oJdJno7RHVqkPA=",
+   "pom": "sha256-SOk3khubAlcx/E2VyGO/uOyI/ZkDyXpJmvvjuQyKIlI="
   },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.22.0": {
    "module": "sha256-lAqeWfGd5RKx/rhYc1aKpUIBVQaV08uKmFty0akQ/v0=",
    "pom": "sha256-tM737TEUL8Bxg3xic3Qr22L+He3WkXNxWUZ5nmH2dWM="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.22.1": {
-   "jar": "sha256-JDqcZ7PXxA0TcZ2vCig4lC0+lp/q/WssriTusCwddeI=",
-   "module": "sha256-0t/i1agWLsmcb4HfrzgVuxH8I/Fyf6RxUoMRryiHwXE=",
-   "pom": "sha256-1zfqNs9YNSRno2FDUuWIzy7F1wKZpfSxF5SyWuVrC3A="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.22.3": {
+   "jar": "sha256-i5n0oRdhJG8tch8C0oZdzKMt2BAQguv7w8FhM7bA0+A=",
+   "module": "sha256-F9jsjiQf+0E9nfccq+Pu3XTX6n8dO/Mln4rEv9u6aIE=",
+   "pom": "sha256-c+WzLHl/ktrx2H2nye5FS8JS2weuBZZZZqnYWDAvnqE="
   },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.0": {
    "module": "sha256-ZTcXAr8d8cXKABslmhZtVDWTANYsjIPli2qzb084oY8=",
@@ -359,12 +375,20 @@
    "module": "sha256-9BhDAoPmesN0h+Ny16vC+952P+OeAK06Y+hkQ1bRpG4=",
    "pom": "sha256-SDRavJ9jg35z7wr4MZOyaOBdHA5j4pNP3L144m6JMv8="
   },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.3": {
+   "jar": "sha256-K8vDuauu++uhFAm54w7DXtcHGmGkfIwqnGiOQORbkPk=",
+   "module": "sha256-6wdzfp3Um9aZsoFNMX+/Ox1m5DSZWg8aUBehu0wtwRw=",
+   "pom": "sha256-zi/vzdWCyxDmugi/CCku/kJ5ZUZODiKMrmo4oZPV5aM="
+  },
   "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.0": {
    "pom": "sha256-WaZfMuW/aY6i89RizK4XEqNR4VEJgiAIi5wzLyNpjMw="
   },
   "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.1": {
    "pom": "sha256-gWgEG1ExNxbE/aqgRjdrDv7nixxCznOipdHEr4oboLY="
   },
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.3": {
+   "pom": "sha256-jPc2Zcm9n/l0NJvxV57Ap/qxwOlu+eceM5mYTnBOES8="
+  },
   "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.0": {
    "module": "sha256-23MyjrwA9Z0hzyKzS2O0i0CMtoX8Iih0lszyewul+z0=",
    "pom": "sha256-DekC1FGLtdtaO+KWeRHkmbPKRiyweE/h9HcXa2uCB3I="
@@ -374,12 +398,20 @@
    "module": "sha256-Nnh3PCeslU+rY6R5QpXaaTWizdoLG3QOU9V2I/pbjH4=",
    "pom": "sha256-/hm0kL71yB/Zub/4wPgIh0fW9YaAzv9LsiiECjNCjKk="
   },
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.3": {
+   "jar": "sha256-7HBS7kjJ2HO7gUgzimQ/As+JwB0DXdIZQRRzAw1tKyI=",
+   "module": "sha256-Z9k1yLaWSqtUL2LHCbWrb08HupwT+1tNoulqMR5XpM8=",
+   "pom": "sha256-o60w0okruCnS08U19SN57qxpJPJcGA/uvR8uNMA7hoI="
+  },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.22.0": {
    "pom": "sha256-inDeHu8ntNOzDZ5gLQQF8lBJ94o26BtHbF6gjk+YSGo="
   },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.22.1": {
    "pom": "sha256-okGiHVaPw6pOwsRuyZ46Yis2ZdjY6dgXCZKtHGkx6W8="
   },
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.22.3": {
+   "pom": "sha256-GaouH6SlQb0ggV8RD4DpIyvD3uh9JJK7BOVs38Tyi7Y="
+  },
   "com/fasterxml/uuid#java-uuid-generator/5.2.0": {
    "jar": "sha256-VyTWoPJ9uQ1Fr4hPRSC85YHynuviGEDQfK4itnC7jrs=",
    "pom": "sha256-t98GxGZykb6F0cG3fZs4O5tSUCM01XoLM9c3rUplT4I="
@@ -432,9 +464,9 @@
    "jar": "sha256-OTb2fY59+j7t7+RQ/1iHF0kwiYLGuLcGU1qIQ5HfT7A=",
    "pom": "sha256-MXithX0gGmwpZy4rFGrAuj7MUlNquZaUpGuxJfoBxrk="
   },
-  "com/github/luben#zstd-jni/1.5.7-15": {
-   "jar": "sha256-iK8FxQlRwsjQ/hDHs0UXNiBPzDieqtAedn56zGTnX+I=",
-   "pom": "sha256-Qq4Qt4gbUhkBBUbFd1eNV6I/aaMeO6ycD6u5q0/9LNM="
+  "com/github/luben#zstd-jni/1.5.7-25": {
+   "jar": "sha256-H/BM/SZUUxAscAuiY0uetQo0Vf7icUXHpuil0FY7HV8=",
+   "pom": "sha256-0ejd0YL2fSEBNHqE/hr2J4o7c4V+NWGAvPfVAZrfZHA="
   },
   "com/github/sbaudoin#yamllint/1.6.1": {
    "jar": "sha256-YccXmoNkEmHOiqN5S+SlSktSwxI5MT7AAJMi173S18A=",
@@ -465,23 +497,23 @@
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
-  "com/google/errorprone#error_prone_annotations/2.48.0": {
-   "jar": "sha256-tJxclYMW7WegnGmd2pqnScr0NNUdhj3qWZ7zakm5yFU=",
-   "pom": "sha256-GJ4JrQSJwyXpDaqp1cj0BjMGAvo2Zgm8oHy82tA6udo="
+  "com/google/errorprone#error_prone_annotations/2.50.0": {
+   "jar": "sha256-RmdySHfx03pokgLaGR4j76dlfGLu+TzNrEBuzP5c3Qo=",
+   "pom": "sha256-caBoDSdzJLq0a+xLAPbxEcG3lKkx0NjNp5vLkkaYL5I="
   },
   "com/google/errorprone#error_prone_annotations/2.7.1": {
    "jar": "sha256-zVJXwIokbPhiiBeuccuCK+GS75H2iByko/z/Tx3hz/M=",
    "pom": "sha256-Mahy4RScXzqLwF+03kVeXqYI7PrRryIst2N8psdi7iU="
   },
-  "com/google/errorprone#error_prone_parent/2.48.0": {
-   "pom": "sha256-sz+opFyfF5SlAIwLLYOoTrKLXQEXptFW8AP58JvnQQ8="
+  "com/google/errorprone#error_prone_parent/2.50.0": {
+   "pom": "sha256-q/RaAZ2xJbUP9VE07Cr5SuNRl2EDit8KYLm9e0uLYlQ="
   },
   "com/google/errorprone#error_prone_parent/2.7.1": {
    "pom": "sha256-Cm4kLigQToCTQFrjeWlmCkOLccTBtz/E/3FtuJ2ojeY="
@@ -582,10 +614,10 @@
    "module": "sha256-kTF65Trklkji5iC7kCU8wz8Y+aKpbzxUHmY8XyIYDC4=",
    "pom": "sha256-wuf3bSKfKjXjkpIqI6U6DjEQ6emHfafnFWbTuqM9B9I="
   },
-  "com/hierynomus#sshj/0.40.0": {
-   "jar": "sha256-pqVTP2WA4EGN/Ky7U5ZoAYZphYXDJfqVDHiOdJ8k0eI=",
-   "module": "sha256-c8KVG3RMaiLnrjN0TeB7YUuKRe8GhXrFyf8SvICa/h4=",
-   "pom": "sha256-c71nWzNCNjkZXXI7h9tIGuSlKSw+izWqT+wipKiUvi4="
+  "com/hierynomus#sshj/0.41.2": {
+   "jar": "sha256-SKhaAGcZantH37XB0ixMpu12yEojKvmtKfG6eq9cRhQ=",
+   "module": "sha256-nVYm3IxndsyUI/tlU673W2r45G72CEyJ8fsQu4UBoDI=",
+   "pom": "sha256-qwMXpTyZsQbw2owqJlANf55Y0Cu5aThMqX64nC3yQOM="
   },
   "com/jayway/jsonpath#json-path/3.0.0": {
    "jar": "sha256-5OSUQHAWdKznWvRKmIQNnhP1OzSqsoBEZwdmExhAXcg=",
@@ -618,9 +650,9 @@
    "jar": "sha256-PUuYSr1mkI8Fs4yciSMlzUeF0B/zOSJWn/m5DJ6/xHU=",
    "pom": "sha256-jfAjEZyty27FeAq8jmH4c8VyBl2Z07pkbiUMRpPnc1Q="
   },
-  "com/squareup/okhttp3#okhttp-bom/5.4.0": {
-   "module": "sha256-niE6klNvCC0Oj9BuiItAoe8Rbkii4GN/VG4feLyAd5A=",
-   "pom": "sha256-Z1G4rzydTUXJbImLtgqncyg8g1YskjnjA0a5gWy3xBA="
+  "com/squareup/okhttp3#okhttp-bom/5.5.0": {
+   "module": "sha256-MC5x3PkjC9NHoNjryv9NhpxpsCOka9at+XdKZwZmggI=",
+   "pom": "sha256-+AWI5SoveA2mCCsFGKMNv7dW8pkiWMnLp3vFFhLphQU="
   },
   "com/squareup/okhttp3#okhttp/4.12.0": {
    "jar": "sha256-sQUAgbFLt6On5VpNPvAbXc+rxFO0VzpPwBl2cZHV9OA=",
@@ -656,6 +688,10 @@
    "jar": "sha256-eKXXMvvXFeLRC9cVDS+AMLrlcmf4qsxciPZCy2wuXT8=",
    "pom": "sha256-TPxaogES0THGlJ+Aux6K3OOf/qmlqTW0yaN7fJqrHJE="
   },
+  "commons-codec#commons-codec/1.23.0": {
+   "jar": "sha256-R1BKPOcdc6GwrwdnVUa42MWvh/gu8StjgfnrPBfdWls=",
+   "pom": "sha256-jCNDcBCGBv7oZgRPV5USTZQXCP9OcL/nII5rPU0wQDE="
+  },
   "commons-collections#commons-collections/3.2.2": {
    "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
    "pom": "sha256-1dgfzCiMDYxxHDAgB8raSqmiJu0aES1LqmTLHWMiFws="
@@ -696,20 +732,20 @@
    "jar": "sha256-Q0uaRn2R7kwaMq1oc5y1K8YRVS5BbEjhzy+UhravTS0=",
    "pom": "sha256-+Ki640W2CUnCXGHbWsqZ4JBuITfM/rsUm8pAXwc4pwE="
   },
-  "io/github/openfeign#feign-core/13.14": {
-   "jar": "sha256-GseNNr0InJJgnNBbcGvDUV5NVLEl/KwnPF5NNhG8LnU=",
-   "pom": "sha256-9o4ove5WpGHaX63NdW0AH7RLbWAEMq6J45RozplFq/g="
+  "io/github/openfeign#feign-core/13.17": {
+   "jar": "sha256-vg+grlStPGOWK6kKgwCDKvmE/cSTa2lvZ3AVMEGeIH8=",
+   "pom": "sha256-VVd39eBhr1GjKLWEn2UD4yZ3jVkD6U4x73y4NWEZbQY="
   },
-  "io/github/openfeign#feign-httpclient/13.14": {
-   "jar": "sha256-ODVNDledhXT8FDgREg5ceUwSBmQLjvUtyf+qlAgGwY8=",
-   "pom": "sha256-e4BJ/v0CkYENsPeol1GmGDkSN8Bp/tUUDK4wyrINtks="
+  "io/github/openfeign#feign-httpclient/13.17": {
+   "jar": "sha256-KB52mZKJwW3VLb+H1lSdPUhvPLP2EvRLSPLK4FZlXAc=",
+   "pom": "sha256-12xjkw/d1pWVueYJOH9EB23FTx21TMDfZIR9PWXu+K8="
   },
-  "io/github/openfeign#feign-jackson/13.14": {
-   "jar": "sha256-vgK7U4+ZtH/dMKtzjz6yj5ynD/QECa5/RR0u0wdrjmc=",
-   "pom": "sha256-fQuD2xldZuT9RFqYtNq36jaFnrrjtdOlUXZczYFt/uM="
+  "io/github/openfeign#feign-jackson/13.17": {
+   "jar": "sha256-hhUNZmE3Ku2X6s9xju7VRbG1L3aURg+6eisNMhrTv3c=",
+   "pom": "sha256-QDfFKejFXtZ/CXnFY8yJG2VVZb9ylvKRkrC6PlaL7+o="
   },
-  "io/github/openfeign#feign-parent/13.14": {
-   "pom": "sha256-yrNarMm0TXxCQ0BVqH2i2ZUScdV78Dnz01fbHddS56Y="
+  "io/github/openfeign#feign-parent/13.17": {
+   "pom": "sha256-IqvjQ2+DTiplrdZAhfKXes1fcCqh9E7/2cpE+nRVgJQ="
   },
   "io/github/openfeign/form#feign-form/3.8.0": {
    "jar": "sha256-sh03Mhs5CZXJC127T/DDPwnRzHdoIHzA2pEK0gv1iWE=",
@@ -1026,9 +1062,6 @@
    "jar": "sha256-6HyoxtKxY80wdaGytF5ZPEiy/6Joum5oIjk1gYg10OU=",
    "pom": "sha256-kGVU4PajRWW5UN9wS3Cy+YLqNVyry/QzpL8k1YaXcjE="
   },
-  "jakarta/activation#jakarta.activation-api/2.1.3": {
-   "pom": "sha256-slSZQMF7aGWjT2E1t3Iu2Mv+9tC2wNs3LDDwNGvIzVg="
-  },
   "jakarta/activation#jakarta.activation-api/2.1.4": {
    "jar": "sha256-ydtSEAzmyKrJXMOQdflXINLlYbEfgFG4HBIa1O/9cAQ=",
    "pom": "sha256-dXeXDcCfETGkpCdp4Xce0GLwjSL0DaMEH/PhbVsv3qg="
@@ -1124,12 +1157,12 @@
   "org/apache#apache/37": {
    "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
   },
-  "org/apache#apache/38": {
-   "pom": "sha256-mwpfKN37S3UAo3AivugkXv3QRPuaPXn7gnVQkj7MxLU="
-  },
   "org/apache#apache/39": {
    "pom": "sha256-cXUu1MJDWh2Dhf4KTTMPOdBO/sifDRul0VmNOfc5ekQ="
   },
+  "org/apache#apache/40": {
+   "pom": "sha256-nHn1daWatbYi9ZEWlBGk/c+rcfjcBEC+rth6xrm5Qfc="
+  },
   "org/apache#apache/9": {
    "pom": "sha256-SUbmClR8jtpp87wjxbbw2tz4Rp6kmx0dp940rs/PGN0="
   },
@@ -1152,24 +1185,28 @@
    "jar": "sha256-HBUOPS30tCN7R+KP6iB5+w2jJFeNXMpqX+0uN6Ygguw=",
    "pom": "sha256-W7ihmK21l8MCBLTxwzb9s9KBZTZAPprTNJqyAAMuVEU="
   },
-  "org/apache/commons#commons-jexl3/3.7.0": {
-   "jar": "sha256-p+COwy2EZXHlUnHFR8ELfexqlESH3cKXlnCHkiGmP+U=",
-   "pom": "sha256-A8w8uxyXR33k319cb5ThDrB7aP7iChAHHzWJw30Cd/U="
+  "org/apache/commons#commons-jexl3/3.7.1": {
+   "jar": "sha256-o9SM/NTKGO/4bYX20f4kbMNoHSeUxsfgnOjeq7/AH7g=",
+   "pom": "sha256-LJTAzmnrYQR0WrbHh/jN3phE7KMoQibFoj/lADGcHZc="
   },
   "org/apache/commons#commons-lang3/3.20.0": {
    "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
    "pom": "sha256-fKg7JwnB56ngO1ds1BQiGQN5SJqAhm5UL4yLlVQRoqo="
   },
+  "org/apache/commons#commons-lang3/3.21.0": {
+   "jar": "sha256-oq8kfsTbbriUfhjiPgQz5IcafF0KQOH5Lkbt5Urh3v4=",
+   "pom": "sha256-lCCsPF77W8+ARVKnvsAKLYVxIJd/wSFR92BqZ7p6GE0="
+  },
   "org/apache/commons#commons-math3/3.6.1": {
    "jar": "sha256-HlbXsFjSi2Wr0la4RY44hbZ0wdWI+kPNfRy7nH7yswg=",
    "pom": "sha256-+tcjNup9fdBtoQMUTjdA21CPpLF9nFTXhHc37cJKfmA="
   },
-  "org/apache/commons#commons-parent/102": {
-   "pom": "sha256-Gjd1+ksmWRCUHKfwnGsN9LMPYeMB8D2+u/01xJynQK8="
-  },
   "org/apache/commons#commons-parent/103": {
    "pom": "sha256-B0B4FfPBRBoHjhbl3eLer2UqPb378uujtWPVYSEHlL8="
   },
+  "org/apache/commons#commons-parent/105": {
+   "pom": "sha256-MaaNqrtLNhRTeIuQRayHpq6HxwXlePrNmeTZ3bakgek="
+  },
   "org/apache/commons#commons-parent/22": {
    "pom": "sha256-+4xeVeMKet20/yEIWKDo0klO1nV7vhkBLamdUVhsPLs="
   },
@@ -1234,26 +1271,23 @@
    "jar": "sha256-bJs90UKgncRo4jrTmq1vdaDyuFElEERp8CblKkdORk8=",
    "pom": "sha256-PLrYSbNdrP5s7DGtraLGI8AmwyYRQbDSbux+OZxs1/o="
   },
-  "org/apache/httpcomponents/client5#httpclient5-parent/5.6.1": {
-   "pom": "sha256-iwYOagVFpBhk+yYODDi1pYJhz5EdkSnnxuj2EFgR/UQ="
+  "org/apache/httpcomponents/client5#httpclient5-parent/5.6.5": {
+   "pom": "sha256-qXzxTng9fAesWRlKMDN1LrbCKfX4yXD7N5GBLi/8/qI="
   },
-  "org/apache/httpcomponents/client5#httpclient5/5.6.1": {
-   "jar": "sha256-Hj2ERMPCd3LkudQqeQ8GszRajs5P0W0AmB8vJGDh53I=",
-   "pom": "sha256-ZNprKVCwkMApt79AOlzQ2cRzBM6Xo8yQurkcYdDYbLw="
+  "org/apache/httpcomponents/client5#httpclient5/5.6.5": {
+   "jar": "sha256-oQtVX3yFpyDRARoIbWedhUsVWBbN6RpAGYzJjCsIZ+g=",
+   "pom": "sha256-esYZPYkXp8bjEWbEC10wQvvmBg8bBeexubPsS1MYv9U="
   },
-  "org/apache/httpcomponents/core5#httpcore5-h2/5.4": {
-   "jar": "sha256-Lg9KzhXbLRYJwrBuymAS51gq/kqZrY0VBz9i3Y7bNGA=",
-   "pom": "sha256-GNM9GMNl0Oe/IlndT+uxN3dcBAhm9KQFcUNRuQNii6o="
+  "org/apache/httpcomponents/core5#httpcore5-h2/5.4.4": {
+   "jar": "sha256-mmFEGIn5siLOmVgZd8xUm038p6ydKEFYLB5Xox+mW0g=",
+   "pom": "sha256-GHl8NmlHCmAqWe3iivbMttK06RviZWZIPnEAt9xLxng="
   },
-  "org/apache/httpcomponents/core5#httpcore5-parent/5.4": {
-   "pom": "sha256-rjcqE/yM3kQTXmHtjdMLf6i30zy8QJQkZ6eUYz+6owY="
+  "org/apache/httpcomponents/core5#httpcore5-parent/5.4.4": {
+   "pom": "sha256-NQQA3G7Ugkbl/L9nuaSxz/6mbhpJk4R8C4FWfyP7VMo="
   },
-  "org/apache/httpcomponents/core5#httpcore5-parent/5.4.3": {
-   "pom": "sha256-KqDD9ps3nUm2lsxZePvhV3PsyQp7ORBteBDlVNBUd4s="
-  },
-  "org/apache/httpcomponents/core5#httpcore5/5.4.3": {
-   "jar": "sha256-GL+7q7R437Z/Ma6vQow4fzw99lRYLhMJ9wjuHzCGgwo=",
-   "pom": "sha256-pIPvmVmcxf4sYQWpHiqnrEbBw1e1Wb63bHBFMm3L09E="
+  "org/apache/httpcomponents/core5#httpcore5/5.4.4": {
+   "jar": "sha256-sI48OkQP7CAp6JmAE0x8eH3WeWRUZBrR6vuBR41+iws=",
+   "pom": "sha256-+b3RgaAsl5WLkT9ctHpFlfEZOpYq1JZKPQxW2WVzLao="
   },
   "org/apache/logging#logging-parent/11.3.0": {
    "pom": "sha256-pcmFtW/hxYQzOTtQkabznlufeFGN2PySE0aQWZtk19A="
@@ -1288,112 +1322,109 @@
   "org/apache/maven#maven-api/4.0.0-rc-5": {
    "pom": "sha256-YQwETwFZpuFcV57QV5QDJw+/ngDoPtsnaSaxz3f1rKk="
   },
+  "org/apache/maven#maven-artifact/3.10.0": {
+   "jar": "sha256-X5fVi1B81JiHzl9Q5BgyVz6iBOnPZwXJGHpRuK3ptUM=",
+   "pom": "sha256-gfGmHRtbI8RpUkNzjokpjCl3JhPSMCCzSBwd3CM3wno="
+  },
   "org/apache/maven#maven-artifact/3.6.3": {
    "jar": "sha256-YbINpOHj24N2MNCBCmp6Wsn7fqMbClVjgGKq1uR5wJw=",
    "pom": "sha256-R6YV+RqIhQOheFnK3L5uhkGXb4wIv5t7KsUIkQ8adHE="
   },
-  "org/apache/maven#maven-artifact/3.9.16": {
-   "jar": "sha256-VMwcHvky49SpAzUhEbQrTTw+2Oeh0N5ztiUwnZw60+g=",
-   "pom": "sha256-hdMTu7285n4Zmq20M24QDEChR4gRQupDaM3r6vwCuuw="
+  "org/apache/maven#maven-builder-support/3.10.0": {
+   "jar": "sha256-/5DWWekj0lBGQhO4n9RSvTWR1eQMhq0zw4n2iUs3lqA=",
+   "pom": "sha256-jfHJUarDM/hoOHC3WAOUKkvp4GDpDxN1P9H8mUWHUPw="
   },
   "org/apache/maven#maven-builder-support/3.6.3": {
    "jar": "sha256-MoUwjqJDqZZ3hUF69eIa4MCUCZsg37C34cPSEah6Xlk=",
    "pom": "sha256-lM+XCoYtZgEpT0g3tGeR2l65GA+ys6F9aCaq//x6dCk="
   },
-  "org/apache/maven#maven-builder-support/3.9.16": {
-   "jar": "sha256-ApcjhOrjSVgBVl/SeruEz9dajm0suxrgxVZ1LrwrHN4=",
-   "pom": "sha256-yDZq+IPu7A4v0T4UzYJFlpKEtuZt8TH3t8A9Jw9y9hM="
-  },
   "org/apache/maven#maven-impl-modules/4.0.0-rc-5": {
    "pom": "sha256-lzSkwzOHhsbmqv59tDdsrQufTt6mPZ78yOnybyBiXzU="
   },
+  "org/apache/maven#maven-model-builder/3.10.0": {
+   "jar": "sha256-WBo7lWMc/VR6AiHuF6lLPZpHiySoLAQmhKGJfBp/QW4=",
+   "pom": "sha256-GIy/ANRXhYn5wyZ4sUYn3j4OZk9EE3Lw9Vi6YDJ8GMY="
+  },
   "org/apache/maven#maven-model-builder/3.6.3": {
    "jar": "sha256-fZpQjtrogQVP22rVMKXgU6BomrExi/egmQFudYuDI7o=",
    "pom": "sha256-T44sox5l1Wvp2FhUSboLPsCqNdrfgNzLmmQ+eJREW6c="
   },
-  "org/apache/maven#maven-model-builder/3.9.16": {
-   "jar": "sha256-ACvobR9Ts29VmgeGA0oXWY1xCH8ZNfIFofnlHU3RJLM=",
-   "pom": "sha256-bipZ6t13skT+YPxgt+06my3ucE1EpPW6yk+dO+blPhA="
+  "org/apache/maven#maven-model/3.10.0": {
+   "jar": "sha256-qVjRUWj/uo/jouk2wbxDYEzPvEbRF9/A6tWOckut8I8=",
+   "pom": "sha256-CsaxhIa3th4uE18CHxxSrq6VieDLR129q+FswgHXUh0="
   },
   "org/apache/maven#maven-model/3.6.3": {
    "jar": "sha256-F87x9Y4UbvDX2elrO5LZih1v19KzKIulOOj/Hg2RYM8=",
    "pom": "sha256-fHIOjLA9KFxxzW4zTZyeWWBivdMQ7grRX1xHmpkxVPA="
   },
-  "org/apache/maven#maven-model/3.9.16": {
-   "jar": "sha256-9Z2GpQfCQb8Xu/BQBQ0bi5wNNNUBCn4jhsPKt8g7k94=",
-   "pom": "sha256-ZIg//P2R3arbQYF0AjaoI7/giA4MIPW+7nS8Mqk5FKc="
-  },
   "org/apache/maven#maven-parent/33": {
    "pom": "sha256-OFbj/NFpUC1fEv4kUmBOv2x8Al8VZWv6VY6pntKdc+o="
   },
   "org/apache/maven#maven-parent/45": {
    "pom": "sha256-lP6Gnrm0zp/OOZXQXqhrFoyF2Sf50XvrgUoZYMdtfm8="
   },
-  "org/apache/maven#maven-parent/48": {
-   "pom": "sha256-zJ7thLkKlsvDOu/syT+suaSflgrWeJCRYsV5NWz+Esk="
-  },
-  "org/apache/maven#maven-parent/49": {
-   "pom": "sha256-ypBiAe403gnnZjLF3sBKm4aO44zmjBNLdl/Rhx0dPu0="
+  "org/apache/maven#maven-parent/50": {
+   "pom": "sha256-z59c3dCUdA3riRLP4G3e2oH4vZFHeaqQN0iMJ9CP59o="
   },
-  "org/apache/maven#maven-repository-metadata/3.9.16": {
-   "jar": "sha256-vD3UE7iaFraV81pdBJa1jqJ4fDC3tgYsEw0k1tdkcg8=",
-   "pom": "sha256-HAGLvWzVE7Q99d1kyCV5sUxBTTX5ngagw4eLBa4HCRI="
+  "org/apache/maven#maven-repository-metadata/3.10.0": {
+   "jar": "sha256-UiCinIA5lfWlfWI4GEERdhujDU5fOVqwWcF8cIYn5Ng=",
+   "pom": "sha256-/Vu5AbTYiiQl6Q+1lzxuzcCQLtEh03pf909RaHWZqpM="
   },
-  "org/apache/maven#maven-resolver-provider/3.9.16": {
-   "jar": "sha256-cqLWqtNwjixwi2WbKSrpWHpNFw7Ij0hGYpAxhzAiERg=",
-   "pom": "sha256-M3I7ukX/KhWBvChAg2t9nJqiYq9nb09hIi4Xm1bqiBg="
+  "org/apache/maven#maven-resolver-provider/3.10.0": {
+   "jar": "sha256-k/jYNNJKiGYFSpVE+bCItjAOPdDuGWbb0o3RIqPZ1Pk=",
+   "pom": "sha256-QY+j0/PYQ46P2hAN/GkBDA9BoaA735Y+IghoMkPDWg8="
   },
   "org/apache/maven#maven-xml/4.0.0-rc-5": {
    "jar": "sha256-pLetPjQQ4P62Q467YjHI4CRJzQL89kUbrtggAIoQNWQ=",
    "pom": "sha256-pQMKSVjqpDsGfONgwpcxkL14uknuzOXq828ZaFPvyS8="
   },
+  "org/apache/maven#maven/3.10.0": {
+   "pom": "sha256-ZXge1fcIi5affT1494gyD6W24K0SPSILub1Hb+OZ+Xg="
+  },
   "org/apache/maven#maven/3.6.3": {
    "pom": "sha256-0thiRepmFJvBTS3XK7uWH5ZN1li4CaBXMlLAZTHu7BY="
   },
-  "org/apache/maven#maven/3.9.16": {
-   "pom": "sha256-WnYeMtPztdZacDRcq0oydzDB0gALuTW65ydtzI+oFzg="
-  },
   "org/apache/maven#maven/4.0.0-rc-5": {
    "pom": "sha256-hRSh6zmY8SItJFgJCcRXbVzw31PUBp27tMptNDE4AvU="
   },
-  "org/apache/maven/resolver#maven-resolver-api/2.0.22": {
-   "jar": "sha256-rD8dypHVCJqltKaC1BIUG8kLCjQlZhTj2ecAxjZVVRk=",
-   "pom": "sha256-h+h/4ac6GMlMDhfWm4M/QJjL5FDzlUdkmv0u+25ThuQ="
+  "org/apache/maven/resolver#maven-resolver-api/2.0.25": {
+   "jar": "sha256-rcKD/NxE+88cx7LV/KlVzFgHQMzrrbXXhRPEdn2D9Mo=",
+   "pom": "sha256-SkH5CPqAiNQQsxZVxmZd0dTW2T/QDrUu0JjER3o0XIw="
   },
-  "org/apache/maven/resolver#maven-resolver-connector-basic/2.0.22": {
-   "jar": "sha256-EXYF5vS8JN0ODpzzAsnZsj7j1u4otK9ugrWubgkDhQ4=",
-   "pom": "sha256-utMQDgSPbmQcUTxBZea405FryxUfycKHC2BqoMwjdEw="
+  "org/apache/maven/resolver#maven-resolver-connector-basic/2.0.25": {
+   "jar": "sha256-pmKOhwFhUZphp34bZkG598ZX7Lb1F0auYgYBmvpLWiE=",
+   "pom": "sha256-7VHqTs1UqL+6Yt1oPD1ON1bwzGlx2mjBHLC7fpXHsug="
   },
-  "org/apache/maven/resolver#maven-resolver-impl/2.0.22": {
-   "jar": "sha256-P+qIfJxAn73uo5IZ+6xyS2g7rRlifaIK31Qt1/U/+/8=",
-   "pom": "sha256-jTrjK/4UG0pBKFGu/qKXDJc4DzLQXYs0s/E9+gKQt1I="
+  "org/apache/maven/resolver#maven-resolver-impl/2.0.25": {
+   "jar": "sha256-i6tbC580afEHxnWu9tKPwwkmLohUeBgJeHsi9N0tfE4=",
+   "pom": "sha256-DHgi9tjOzMguRekvgJ4ki3jdTwzcP7VPN+4SfuGh7qk="
   },
-  "org/apache/maven/resolver#maven-resolver-named-locks/2.0.22": {
-   "jar": "sha256-h7E2kTx2IBTQuxjqgy5vg1GImGjIpFvGLiLUvKt3r2E=",
-   "pom": "sha256-GLjq4JsYLxs3xWFOvVdyhaxLdUKtqSMJOSyVH2uAytY="
+  "org/apache/maven/resolver#maven-resolver-named-locks/2.0.25": {
+   "jar": "sha256-rHzV7+VYq3p7HyyYB3uOEapG0ql1pFLYHfn9mNnOfjM=",
+   "pom": "sha256-b21lD1AVXA58UheO2uQY4XCbSEByEDTdAXRbmARkUyk="
   },
-  "org/apache/maven/resolver#maven-resolver-spi/2.0.22": {
-   "jar": "sha256-F6H3PvV19x6rhaFqebfE8T1fSKxnxHP52PqelOGOmu0=",
-   "pom": "sha256-RYiy4kEutDgn5qoKCS9ju8ub+Hiq1Q9jXfxH+wiiBq4="
+  "org/apache/maven/resolver#maven-resolver-spi/2.0.25": {
+   "jar": "sha256-kJ6x3wphj2yPM+NKpfLDW7ov25sE40tgjxZMViwic/M=",
+   "pom": "sha256-+ARJCIEO9qRJy8sbeOb2NVx6IF86WiKW7W8Ww3zQESw="
   },
-  "org/apache/maven/resolver#maven-resolver-supplier-mvn3/2.0.22": {
-   "jar": "sha256-8p9WHEqM0GWBHP+JpJlnUXW1oFuwW/bulq0UPOtF8Zk=",
-   "pom": "sha256-VOD+sIGz0mhN/1NuBFFbvk/ganRGY2ygl4zJ7q9yDSg="
+  "org/apache/maven/resolver#maven-resolver-supplier-mvn3/2.0.25": {
+   "jar": "sha256-FyKc1ygppAz5mYKYgw4DCJ1z7l8vA7/m/8kRldyY+78=",
+   "pom": "sha256-wXqvjOj7qTRWZqARbKJ93mYgg+emEZd2BkIarZvXsvI="
   },
-  "org/apache/maven/resolver#maven-resolver-transport-apache/2.0.22": {
-   "jar": "sha256-3lQacsDn/b5mxdz0WMG8s4iwp5Vbkj1Ridm6KtFKkGA=",
-   "pom": "sha256-3fD7ZIiNb56lCbH1IdJaZre33rOpj1wlKtcKWXqXbZQ="
+  "org/apache/maven/resolver#maven-resolver-transport-apache/2.0.25": {
+   "jar": "sha256-a1ZFSV7OqSw/2XWRujm29n7fcEVTetsmbyIQ+XEvP2M=",
+   "pom": "sha256-YxRyaVmMWuKJou4kHCcc9gUs6CrNRCzUHX3m3Yncrlw="
   },
-  "org/apache/maven/resolver#maven-resolver-transport-file/2.0.22": {
-   "jar": "sha256-iFYy1/4g4RuiWUvKzbpHVcP4Npi2Ki4YCmYoI14vCCU=",
-   "pom": "sha256-H0KpA6yre+PCPiUYYUaAPTyLahB7M8f2dkihnVuepnU="
+  "org/apache/maven/resolver#maven-resolver-transport-file/2.0.25": {
+   "jar": "sha256-UQ3elQ2/Q3+A/MycQ4mbbw8Qe5hB6PHTsi/C9ZzhZj8=",
+   "pom": "sha256-9Cq0iZ+Euf3Cu8A9kqtrl72liQWD8oRTYyhDaomVHvc="
   },
-  "org/apache/maven/resolver#maven-resolver-util/2.0.22": {
-   "jar": "sha256-8zMgUnAteQjQb7RgWgxDJ+vTAG0ARwVUchhxDfL5goo=",
-   "pom": "sha256-WpmDUuLHrMy/0UE5ry23ctQLJ2SIHtusut+UzQ1PtFc="
+  "org/apache/maven/resolver#maven-resolver-util/2.0.25": {
+   "jar": "sha256-vtczhkaJrUg0quLUaXaY5ZbFvpD2c2KZz8p520IWY/s=",
+   "pom": "sha256-etl6Ou8/1FsDq7wFStrPB+iWYoUJjz1g2iFdiSq/91c="
   },
-  "org/apache/maven/resolver#maven-resolver/2.0.22": {
-   "pom": "sha256-d5W73hjRSj0JcdgkJ6b061WoMw5Tfp3LKi5mowFaa8Y="
+  "org/apache/maven/resolver#maven-resolver/2.0.25": {
+   "pom": "sha256-4F3/Uklyde2MlKfy9iDdsp1TuVXwfIVruV4DJ/IXb5Y="
   },
   "org/apache/tika#tika-core/2.9.4": {
    "jar": "sha256-zFqrEp3XAZDpJ0Cul2BcC1Vj341rZrGvl7jFn1iKL9Q=",
@@ -1435,22 +1466,34 @@
    "module": "sha256-iKuIhKXnQS6Y8JHBRu7BRNeej4yVjzgLwtTNDwrUaGk=",
    "pom": "sha256-8O7pMr+yRrDfvrwIkmE2TGA9ut6tGPxV/WNCwXxW80w="
   },
-  "org/bouncycastle#bcpg-jdk18on/1.85": {
-   "jar": "sha256-OUJjZ9wkffqumxJTRXo5KYtrmmwoo5uQi8qCnjFTI90=",
-   "pom": "sha256-S1A2x8+aDVLdcuSW82GxYM1bi6APD4QjjqUvQnL2eGU="
+  "org/bouncycastle#bcpg-jdk18on/1.86": {
+   "jar": "sha256-ilLqRbIGP21BuMqUQJ8lWh9GBJIvdFHBinz9Ojxbhas=",
+   "pom": "sha256-09XdMVEDjZTgv91ZMNpJYbnX4wkyIpzO0LW/RSJGvXI="
   },
   "org/bouncycastle#bcpkix-jdk18on/1.85": {
    "jar": "sha256-yfgrLU6ZxLvfzPaE5SzAbqBqC1Z7/Q0I+cWj9BcFWZY=",
    "pom": "sha256-mwUrDLhct9i7CVavzHTzHIFPHGfgNJjhynT4/oYR2Vc="
   },
+  "org/bouncycastle#bcpkix-jdk18on/1.86": {
+   "jar": "sha256-jYtBpLFJva6NMx8FmleIcJVNHj/yn4Jpqes+4Zp+Tvc=",
+   "pom": "sha256-RJiYRPsXs56wjqvq+B4f0WrFDJlNXAIRn4kSIMOsWHg="
+  },
   "org/bouncycastle#bcprov-jdk18on/1.85": {
    "jar": "sha256-IK8mv2Bgu4AFzCOJkWgSweDpmNxI0s7XExuJRhtUz/c=",
    "pom": "sha256-pI6XjWskwYPEgy9cSdccH4QVa5nG+ppBCq+zc6JUvnw="
   },
+  "org/bouncycastle#bcprov-jdk18on/1.86": {
+   "jar": "sha256-KvGQswDLsLNeJIzPX0oGtgcgMK6z2nqY7HOr5bTLNx8=",
+   "pom": "sha256-lwtwy3WhhGObb7m6PEZaympOGl8//01lzoV0sv157zg="
+  },
   "org/bouncycastle#bcutil-jdk18on/1.85": {
    "jar": "sha256-WQ9V7V1oUpI5iYpKXE9zC2439F0c+j++UfhIWr4yxC0=",
    "pom": "sha256-nxx5oSp8A9eIYOBXUNzEToVeICBcevfP+/KaaUSNheo="
   },
+  "org/bouncycastle#bcutil-jdk18on/1.86": {
+   "jar": "sha256-HCaOFfeFqvseRnDY1uX4VvaUdelsFi2tzR/5s1DpE58=",
+   "pom": "sha256-Igmz5dHrK7PFk7gkwbjxQrBd6o6d90ALDzPyuRoHQfo="
+  },
   "org/checkerframework#checker-qual/3.12.0": {
    "jar": "sha256-/xB4WsKjV+xd6cKTy5gqLLtgXAMJ6kzBy5ubxtvn88s=",
    "module": "sha256-0EeUnBuBCRwsORN3H6wvMqL6VJuj1dVIzIwLbfpJN3c=",
@@ -1460,17 +1503,17 @@
    "jar": "sha256-4AOAJQFXRjf3q9xOg+bVCaMen/gl0S2m0eQZrPlohwU=",
    "pom": "sha256-nrVRwMo+wTVPELvFoDeomAnU4yusn1WkQx5L4OuPDY8="
   },
-  "org/codehaus/plexus#plexus-interpolation/1.29": {
-   "jar": "sha256-CI1ETbzt+zhGMNhoZpfs48QB1vM8j4s6pyWeocaZaHg=",
-   "pom": "sha256-zg1WNCl7seBl3d/ciipWdXF8COj0eD7c9YFUNxFRaTg="
+  "org/codehaus/plexus#plexus-interpolation/1.30.0": {
+   "jar": "sha256-RXMHJn9tLqJYL1RJ35NQuGco9GwjzNSGNBCHrORz6aE=",
+   "pom": "sha256-wm4lcKAs0o/PRQqqmxpRet2DYrtMbJk2qh40jM+gs1o="
   },
   "org/codehaus/plexus#plexus-utils/3.2.1": {
    "jar": "sha256-jQe0l7uN6xZ+5TKcrofvIEODO/UuTxWlqTec7ER6Wys=",
    "pom": "sha256-elABq4gQW083xPqzti2XcxYpChP4sUxmhPJfKjLv3vE="
   },
-  "org/codehaus/plexus#plexus-utils/3.6.1": {
-   "jar": "sha256-BaY+/9Z+LWudYQzILivXRzKJ00gC5XpSmygRDyivVnk=",
-   "pom": "sha256-yDlzc3ga9kCnbF2ojxZ0KTtPyaI5HQdo7j/HkYg7BA0="
+  "org/codehaus/plexus#plexus-utils/3.6.2": {
+   "jar": "sha256-fCzfi0oCou4/BRS410rV624jZe6wc6XKvW8tYdj4cd8=",
+   "pom": "sha256-XuJrnwUpA4gC/BwgWlzlW+Xv8kevCl5bVc+DFlLBc+0="
   },
   "org/codehaus/plexus#plexus-utils/4.0.3": {
    "jar": "sha256-Qh/27RRsU6nU6q3o9im1KxKvcYcQHxvQbCxk6QQBnzw=",
@@ -1480,12 +1523,12 @@
    "jar": "sha256-4JsfzEbadEoOTavnA/KHzhM7Yx6pXG4aioLrrSsaKBU=",
    "pom": "sha256-z4hxHMW/kIkzRxDnJ2FglUB88EuWg3Vnfg3aqYqlfg0="
   },
-  "org/codehaus/plexus#plexus/24": {
-   "pom": "sha256-iaG8eeRsNasQi34hW7LFwhX/jzrxrjz++C2aKzOwbFE="
-  },
   "org/codehaus/plexus#plexus/25": {
    "pom": "sha256-+qeUfCAglnrQySslnun6Nh0F6QzQNtF8NwmLse2uo6M="
   },
+  "org/codehaus/plexus#plexus/27": {
+   "pom": "sha256-28fYDXnTdg/td3vqnkGxwKNwRC6o7Pkw0EpqViDTa24="
+  },
   "org/codehaus/plexus#plexus/5.1": {
    "pom": "sha256-o0PkT/V5au0OpgvhFFTJNc4gqxxfFkrMjaV0SC3Lx+k="
   },
@@ -1527,8 +1570,8 @@
   "org/eclipse/ee4j#project/2.0.4": {
    "pom": "sha256-XO/uYuq5SfLTEapN1boARkYmDF3j39fIsx4mIg01dPk="
   },
-  "org/eclipse/jetty#jetty-bom/12.1.12": {
-   "pom": "sha256-IiSyUXxabbm9WRQdKPSUF5uJuxZ7Cu/aPA2f7Xza5MM="
+  "org/eclipse/jetty#jetty-bom/12.1.14": {
+   "pom": "sha256-ErjQh4p+r9nx3npQ7S50KIHDIKkKlwVG4+Z7Jp3QP08="
   },
   "org/eclipse/jetty#jetty-bom/9.4.57.v20241219": {
    "pom": "sha256-+tJov0t7m/0ZBcUQhu4gN8TjhTcfjErSWLN+uqn5Wss="
@@ -1536,34 +1579,34 @@
   "org/eclipse/jgit#org.eclipse.jgit-parent/5.13.5.202508271544-r": {
    "pom": "sha256-GNUj6cdVC2R4EbdYjacO2krRr/DioIx3cDa9eTDNzM8="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.7.1.202607240634-r": {
-   "pom": "sha256-O/RKKe9ukBmDx7MfGQkaaEumdP6n1a3V3zF9DvoJxoc="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.8.0.202609011348-r": {
+   "pom": "sha256-ysVspgJQZtG1GH+DT3Xn5zqV0wy00FQyzwnlErd2feA="
   },
   "org/eclipse/jgit#org.eclipse.jgit/5.13.5.202508271544-r": {
    "jar": "sha256-Yc42OxD4HpfKKVQ2ig9t25nWIIoM8LrmImAb+AL03Wc=",
    "pom": "sha256-gU1+WzfzmLIEBFo8yibyHLkG+aTSJd81mIZvB/9mGFM="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/7.7.1.202607240634-r": {
-   "jar": "sha256-WRq8yElVpq0zY+yQS9p5zxRCdwbvtOBv/re8NgFQOYA=",
-   "pom": "sha256-4c9HhuyN3iB/5lh/QQ8lwsaHe+Oh3TCZ02dC3qgQUWs="
+  "org/eclipse/jgit#org.eclipse.jgit/7.8.0.202609011348-r": {
+   "jar": "sha256-zGOXb5LoBY0FpUPzIKYjeszy8Xt0WrIJRvJGrAtU39Y=",
+   "pom": "sha256-COjUghQksHuzaUZnAAs7LO7owNilQsvOyFMlz/QYkbs="
   },
-  "org/eclipse/platform#org.eclipse.osgi/3.24.200": {
-   "jar": "sha256-v+g/zR+gNOuamGs8tuXisY27rLZ+q9qtLaMoBOzYxlo=",
-   "pom": "sha256-sMVs+qxqcAh+RUJXzABLfTb7uYk9vu5N64fGISWGERY="
+  "org/eclipse/platform#org.eclipse.osgi/3.24.300": {
+   "jar": "sha256-SncKpKeN9lOvhxBzyLTd1WiEiV9fxx0QxAtCiax8i58=",
+   "pom": "sha256-1veLGCOq+Buu5rHOTqA+7KYUwfVMxe5gkiRm6sX9VaA="
   },
   "org/eclipse/sisu#org.eclipse.sisu.inject/0.3.4": {
    "jar": "sha256-jA5qp/NVkwFvLF54tgS1fwI82so1Yf4v428rXbuuHRY=",
    "pom": "sha256-Saxifhz6hg4RT2WHMX+Jl6dwBqnnpJhpoZX+4yuyiRM="
   },
-  "org/eclipse/sisu#org.eclipse.sisu.inject/1.0.0": {
-   "jar": "sha256-OrjXv+aPO27JXBoKR+Yo7byddukGNMsKC6Eh+7EbjkI=",
-   "pom": "sha256-6g+5Pa/sit3iGM4qEfD4Tr7CuCLB2b6LLtnNYe1lTPM="
+  "org/eclipse/sisu#org.eclipse.sisu.inject/1.1.0": {
+   "jar": "sha256-8+3qURnJG+SW4/9VlI+hbInNus+cLnS9yfr9oaP6uiA=",
+   "pom": "sha256-Xg4YRAMn2Ewf0EzHoeFggMFnWMsLOjvSXBOUZ2iauCU="
   },
   "org/eclipse/sisu#sisu-inject/0.3.4": {
    "pom": "sha256-ErEHZrVDwsNqCFMQPlobyTANGqOUBnyJ2Oa+XfIUykw="
   },
-  "org/eclipse/sisu#sisu-inject/1.0.0": {
-   "pom": "sha256-mGVqqaSEEHisfv3irn/aqHckwfUEr+p6QVGs0+0Gb8I="
+  "org/eclipse/sisu#sisu-inject/1.1.0": {
+   "pom": "sha256-E3owTy583b1ceHJuLEw30uL4pvYzVxrXwLOSEeq2w+U="
   },
   "org/glassfish/jaxb#jaxb-bom-ext/4.0.9": {
    "pom": "sha256-8bl82lzgJEeipa5UjKBWLAmnG5EIPAKiYNvyNqxmNJA="
@@ -1734,201 +1777,201 @@
    "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
    "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
   },
-  "org/jreleaser#jreleaser-artifactory-java-sdk/1.26.0": {
-   "jar": "sha256-zne0VOUPDJG2C3Io5gsXxxB+HvGIsKf9WuasYPMNe5o=",
-   "pom": "sha256-BsTLDtNZ/x2aW/MNIwhnIIxG+fh9i4kqUl50E81GllE="
+  "org/jreleaser#jreleaser-artifactory-java-sdk/1.27.0": {
+   "jar": "sha256-QtsuGQe4NbyoIJ7enZOciptTmOt/I5APw5MytC9d5ck=",
+   "pom": "sha256-m6yu/y1dllNcjuYpok3CdYTt2la6WAEQ93iCefGsU0Q="
   },
-  "org/jreleaser#jreleaser-azure-java-sdk/1.26.0": {
-   "jar": "sha256-esnwjV1DntJKmaeXHVjBFTxYEWuo8vaZKEoHRSCPYXQ=",
-   "pom": "sha256-gnISBC0+rapQRK0bPRdYkxVfgWaAWxLh9Tuv/vhGxBs="
+  "org/jreleaser#jreleaser-azure-java-sdk/1.27.0": {
+   "jar": "sha256-jc2JCGxbLmpAvTnU7o4D8JbeOycQ5I8lu1HxjIZzoCo=",
+   "pom": "sha256-df/5itfTT4KrHz1eM4pYPP9PIGf5KwKDiEcW7NpDo7Q="
   },
-  "org/jreleaser#jreleaser-bluesky-java-sdk/1.26.0": {
-   "jar": "sha256-VrSpcAJ4sYSKois+Z4Gnq+8Tx//2j/z39M58H7u406s=",
-   "pom": "sha256-DRGJ+4XIyP7vt3WO5vay2p2c8Ay/gMCMeTnXdTYh99k="
+  "org/jreleaser#jreleaser-bluesky-java-sdk/1.27.0": {
+   "jar": "sha256-hgByQJebN2Zl2QL4RvBr/+XTWD5JO2nQbGN4oQr+0Nc=",
+   "pom": "sha256-lEM6X5rIo5SbtyVlA5J2UiacsqZx7pYSIqRxZMboyX8="
   },
-  "org/jreleaser#jreleaser-codeberg-java-sdk/1.26.0": {
-   "jar": "sha256-6m+gE3cnXgDL8AeN1iJvBlJcthVi/uZ25AcjsxH2d3w=",
-   "pom": "sha256-BxtPCzj0/xYk6OC6MXMiVGFpq8N5wTqP35fBSqgabLM="
+  "org/jreleaser#jreleaser-codeberg-java-sdk/1.27.0": {
+   "jar": "sha256-8OTvnfhUr+Ax1HoKtA//KE7E1PO3/vxa2v/G3Rhvb3w=",
+   "pom": "sha256-1rHTUs1k8sVin/O8un+ot7ZAEOXjkXC6jemfqznVzxc="
   },
-  "org/jreleaser#jreleaser-command-java-sdk/1.26.0": {
-   "jar": "sha256-bQ7PjM2ODvPCLR9/RKq004hJifR0rZzf34J9rDHBLlc=",
-   "pom": "sha256-ZqAbgKDszdDmlGUy2TQNtwXog99AExtUAx3ZTIqIZZw="
+  "org/jreleaser#jreleaser-command-java-sdk/1.27.0": {
+   "jar": "sha256-QDkJZOniOzrL6AlHmG+SekzWws3P//OdrSAILGXrrtE=",
+   "pom": "sha256-IlETNkWiM74/lzgiOQ/rMSx/1KeVgoEcYv+vCZF8Kb4="
   },
-  "org/jreleaser#jreleaser-config-json/1.26.0": {
-   "jar": "sha256-huGkykuzf3MBM0KHKCkwn5fD7X76gXckgagmyZUM0Zs=",
-   "pom": "sha256-qQq4uu2zF/QxEoB1vRyWez7JopfvnHwymZGn5J0L6pw="
+  "org/jreleaser#jreleaser-config-json/1.27.0": {
+   "jar": "sha256-1Fsni7ti3ktXgI0nmrKBmvoAvceFwS9hPD9PLa3QEuk=",
+   "pom": "sha256-wQ7UEntj5pknbbDMZJYw2z2unBI4l3jsgWExzhgQ80Q="
   },
-  "org/jreleaser#jreleaser-config-toml/1.26.0": {
-   "jar": "sha256-MBjn/ldWb3IdDfRfGH7fJ02abXxa++JQMEHOStpNSrs=",
-   "pom": "sha256-AnP2DBJlWg/Ccy1pNImr9TzA1reHRMoSdNeW4M/1EAU="
+  "org/jreleaser#jreleaser-config-toml/1.27.0": {
+   "jar": "sha256-VXQUoJxOMOfZHAwFNsfNmY9AUDAVbS5Gfsos354swoc=",
+   "pom": "sha256-hKhvIApENGSSMs4HV/DSPPgzYm19F1rMW/5xiSgHL/c="
   },
-  "org/jreleaser#jreleaser-config-yaml/1.26.0": {
-   "jar": "sha256-hGSEfIzknxsDgJtsyGCM3mz1gl3BMJas1lp27bVYS7Y=",
-   "pom": "sha256-5+XkNg613MzJIbZJ+yW6ggN2Q3AiaW/TTIXj6EICNnE="
+  "org/jreleaser#jreleaser-config-yaml/1.27.0": {
+   "jar": "sha256-R8uChejGI0rnALJhx8x/JlRJPNrXMGtI4Cu0WWKvqPA=",
+   "pom": "sha256-yiuUqIuhe9oJ3uWIBPjCzjWr3+89D1w96frHHOngdEs="
   },
-  "org/jreleaser#jreleaser-discord-java-sdk/1.26.0": {
-   "jar": "sha256-i9guMV3wSqrwLiUa+mY4pXt1tr1ipYTaw4hJEvjKy2o=",
-   "pom": "sha256-QQwKXNwYn/M85VGTfatSDG30x20exsj1B8PSAtmF5sI="
+  "org/jreleaser#jreleaser-discord-java-sdk/1.27.0": {
+   "jar": "sha256-7SNse9B0FBfZ8OK/7+wT82+at6cMR1z4+42Col2aaUI=",
+   "pom": "sha256-Q0dQk8sOdI3f8PWXlYa2bDdgGRt+dHRl7TUo+MgbIx0="
   },
-  "org/jreleaser#jreleaser-discourse-java-sdk/1.26.0": {
-   "jar": "sha256-KRC6poICa5jEspGl05kFlnSwCu6x6kWianHYW8n6x+o=",
-   "pom": "sha256-LvPU6xnn5C9FgbMpT4Q/g68UKxxxcAHjayMD3WJP9Tc="
+  "org/jreleaser#jreleaser-discourse-java-sdk/1.27.0": {
+   "jar": "sha256-50NrryYhcupY4R17OTPxFCgqd0BnOdm8VwIXnDfkwXQ=",
+   "pom": "sha256-NMBPlH6+imAFZcko6Dc4bgNaPkMIJ9bWLZzFnjiwF1Y="
   },
-  "org/jreleaser#jreleaser-engine/1.26.0": {
-   "jar": "sha256-dCMLzjBf2ASXAXmsvWD0sHrHMcsDdhp3nCkYK71w3Pc=",
-   "pom": "sha256-vAI+Ywu1XpbRsOg2lnCkGPCP3t8MMsF45lP53FLujCA="
+  "org/jreleaser#jreleaser-engine/1.27.0": {
+   "jar": "sha256-kKwUXkSTLcVtlsE5csZyiYUiycxAoPAbK3pj58tp2/8=",
+   "pom": "sha256-ju3EHn5W8FnDUV8QnT0ibd/B9ozg86fVxq6gy2mxnNM="
   },
-  "org/jreleaser#jreleaser-forgejo-java-sdk/1.26.0": {
-   "jar": "sha256-TRNLS+czODC3gYNBKULFxMhYzwH+8Zi4/B1tlIx7kXU=",
-   "pom": "sha256-pVz6Mo7Q4QTvXnXctOv3tSnzuDQJ+LusWZpFRvmem/A="
+  "org/jreleaser#jreleaser-forgejo-java-sdk/1.27.0": {
+   "jar": "sha256-7zCyWTrrt8LL/A70/MPBh9jy0Ad3Ti5kQtAJnOW8LC4=",
+   "pom": "sha256-NZ0jFkVXhE9mOI772ASHxIj+skL/aomzjrKYRSDUq4E="
   },
-  "org/jreleaser#jreleaser-ftp-java-sdk/1.26.0": {
-   "jar": "sha256-oz/W7kzFCc3UjQYuE2hOSs8OqlkXr76KkPmIhF4vruQ=",
-   "pom": "sha256-341AzFj151gko1r41M4TOJHf0T5KJQx1s70YqNeXeg4="
+  "org/jreleaser#jreleaser-ftp-java-sdk/1.27.0": {
+   "jar": "sha256-1YcPDmk3Npk9WK7QLaXVFsyCTFOmP0MLS/WGNHI4CFI=",
+   "pom": "sha256-oookxl+8vtnBbMLVPK+Nev+GmBS9aPsRrZTzjOH0x0g="
   },
-  "org/jreleaser#jreleaser-genericgit-java-sdk/1.26.0": {
-   "jar": "sha256-Hzpa4b3eXSfoN6D7VJC/hHnOcERuYellu42MROIDdHw=",
-   "pom": "sha256-X/xdw/OpdFidmzkr+hqpRiLFcyCocgsPEkxU8LPCQAY="
+  "org/jreleaser#jreleaser-genericgit-java-sdk/1.27.0": {
+   "jar": "sha256-O1syeDo2qmMZHGRT/0dl3kSs2g/RmBw/yGC7saVgnQI=",
+   "pom": "sha256-gPDkkbTDtMgf6/1VaYU5mAiQTmDmtGYOesFlvGBWs1o="
   },
-  "org/jreleaser#jreleaser-git-java-sdk/1.26.0": {
-   "jar": "sha256-ff5AXrxmMPeVxd/ODZubA0n5fGYJbmepOEfnlI/z8RI=",
-   "pom": "sha256-KT9GnGVG9SjGSlfS0qKT87Vf4wa0wajhzJRwlRvsT/8="
+  "org/jreleaser#jreleaser-git-java-sdk/1.27.0": {
+   "jar": "sha256-JLq5vRu5bq23nHdScciRGoTLlUrWqZbZe821MWuIUrY=",
+   "pom": "sha256-n6KpkPQZyJWUnxCsYDiFHZ9azETLXi9jqdLwGy0MlYo="
   },
-  "org/jreleaser#jreleaser-gitea-java-sdk/1.26.0": {
-   "jar": "sha256-D7/k2095X0PRYwT4TqqPRUFScXRgzD0fb3lcLVvdtr4=",
-   "pom": "sha256-WK8GK4UQIs24FllHpF5COMFssphhFw1Rj8oGxJ+s9Cc="
+  "org/jreleaser#jreleaser-gitea-java-sdk/1.27.0": {
+   "jar": "sha256-M1vEAGvqD0/MyUtK6HRQmyZ+UI3YH+QHeZHJ0i2nxfU=",
+   "pom": "sha256-tHHbxHy8YQVb55bmlhOszP9RU1EKk1C8ENVvUvoC6s0="
   },
-  "org/jreleaser#jreleaser-github-java-sdk/1.26.0": {
-   "jar": "sha256-h80QCIThEWMpcVnrJL+Su2mqKznfOKloYKqWzX0N7YU=",
-   "pom": "sha256-Y4P3g1xWTnNQTasjk1VEIez1HfUvSbHwGiWJNSOp03M="
+  "org/jreleaser#jreleaser-github-java-sdk/1.27.0": {
+   "jar": "sha256-dR5IuecGzIJbcXLo1i9FcEqlleHh1yCCS3YMPKLdSrY=",
+   "pom": "sha256-pz7b2TcXT0/hQ3wIvis1uh4UjOVo6gnN1YsvvvuZQuE="
   },
-  "org/jreleaser#jreleaser-gitlab-java-sdk/1.26.0": {
-   "jar": "sha256-lMR7qPygWAh+Yyn8XXp7MOCvfFzlbaPBhnEAXg82CaM=",
-   "pom": "sha256-FLDPvaS7WV7FsehXnZbWMofSFUEC3aY9X5Era+k4C48="
+  "org/jreleaser#jreleaser-gitlab-java-sdk/1.27.0": {
+   "jar": "sha256-Ilq/+TS5FR4MDLQVdaBkut1ztqWv51dVYn/qNxq2xAI=",
+   "pom": "sha256-E+qoEGtilnCkoaIeKCPoui6XJ0kEoczdjqQz8mYkqfI="
   },
-  "org/jreleaser#jreleaser-gitter-java-sdk/1.26.0": {
-   "jar": "sha256-feMj7PcwHJGuoaN2xvgks/2uruZmZpDJdNu84ezGrvs=",
-   "pom": "sha256-N1oqCNtStKwcfmFqXKac+zOj0OSOr0oe2spdAAUpxJ8="
+  "org/jreleaser#jreleaser-gitter-java-sdk/1.27.0": {
+   "jar": "sha256-gaJrtDSBbIuYSxafVLxgpNkyV+SJiIkZVrSGa2CHenU=",
+   "pom": "sha256-Qpz0bcfuo0LcgYK5qg2iZlT8OE6wNEs7geMCi+8qr2w="
   },
-  "org/jreleaser#jreleaser-google-chat-java-sdk/1.26.0": {
-   "jar": "sha256-UU4EZrPYf0OfkLC6welUG/0ZzCDBwlB1sijOxSpwcKY=",
-   "pom": "sha256-Baqu3rCpUlEMChAnanyNPyYU3SuWTycxGvCaMaSoph4="
+  "org/jreleaser#jreleaser-google-chat-java-sdk/1.27.0": {
+   "jar": "sha256-xFY/uuJ4sJzwiRZXpAP2NMyTreFKM/zjiiruRkn34CQ=",
+   "pom": "sha256-lTM7woGyd/W6CmEorA4HUqFPU26TGknx1zozPfAxqwY="
   },
-  "org/jreleaser#jreleaser-http-java-sdk/1.26.0": {
-   "jar": "sha256-D/+0256rRpjOeYJJVD+igQ65A8Vvdh3HnnWVqdOsahg=",
-   "pom": "sha256-MxtoTjwEl2sU1YzTbazY+bxcOG62MDa/GPqVPshp0eI="
+  "org/jreleaser#jreleaser-http-java-sdk/1.27.0": {
+   "jar": "sha256-PwR5jl4E0OPjwmTl0wbmpdEMOeUjZrNNug94HT85sSs=",
+   "pom": "sha256-lSUXhPQQvk/NBJTEzMeUjh54FwMRo3GNB3WMLD/Tk14="
   },
-  "org/jreleaser#jreleaser-java-sdk-commons/1.26.0": {
-   "jar": "sha256-0Jrmt6s85EZEBosxc2bkoPVRtmPSXShx/qL6SRhJNxo=",
-   "pom": "sha256-zH0lo8SmY39MmetQ3JDLnCWjayhJj+m56B0yxFxrYtQ="
+  "org/jreleaser#jreleaser-java-sdk-commons/1.27.0": {
+   "jar": "sha256-pMg6Gr5ZTZSJwMytzJXLA8nathKvC0HchU+0x6BE6qA=",
+   "pom": "sha256-+I+sg01087V35lby4KQTyke5zN4z0tKn5fIBBiWBQsk="
   },
-  "org/jreleaser#jreleaser-linkedin-java-sdk/1.26.0": {
-   "jar": "sha256-F5hJ/NjChzMFaM93+Gr+Qz8uSTIs8ffurOVW+5EQrZE=",
-   "pom": "sha256-/P4n0PEZDSU9b8T4ZdtZMaNDDDY/LsIm6ua2CvMR9QI="
+  "org/jreleaser#jreleaser-linkedin-java-sdk/1.27.0": {
+   "jar": "sha256-JzeN8+ser1JaKPaqXwkUqsjxA2xfIHSWZF8jT+oOvNQ=",
+   "pom": "sha256-WxkR67qV3P1+fO/9/HGxADlay4/dkx4iV1BXK26wjn4="
   },
-  "org/jreleaser#jreleaser-logger-api/1.26.0": {
-   "jar": "sha256-DLJhA1O+5CrXdV2Q5R3M05Sz5tWO30GwgFrxojsFy94=",
-   "pom": "sha256-h23k6VzFbB95zVErQ80f1iVhvBCDDgL0ExWezLABETo="
+  "org/jreleaser#jreleaser-logger-api/1.27.0": {
+   "jar": "sha256-FD6MSh1jnHu2u8QUO96CxBq1ZsSbeNJJeYeC0NhaGDI=",
+   "pom": "sha256-JJExKMxrZ3xllOan/uFsL5D4QLxLdDkUx9Jxqkul89I="
   },
-  "org/jreleaser#jreleaser-mastodon-java-sdk/1.26.0": {
-   "jar": "sha256-/3yEHREYZ2w+HIOThYO0HrSzK5966Pm0tJjHeKBw4ck=",
-   "pom": "sha256-/ECHxmzJb3QYkVo+8L5DA7AEChvtigNUzuFgiALH7CE="
+  "org/jreleaser#jreleaser-mastodon-java-sdk/1.27.0": {
+   "jar": "sha256-r0K9TiTipjeSJsrbG9S6ZrgS6/iyFuCknTYKmtNiRlw=",
+   "pom": "sha256-FTeM4PFSKF/MN7ZkYLFZ8DlfhNmZ9EzEmNONPypbU2U="
   },
-  "org/jreleaser#jreleaser-mattermost-java-sdk/1.26.0": {
-   "jar": "sha256-Z7a3Ch42REnjHjz81oWB8eD5syDVl/QOas0+Tz8ugtk=",
-   "pom": "sha256-VLBzmPTi9mWMG2V1Che+/R2FMuSHBuiF4VDGBFEbcWM="
+  "org/jreleaser#jreleaser-mattermost-java-sdk/1.27.0": {
+   "jar": "sha256-0OcH1zCFk5jkXWo5pb3ypxCvS1JTjJshuDtPIJz7AII=",
+   "pom": "sha256-g2Cpe90Gu2AAMHT5+LGaa++rhkaNjwe+n3riIcfK+Ho="
   },
-  "org/jreleaser#jreleaser-mavencentral-java-sdk/1.26.0": {
-   "jar": "sha256-Z7QCv01REJ731ghbmYu9AXRd0qwQwhcqKISoh278vCM=",
-   "pom": "sha256-ITJol8G2bR39C0F+s+fUagtEfEQLuDhtjoK5kpcvXmk="
+  "org/jreleaser#jreleaser-mavencentral-java-sdk/1.27.0": {
+   "jar": "sha256-EQq+ZhcNJTcp66xAPnUVQZC9j50y5cge8INSjyV/JuY=",
+   "pom": "sha256-EG07OvewDOBuyh70L/IykHm+qMyJz3nus4PwU1DQLL0="
   },
-  "org/jreleaser#jreleaser-model-api/1.26.0": {
-   "jar": "sha256-0pzBvqiVR9CqzsC6H4FbJL3hWC7Qb5o+TC6I+fMmMXo=",
-   "pom": "sha256-XijY6dI2VI7cTGpXtEvVEPNkgHfUB2u7mBYE9wq50fQ="
+  "org/jreleaser#jreleaser-model-api/1.27.0": {
+   "jar": "sha256-zdv8bcX1ijGrt5DoNwoej61dlnH1WJDqMg3xNJI8lso=",
+   "pom": "sha256-IjkpwYCyefkSqILkUd3VYWDkuFdX4ld5izofanPOqqs="
   },
-  "org/jreleaser#jreleaser-model-impl/1.26.0": {
-   "jar": "sha256-jdyZAOmGsuFhHUuY3/yXnfqyV241R6V6fPBTZtpb2aw=",
-   "pom": "sha256-I2b9T4lsdheRa+cROtBhDu+cExdIkdsWHEXQJoM+gEU="
+  "org/jreleaser#jreleaser-model-impl/1.27.0": {
+   "jar": "sha256-lQaE4tGq6fbsHfknIG/ynVK0TFhd9Q4SRvKajqPtW6A=",
+   "pom": "sha256-4AR9LLumg4g0jDweSgmXqCd1a4UiGC+Slfkf1n27hd4="
   },
-  "org/jreleaser#jreleaser-nexus2-java-sdk/1.26.0": {
-   "jar": "sha256-HO7iYz/Iul6jyAgtt1gYDUZXLcmV6AYFa0RH16RBXVQ=",
-   "pom": "sha256-3O3p8q5JVZTAb5YRoy6U89v95r+oJzoSQzXnRHbwriw="
+  "org/jreleaser#jreleaser-nexus2-java-sdk/1.27.0": {
+   "jar": "sha256-glvqVFoG1S7RI1D2o1sAJ0qUr5rp3QjOi5tBTxN8lS8=",
+   "pom": "sha256-mmbD+xhEy3GkxJWRlcVQU42kr3MOkdxu9tW1WlOMfa8="
   },
-  "org/jreleaser#jreleaser-nexus3-java-sdk/1.26.0": {
-   "jar": "sha256-MpE1ajr+YgzeywkVJ/N0Cq/d4uiH0ASUCc+foiEZSbQ=",
-   "pom": "sha256-A9RgBXBts74WAl884x/yvPKUSI1M3QWv6nX8nOEvxYI="
+  "org/jreleaser#jreleaser-nexus3-java-sdk/1.27.0": {
+   "jar": "sha256-U/uuI1+/Y8PIQhWDo+EEp8HyqVvH6W4p7/HAVHPTKq4=",
+   "pom": "sha256-FnST+1L/liHGzy6INbHxNx0DgsfWdndYhTKH0pffL3M="
   },
-  "org/jreleaser#jreleaser-opencollective-java-sdk/1.26.0": {
-   "jar": "sha256-ZprMfBe2G8UrA4ypNPT+RvTYwwNNQ4CoR+6I+E+sxDQ=",
-   "pom": "sha256-f2csygu7slrbSfYJZNz4AMXvamAEuKDteLKuqG+ULp0="
+  "org/jreleaser#jreleaser-opencollective-java-sdk/1.27.0": {
+   "jar": "sha256-bkQhoeyeey2F1RSzNuMx9ybNtnj9R27LxBWgPqidv/I=",
+   "pom": "sha256-55rvvoK/on6r7wpu2dCAAL5jv0d73GcPR+ItYlLyznE="
   },
-  "org/jreleaser#jreleaser-reddit-java-sdk/1.26.0": {
-   "jar": "sha256-Algmc8tR+UWd6cv5erwaQrFYt9LPuMwEF4GwPav3QzY=",
-   "pom": "sha256-a+8vDchCn53dq0y6Y3gLPyZvMWGzXt84hoIrcQt8pdg="
+  "org/jreleaser#jreleaser-reddit-java-sdk/1.27.0": {
+   "jar": "sha256-dmSzL+XYk+B4+tWnxko8s/TrsQJXsocb+NcDz/aZ0BQ=",
+   "pom": "sha256-IQOQdbesUN7AwIdlDo7zpMESyv3Hp34lom9qmHYR7t8="
   },
-  "org/jreleaser#jreleaser-resource-bundle/1.26.0": {
-   "jar": "sha256-uiths6pPb5DlWmjSExOWAIOUc6YTd2qPvy87YA38cVc=",
-   "pom": "sha256-ZB1R0rwh0fwAnYYNcWYtgjl/hIvhOj+zejWEkacDXfg="
+  "org/jreleaser#jreleaser-resource-bundle/1.27.0": {
+   "jar": "sha256-nJlnxlWenFrkb1i1X6StuZhOEcGdITLUGrt/vpWXwoI=",
+   "pom": "sha256-0oqu3lluCsa/230ETzz68NgpUZQyefL7oXnwF0FENQw="
   },
-  "org/jreleaser#jreleaser-s3-java-sdk/1.26.0": {
-   "jar": "sha256-Lxyj7xVDvNZSxaI9GexI4y1a0Grh1GnNwq8hRTB/eqA=",
-   "pom": "sha256-qBRqSdai1lT8m08tdF4kGTRuYJx2HMsXrMMnLsBASs4="
+  "org/jreleaser#jreleaser-s3-java-sdk/1.27.0": {
+   "jar": "sha256-CVgIYLeVsmvOY7BuDs4noKzgZA6EGQ8FFzjpxGXigFM=",
+   "pom": "sha256-RMP+ngDr9BQbijRBhlpEpV1T7SqOuewQi48IwE85vjg="
   },
-  "org/jreleaser#jreleaser-sdkman-java-sdk/1.26.0": {
-   "jar": "sha256-D6MTE60ZH1DUkrpnqp7nSgMmDv2RTNgObH4aWH5AjP4=",
-   "pom": "sha256-QjGYepP8nXtEC83At079qvdPxILqbm283WOBZ+JU6u4="
+  "org/jreleaser#jreleaser-sdkman-java-sdk/1.27.0": {
+   "jar": "sha256-MHRfbpEt3d3AFZj/7whBzkux044Fiyoqk/e80sUsQNg=",
+   "pom": "sha256-nlswoQj1XVKwHx0as5o6t+30ylO8/FIz1GtTMmwJXLg="
   },
-  "org/jreleaser#jreleaser-signing-java-sdk/1.26.0": {
-   "jar": "sha256-8ZSzoXBJ5+u41F3EdyIChAb9nhBXEpa2iLfXPqapZl4=",
-   "pom": "sha256-BjXL3Cgx4yqLABEoMoNp4+9rg+c7GAUZic8wHTESfzQ="
+  "org/jreleaser#jreleaser-signing-java-sdk/1.27.0": {
+   "jar": "sha256-yyFkmvoFcj8L1yhZ0f3xfjuypN5gse6qLOdF4CY9p6M=",
+   "pom": "sha256-Wu3IWRYA4eb6GR+w6xm7fOmmNcUSoWhd3lL0o24wraw="
   },
-  "org/jreleaser#jreleaser-slack-java-sdk/1.26.0": {
-   "jar": "sha256-wA5ywpFbty05qtLGL7LMVyG3jTJAnSiez835W49DHqA=",
-   "pom": "sha256-pEui+SjKbT1WAatdoc0TMntYf5lXzSL76bLRxyPJFJc="
+  "org/jreleaser#jreleaser-slack-java-sdk/1.27.0": {
+   "jar": "sha256-iisRMEsWEpyfWT5nK1NVHn5qP9188oPe4HJQEFCkcfQ=",
+   "pom": "sha256-500I/JDMnNq5ZrUBOerEkyBNYySywWDbAPYJCny2Gi4="
   },
-  "org/jreleaser#jreleaser-smtp-java-sdk/1.26.0": {
-   "jar": "sha256-DX9r4XHeLjmHZStv85iDjqZ2sq0E6L+JIeyRxzz7yoQ=",
-   "pom": "sha256-eqaLOWkFChvYTuUYtuPBoBWWjlINdwqNwtAHXKb70h8="
+  "org/jreleaser#jreleaser-smtp-java-sdk/1.27.0": {
+   "jar": "sha256-Ud2L4hmpTn5a7TjFGy4QkTKEIxd+vhVPT7r4kxsNMP0=",
+   "pom": "sha256-z1EbOw+MZ7JWd4rpKJO3GRk5CFXJ1+SdOzBFB+ycvpM="
   },
-  "org/jreleaser#jreleaser-ssh-java-sdk/1.26.0": {
-   "jar": "sha256-Ok64ixxkZXpka0yc8Mf5HQmTTK7dp9EdI6gNPttfN5Q=",
-   "pom": "sha256-41HUacthL6GYAhpAlrv/Mj0q+xKqFkY5I/ovBMZcOWw="
+  "org/jreleaser#jreleaser-ssh-java-sdk/1.27.0": {
+   "jar": "sha256-1bmFkpAjHXgN1YF5JkfoAfEuSxMEiX16RveqXuDP6Jc=",
+   "pom": "sha256-daQG8XECeB/0J1rupwY37yyaaQIovALiD4zUKooch9w="
   },
-  "org/jreleaser#jreleaser-teams-java-sdk/1.26.0": {
-   "jar": "sha256-iJIczQ3+bvJLu70/RR2+QX3RfEdbfq/U9WHwf/py+dk=",
-   "pom": "sha256-shtV1U4iOctqIckshICrkAoli09dzMgXWZ5yUd86S0g="
+  "org/jreleaser#jreleaser-teams-java-sdk/1.27.0": {
+   "jar": "sha256-Pr9wrUROvChf6AxFE86JWyOlIYF0euhCjJV8DRGLMsw=",
+   "pom": "sha256-bRgF7lu+N7xsbgN1O5oeymUnStcQqCCHWf1uRd5tuhs="
   },
-  "org/jreleaser#jreleaser-telegram-java-sdk/1.26.0": {
-   "jar": "sha256-U5/xfkaOfG51eTfrrOFdFpINxUJgTd2JIVjLMMBOBlA=",
-   "pom": "sha256-NJauMwzV8o0uDjkuW1oHjLdTRe7MAngmsRxx55Bt1Cg="
+  "org/jreleaser#jreleaser-telegram-java-sdk/1.27.0": {
+   "jar": "sha256-Bch83Vmmf+PAJG9+cuGzu6/fb3Dcaz1gGpRas+DQXvU=",
+   "pom": "sha256-KQC6nwYG20x/2VoC/v05ddQJc0lBQ1VDGzVxy60d/gM="
   },
-  "org/jreleaser#jreleaser-templates/1.26.0": {
-   "jar": "sha256-+HDLSWR/efuc/Z8BR2SMIcS6pLr/LXM+dqom+g8uxlk=",
-   "pom": "sha256-qIPy72hqLzlwjfc/2FKHZGQgSK+z6poxyuIxPEbGz+8="
+  "org/jreleaser#jreleaser-templates/1.27.0": {
+   "jar": "sha256-P4D1cXl2/Oc0HCcgkyLTalXiu8mxaCUmI8c2I+8d90M=",
+   "pom": "sha256-Rkosn/qXzPZrj5QJkoIOjeOY9BCZ5qcKqRfGbMnIdtE="
   },
-  "org/jreleaser#jreleaser-tool-java-sdk/1.26.0": {
-   "jar": "sha256-EWiYMcwHrsR6VFjwwR8Y1pv27UVT5Mie4ZY0EYDP7ic=",
-   "pom": "sha256-6N/8kJvVjcEcDOVlVwJavUJI0K+JlN5hQ18a0Ey4I00="
+  "org/jreleaser#jreleaser-tool-java-sdk/1.27.0": {
+   "jar": "sha256-1rjP7o/yqKLqGiafHk4H9uiPQeeewbALgxLcLwxnDZE=",
+   "pom": "sha256-/xgiIlmKA/B2T6OfjD2QvVRA3TuGbqyzOMbjnP0/TKc="
   },
-  "org/jreleaser#jreleaser-twitter-java-sdk/1.26.0": {
-   "jar": "sha256-UzOpWob/DcVrDdLCksjGu6OaMjFrSNJ0P1TwAxBb/FA=",
-   "pom": "sha256-QLFC6IoqzO78QWZ0+RB05JB7P672v/S2adcMWLFWgaU="
+  "org/jreleaser#jreleaser-twitter-java-sdk/1.27.0": {
+   "jar": "sha256-rma3zy/l9eTrP5+91hksu7e3Ion9G3kmcNYBvYk3pbQ=",
+   "pom": "sha256-l/nvYR5HMvHq+yOdnSx3aloTkea5BgZW0ffI1GzEp7Y="
   },
-  "org/jreleaser#jreleaser-utils/1.26.0": {
-   "jar": "sha256-EfwFt9O3PIqxq0cZp7L4hs8+CgayfdQERWkHbwzdVUs=",
-   "pom": "sha256-hcGNUy+65FhV1Ot7UaZMM7syxnBr5dax0GfzTn4Azz4="
+  "org/jreleaser#jreleaser-utils/1.27.0": {
+   "jar": "sha256-VKrP2SX1ysyA1mLc1phetV4gCmaQgyy0YxJQRhvq3FQ=",
+   "pom": "sha256-EndmjL+KHc39y+1Z9UhrL/x38HS/LHGgMc3P7/CmsPE="
   },
-  "org/jreleaser#jreleaser-webhooks-java-sdk/1.26.0": {
-   "jar": "sha256-64lU9U+LMM+j0DPoS3eVws9UOk8iXbk8rdm8YdJKhq4=",
-   "pom": "sha256-TDRfhkmsf7asDSFKQHx5FPgJbB3FcT724RcqtchhuZE="
+  "org/jreleaser#jreleaser-webhooks-java-sdk/1.27.0": {
+   "jar": "sha256-tcMCSYCdTX03QFcFfgrJxzY6Vw+R5MUDX6qslYaVJbY=",
+   "pom": "sha256-VgOCTrbiwAz8cJyGK2ss4PFYsCsFQg5fdrhAymuiaTI="
   },
-  "org/jreleaser#jreleaser-zernio-java-sdk/1.26.0": {
-   "jar": "sha256-rgqa/7NNPmbdb/h26WGkDeXj5UsljLQawBYmJG8qrws=",
-   "pom": "sha256-bZbnZjqhqcgB3uBnW3Wt5xGby5Ss8I+8xUvkUHNzatQ="
+  "org/jreleaser#jreleaser-zernio-java-sdk/1.27.0": {
+   "jar": "sha256-WvgTTgq0olxMKF193ZjMzls32GTq5upffeEa2jXy35Q=",
+   "pom": "sha256-/iNY5wKRs9cmXpJr/S2tgdf/ABPQQlG1RgDQdU5HZa4="
   },
-  "org/jreleaser#jreleaser-zulip-java-sdk/1.26.0": {
-   "jar": "sha256-cd0LLjY39VaUhq+nDIjG34dm0f4T54Pls31bmDLk93I=",
-   "pom": "sha256-ezCa6UHIZUAh/Dkhi9O0ICSiHovqss7SWSZeHyJ0Qbo="
+  "org/jreleaser#jreleaser-zulip-java-sdk/1.27.0": {
+   "jar": "sha256-9loBBmE0h2C4CCVHkkyULYA4TnkkR4jQ7SnsYf5edO8=",
+   "pom": "sha256-N0QQhm6uWelixaExQImadSRkYxqUz/gfltqrqpSHrCA="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
@@ -2084,10 +2127,6 @@
    "jar": "sha256-7YJdEKsTmcjAy2aeaIzwyMgmKbTIOZtYNSto6SyhD8s=",
    "pom": "sha256-4bHDgyyjrAqeVjxAX0x2ARi1VWpJINruFAWIhhl+CU0="
   },
-  "org/ow2/asm#asm/9.9.1": {
-   "jar": "sha256-bzgoohXJIAWaXvovtVwjPWxU7FytypnOGxvdEAd8fd0=",
-   "pom": "sha256-rKaN7pui9s2Q/95yjv3H4+v89Z8/Qfv+JI0tAdW4Zq8="
-  },
   "org/reactivestreams#reactive-streams/1.0.3": {
    "jar": "sha256-He4EgQctGckptiPhVeFNL2CF3AEVKaCg2+/ITPVx2GU=",
    "pom": "sha256-zO1GcXX0JXgz9ssHUQ/5ezx1oG4aWNiCo515hT1RxgI="
@@ -2096,9 +2135,9 @@
    "jar": "sha256-91yll3ibPaxY9hhXuawuEDSmj6Zy2zUFWo+0UJ4yXyg=",
    "pom": "sha256-VLoj2HotQ4VAyZ74eUoIVvxXOiVrSYZ4KDw8Z+8Yrag="
   },
-  "org/slf4j#jcl-over-slf4j/2.0.18": {
-   "jar": "sha256-7Fw21X0tvhAPhIePlEV1y3hx2jLHoRW41+ByEncEXWc=",
-   "pom": "sha256-hpsq3OCOaJch0SOc5MEKfNO+fa+JNHsBCZbafuDVm7k="
+  "org/slf4j#jcl-over-slf4j/2.0.20": {
+   "jar": "sha256-MvlWKKS6pg6opbBSyMtuUdB7D+4+YJJBQHCHT2na9xA=",
+   "pom": "sha256-2EOrLYhxcrKYNJDZk5qJSSMg9mVSdWONap69cbX+9Og="
   },
   "org/slf4j#slf4j-api/1.7.32": {
    "jar": "sha256-NiT4R0wa9G11+YvAl9eGSjI8gbOAiqQ2iabhxgHAJ74=",
@@ -2111,9 +2150,9 @@
    "jar": "sha256-RFCP0VdlAGiMeQsZCs3Rb+xPjHmj4LkAr9cFA88FX1U=",
    "pom": "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s="
   },
-  "org/slf4j#slf4j-api/2.0.19": {
-   "jar": "sha256-6R/21yBgnnoZT/51jD7VyE55hheuB7Cg9qT+IpdBtLs=",
-   "pom": "sha256-sEpIQ+qimWaAfMlQip8lE/pWPQ0HlMsO3WqNLI9GINA="
+  "org/slf4j#slf4j-api/2.0.20": {
+   "jar": "sha256-fhRGSZs1lnXYqr5q8t6GuF5yrooqkywLQNDlulcJdDk=",
+   "pom": "sha256-LmJcP1U83dSfhVTOqZJsv3BnOz1oM0ZPDFoC9NkTBZQ="
   },
   "org/slf4j#slf4j-bom/2.0.16": {
    "pom": "sha256-BWYEjsglzfKHWGIK9k2eFK44qc2HSN1vr6bfSkGUwnk="
@@ -2121,12 +2160,12 @@
   "org/slf4j#slf4j-bom/2.0.18": {
    "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
   },
-  "org/slf4j#slf4j-bom/2.0.19": {
-   "pom": "sha256-4UqasYD2AkfzR942m3pEzNWR0MR/TZa8ZEBWxPg7UaA="
+  "org/slf4j#slf4j-bom/2.0.20": {
+   "pom": "sha256-NRo9NPCIaUImjvzykXCMSN+tzn8mQ4N+/bSmlU1ObGI="
   },
-  "org/slf4j#slf4j-jdk14/2.0.19": {
-   "jar": "sha256-Nr/DWF0ZRWgh4nvlbJjTdrNVufxuMF63oQWps4m4FE0=",
-   "pom": "sha256-GV/IlfB2z1snklbu9Ldh2whxAiwIjZOWIm15VFE3hq0="
+  "org/slf4j#slf4j-jdk14/2.0.20": {
+   "jar": "sha256-8C8uYBXa6musk6to36GvDGYBsz9aK9k0J1YmxVoDMsc=",
+   "pom": "sha256-3AQGoGnoxWIDXsQ79vakkOW7I3i1F4RzEJXLiq3cwrM="
   },
   "org/slf4j#slf4j-parent/1.7.32": {
    "pom": "sha256-WrNJ0PTHvAjtDvH02ThssZQKL01vFSFQ4W277MC4PHA="
@@ -2137,8 +2176,8 @@
   "org/slf4j#slf4j-parent/2.0.18": {
    "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
   },
-  "org/slf4j#slf4j-parent/2.0.19": {
-   "pom": "sha256-RSgx75b76+ZNhV3VyY7GCG10eKnlaEIsg0PG2gCydQ0="
+  "org/slf4j#slf4j-parent/2.0.20": {
+   "pom": "sha256-2THPmc/TVU0yKAnfA8Q++JcILNSA1v+RtE2PBnyjJMg="
   },
   "org/snakeyaml#snakeyaml-engine/3.0.1": {
    "jar": "sha256-C2OMiAYRIhXgLljpXL2emmnUvVQJkfR1U9BTkZmUzJQ=",
@@ -2206,181 +2245,181 @@
    "jar": "sha256-yPepjnOUrdoC9jFySXEOTRtMeiWqjH6s4MLupS64v4U=",
    "pom": "sha256-J3Ow6UiWTSHjew4dzzkCXmJ7hz4M5qoqR+I8N0MD4MQ="
   },
-  "software/amazon/awssdk#annotations/2.54.6": {
-   "jar": "sha256-dg+GHCR008fCL4bNUWTlf/Dp5LySTtYIZbz/jGPA3/A=",
-   "pom": "sha256-O2/TDoQQ7iG7r5SWJcEBIFwMpjymk55UrgB1tjAVxac="
+  "software/amazon/awssdk#annotations/2.57.5": {
+   "jar": "sha256-jZhwnoYG7FMmT1nPErgpRdKPNmInWenMue95aDBVIm0=",
+   "pom": "sha256-uiu+E7tMK2A19JBsp0MAZHD8s6Qg4HNNckU8Qf6gc7Q="
   },
-  "software/amazon/awssdk#apache5-client/2.54.6": {
-   "jar": "sha256-9dBOAH0rTJ/3w5pxmFaSqVKD7qMn3HtgJOBdlmewLhY=",
-   "pom": "sha256-hJw79hS64nKyFnMPyPMVEL7zLvSCxp8cAR3/9/4Tn5Q="
+  "software/amazon/awssdk#apache5-client/2.57.5": {
+   "jar": "sha256-hAh6uKg6sNPHcuROMh3CxWtrO/kUS4V9Dz1hj0sDOmQ=",
+   "pom": "sha256-IfeMaAtKuvEW8Vqkw2JBJ6QqIRkO9VFzndb0edbNUR0="
   },
-  "software/amazon/awssdk#arns/2.54.6": {
-   "jar": "sha256-j1DOMBn7vacvm1qUmSfnv/dHYVeygnmJtJllZ7epBg0=",
-   "pom": "sha256-GKm0rRROm3+W8NZFmLrni3bdpJSvWkEnevrnJKWZdJ0="
+  "software/amazon/awssdk#arns/2.57.5": {
+   "jar": "sha256-kUEJu/0CD3NBujxdC9hxW10IRTGBP1CJMSNwl1I1CLc=",
+   "pom": "sha256-gg5jv7/hOhvrnAlKiO6iweufN5yUeTQQzsHkujHYC+I="
   },
-  "software/amazon/awssdk#auth/2.54.6": {
-   "jar": "sha256-MCLi9Bz0T7r6pSZyiFCwE1V0mxHpvTzZPoi/wfq0jrE=",
-   "pom": "sha256-RWB/c6HpJyx6Lg5cunkAceAw4mfOyHudKmAHeO6L4cY="
+  "software/amazon/awssdk#auth/2.57.5": {
+   "jar": "sha256-wGwXKxzey+j1b1KbK+GeYkgma7P+HqvB9+2CBSKPPY8=",
+   "pom": "sha256-eLF/J7OAsgAUJEeQrgVON8atU7K9EsZDeQSZ4yeusiI="
   },
-  "software/amazon/awssdk#aws-core/2.54.6": {
-   "jar": "sha256-4yRqfLHqvft5dQtp7ISIFACvq0s6+cbcuG+ZmEl1p54=",
-   "pom": "sha256-6U3oro4WT1Hc59OsA0aKDYykobhJMP9yjXZQaTV+E4o="
+  "software/amazon/awssdk#aws-core/2.57.5": {
+   "jar": "sha256-Anxme86r2VpEJzgw6z028hWAioTWhv0qXhA5SOJjoYU=",
+   "pom": "sha256-Jc7McQegHA8CugTW+4elWnqbiuXNiO/8ySbQdej7Pik="
   },
-  "software/amazon/awssdk#aws-query-protocol/2.54.6": {
-   "jar": "sha256-JG+Yzg+hXU4Jb7WZ9NoSXJYIJgzpGRUk/XRhbsIPf0k=",
-   "pom": "sha256-YxM4ikO2msKQAixjmhyYB3eKVv9nC6MMnrisuKy4ZcM="
+  "software/amazon/awssdk#aws-query-protocol/2.57.5": {
+   "jar": "sha256-mSzIjQX08IA4cFkwpQUfSht28WJtfx+ms8kvCTAYMqU=",
+   "pom": "sha256-XKFuivjte+dCzOiF9oMPWIvQeEil0cllBwb+v2OqgU8="
   },
-  "software/amazon/awssdk#aws-sdk-java-pom/2.54.6": {
-   "pom": "sha256-nY64sSgaiWgyCGl/2gDpHGa/S3iD8FpEppATU39lyUE="
+  "software/amazon/awssdk#aws-sdk-java-pom/2.57.5": {
+   "pom": "sha256-Zr6l4LFczo/IT4u7dJiKMcedy7yl9m1zGe/Yk5vBiyY="
   },
-  "software/amazon/awssdk#aws-xml-protocol/2.54.6": {
-   "jar": "sha256-9EnElbSqPulgJ5ghYCb0LBVeQ8xoZ9/fRZ7bG4jJI9c=",
-   "pom": "sha256-3Osbx1nmU6u2+t4oKpb4i9RxKsRZi3tObaPVqHpXAcg="
+  "software/amazon/awssdk#aws-xml-protocol/2.57.5": {
+   "jar": "sha256-TqvXOzvDZnFusp74NP1yeOZy/bLFJBZHFT0/ljJdJrU=",
+   "pom": "sha256-okO6hQ4eAoPGQeKZ7buZBvjdUTT0Gc/Dj28VTovzwYk="
   },
-  "software/amazon/awssdk#bom-internal/2.54.6": {
-   "pom": "sha256-eqhuMCgvhMCXwt2f+U6ar9LQG+3rbpcu2yH1aSOZtyg="
+  "software/amazon/awssdk#bom-internal/2.57.5": {
+   "pom": "sha256-zhBw8OJs4gcVfpcNxtbJOiqwqMI175jhgKV4CHIjqWo="
   },
-  "software/amazon/awssdk#checksums-spi/2.54.6": {
-   "jar": "sha256-PkKuMWB8dEh7k2s3/dKbeLnxVfZ5gAIFiOL291s1slE=",
-   "pom": "sha256-0gp4hSx3UJGn7KCcYjt28+nG+/oYD0p97Mo7oArRm+E="
+  "software/amazon/awssdk#checksums-spi/2.57.5": {
+   "jar": "sha256-UNbHHfbJleB6uad+WGO51Sz9nTTXeketvbnM96QZdzE=",
+   "pom": "sha256-i90IRZNatPG61cDm+VxwBTMN7pLmkiQ/22Na+dEclFA="
   },
-  "software/amazon/awssdk#checksums/2.54.6": {
-   "jar": "sha256-DBis/bngebXfdW8qathJLomvpngoLFF9J83wFP5QXhk=",
-   "pom": "sha256-D0Bidd144r0jJ7TWXwnXDr23CvUMhNqZ9Fh+nyw9UTQ="
+  "software/amazon/awssdk#checksums/2.57.5": {
+   "jar": "sha256-116xhzzVEdOEfYNYKynVXW8YS0XtTvFY3oeD0GniJ5I=",
+   "pom": "sha256-rumBeBIhg6w/rOnkA+VPRQ+RorjWSEw4KtL2OUfEWx0="
   },
-  "software/amazon/awssdk#core/2.54.6": {
-   "pom": "sha256-/I9NRxr9BIGy5r39wxpbTMyzT42fEE3UBmTknn7jCKQ="
+  "software/amazon/awssdk#core/2.57.5": {
+   "pom": "sha256-hC1lyfMvXBUelZgxTq0aKp6ITOvX9Opg6yx5QNM5uv8="
   },
-  "software/amazon/awssdk#crt-core/2.54.6": {
-   "jar": "sha256-m9ZGfa+cacRvJu7oUhz3yq73g/08IbdQiNsEJ7oQquo=",
-   "pom": "sha256-1iuxAUKL7FM9xlcAON7PmnlanA4VWP0KnRtnP4l2EnA="
+  "software/amazon/awssdk#crt-core/2.57.5": {
+   "jar": "sha256-eC8u1KD91fl9D+eSXJnN7nYPriy2Rm7TeR4dcczQNhM=",
+   "pom": "sha256-dCiOarH4JQRBNp7ACzzCEAxckCtroBNBIOOAckUaWVY="
   },
-  "software/amazon/awssdk#endpoints-spi/2.54.6": {
-   "jar": "sha256-vt6aGt61fV003f2Q90gHkrj4Fr7ybR7DnFX3lXfF384=",
-   "pom": "sha256-VEdFMUyW6RPtoAw0zs0Qyv4Ibdv3tjjjvmoFpc8ZU6c="
+  "software/amazon/awssdk#endpoints-spi/2.57.5": {
+   "jar": "sha256-flqvOSupVdD0TItjabcb/hYSBVAwtZq3Vd1HGbOnwfk=",
+   "pom": "sha256-/ncbA4TPNyrkGhRskPbp1iz2Ut/IWzYGMcnVrA0bRUg="
   },
-  "software/amazon/awssdk#http-auth-aws-eventstream/2.54.6": {
-   "jar": "sha256-IuBMkRd6mEOnI5hM10IgPuRZylR/pb1B2/efGvlhvjE=",
-   "pom": "sha256-fEjN5DS2DmnQTtCS1/UnXT3zXxPxutcdMjTBOxQNGsw="
+  "software/amazon/awssdk#eventstream/2.57.5": {
+   "jar": "sha256-LlPeHCFl9Po1jeqF6vJsmJanHnbQAuBoJSb04de5Y5A=",
+   "pom": "sha256-Xx/k6BAPPI7yqUvCePDzI47xP1wjUqMAXxQGMLsdVC4="
   },
-  "software/amazon/awssdk#http-auth-aws/2.54.6": {
-   "jar": "sha256-yF6pewEOTUHtZbBWPLngbNuNwulEoQT5yjoW8q/2zqk=",
-   "pom": "sha256-RmUKeYNK52HYGY7QnmqKZUNJTnrFW9+s2f1e9OvsiPw="
+  "software/amazon/awssdk#http-auth-aws-eventstream/2.57.5": {
+   "jar": "sha256-gE++hnSPUcrN5Y1LPoDKpw4mppkMiBxBtWgfD3H4zVs=",
+   "pom": "sha256-mr+bFqTmILU9oqePMngDi1/LtMEzs09SIVD9DrpgJOg="
   },
-  "software/amazon/awssdk#http-auth-spi/2.54.6": {
-   "jar": "sha256-ON9lBuCdXbOwdjYRspxk7UcuRkjZLAt8xGwOKvbNwnA=",
-   "pom": "sha256-bTEMkskUWWi8QOiAccVSy+Wk+rxNZ31pQX+tu/uETBo="
+  "software/amazon/awssdk#http-auth-aws/2.57.5": {
+   "jar": "sha256-ScsdT3vFruE7JKjxK4togjm0LpxHOQdcID7zfA1xGTU=",
+   "pom": "sha256-vrb4iSxNHKyGzM0kil2KUPje8KGdaBZ23dyZIGUC8uI="
   },
-  "software/amazon/awssdk#http-auth/2.54.6": {
-   "jar": "sha256-SDGjnggHccbGQfN8rtpn83owmlMB/YT+nr0b9vPAWFI=",
-   "pom": "sha256-7UjY1/BYzgCyLVLkk66SxoHOJOlndRi4414IhRS6kGA="
+  "software/amazon/awssdk#http-auth-spi/2.57.5": {
+   "jar": "sha256-tdccy/a+ApHYrOTOPRb4y+++l/wOgaRn4yhon8gIj54=",
+   "pom": "sha256-oesQf8MURevUfEV7qw+9Q1eMW5PM4VT++cWB8xpM8B8="
   },
-  "software/amazon/awssdk#http-client-spi/2.54.6": {
-   "jar": "sha256-4xSZh0j573JgaIMakwJhG6EL3NTiS/+F1aKt0HX3+A4=",
-   "pom": "sha256-7BdbvGKjSv0rSoV1o7NQ0h6IxBOBdvoRA2VuwZ8D/14="
+  "software/amazon/awssdk#http-auth/2.57.5": {
+   "jar": "sha256-sM1amhFyCyLu06TyNjCw8TYZc+MM6HDBMIkbEdskiQ4=",
+   "pom": "sha256-1TvX1nCRYk6l+mATiJFKb/Qv6Z10QCKTZWds/CuFvw0="
   },
-  "software/amazon/awssdk#http-clients/2.54.6": {
-   "pom": "sha256-+ZNSOEDS7iVdz9upmWwXTHO0w9Ix8pIaCk7Q94cwRuA="
+  "software/amazon/awssdk#http-client-spi/2.57.5": {
+   "jar": "sha256-ejiM26CM/tOZYok+oczHGNvEqthxceraxYwtE5pqFBE=",
+   "pom": "sha256-D+/PARSIkx/RM3fkgHWbbrtOvCgEM58JxZV40CA4bZQ="
   },
-  "software/amazon/awssdk#identity-spi/2.54.6": {
-   "jar": "sha256-Ut7+Ul5lnUrKHUisq9nBD7TVVoNW2X8+71y7LTpuzgI=",
-   "pom": "sha256-lMlDT9sCYfTb9m/9TKTAOvKTHv3SrCEJm4XtNlTBTX0="
+  "software/amazon/awssdk#http-clients/2.57.5": {
+   "pom": "sha256-PpT6oC+imS3PTyw1yIHZCzS4rAJfRNAJSUOba/LoFXA="
   },
-  "software/amazon/awssdk#json-utils/2.54.6": {
-   "jar": "sha256-HmkIWQx1JbgWXNMHW4bFag6H+DM2BIQTDzreZxkOSgI=",
-   "pom": "sha256-PEpwOgYUbfZL6Ggo/gcgRFc1xVtvCUUHBrFU4IkVwQ8="
+  "software/amazon/awssdk#identity-spi/2.57.5": {
+   "jar": "sha256-+FaEZxpZGba/4uN38xHPMi8+xhy5WE+9XQl7jQT/CEM=",
+   "pom": "sha256-ZfC3Gix06xY4J2xt2oGFlWgc3S+m4NWubUgjAHkraps="
   },
-  "software/amazon/awssdk#metrics-spi/2.54.6": {
-   "jar": "sha256-qdx8aQNus2jLWm2FfKYW+awzgGNoqltVRDYGt0b0XGQ=",
-   "pom": "sha256-34ntBmjlpWr7vqTAyDNAFMHcTrteHClh/VuGvoZW9fQ="
+  "software/amazon/awssdk#json-utils/2.57.5": {
+   "jar": "sha256-U5WjqE+Pdk9fDVCY89wSYBLVG/JxwdEvyKyQbYr4Bmg=",
+   "pom": "sha256-Kk1+46IYWdxmEvEYmU97SZwptw33E+3t0+VgJI5dJi8="
   },
-  "software/amazon/awssdk#profiles/2.54.6": {
-   "jar": "sha256-TlkOqzpXcMqliCprZR4AxCOS3KqvHnjYlHmS094YV5o=",
-   "pom": "sha256-QuK91zCms/U/CqBSVZezM7HIRjLxpppRIN/ZJ01U/CE="
+  "software/amazon/awssdk#metrics-spi/2.57.5": {
+   "jar": "sha256-WMyGkb/F13nJwDKkBbl8nXgyn2dodt2ECbduETAPTUI=",
+   "pom": "sha256-x7Qfumkr6M1bHvjM7MOCzdxv3JHZcEMz39yxqJFxleo="
   },
-  "software/amazon/awssdk#protocol-core/2.54.6": {
-   "jar": "sha256-m3OT1xii/dpjPQSGLRfDn/wLOp/gBIq8Tm51G0X7qBk=",
-   "pom": "sha256-QcpR/WgFg+dRBxU/amWS87B1DCOcw/6lv04+XjpTHM0="
+  "software/amazon/awssdk#profiles/2.57.5": {
+   "jar": "sha256-rThI7lUuD0kVlbIiU8ikoiCytfXdasFCWHnBjAjTna8=",
+   "pom": "sha256-grUQGngUfCt0ceLqLvghOfxKqN4TLlT8MVhXJ+xHIKI="
   },
-  "software/amazon/awssdk#protocols/2.54.6": {
-   "pom": "sha256-GFk/AmPY+ZuJx8OmroTnIqqRPaZajuhEpaSY4xC0eio="
+  "software/amazon/awssdk#protocol-core/2.57.5": {
+   "jar": "sha256-ZSCOtCOs7ifb5T4PEylBxa/XrvzORRB9mUI8BbhioHg=",
+   "pom": "sha256-FV5OxxUf5/UbOBhv5aVZ9bvzMh9v6rzvvVXqbBjZDzo="
   },
-  "software/amazon/awssdk#regions/2.54.6": {
-   "jar": "sha256-qT1/++HaURUNQcBmgWvsQx1FWGhfhIgbhhIaibb8yDA=",
-   "pom": "sha256-B+wLMdqGAQzLgNn7QnXJ88mmf80zxA05V83qMHzO6BA="
+  "software/amazon/awssdk#protocols/2.57.5": {
+   "pom": "sha256-WSvvoNMeds6QyE7K6oBC/0M3QdraFqKYpeEX0XqJzfg="
   },
-  "software/amazon/awssdk#retries-spi/2.54.6": {
-   "jar": "sha256-SjaT90PR0FbbWKk0sYbPFEqTmhOR6jfVU2GkyYV/sn4=",
-   "pom": "sha256-47z2+vTE51zHzDYh4RuTlTBoHkjWyx5IN57G3du7QB4="
+  "software/amazon/awssdk#regions/2.57.5": {
+   "jar": "sha256-wqMsSflRZoxrYrhp/SF3E+W+MRYxdmrTLKYly2XJSXI=",
+   "pom": "sha256-TYzHYeSt71XShsBOlqOEaI5+YHsvW6XRp7fitLJo6wo="
   },
-  "software/amazon/awssdk#retries/2.54.6": {
-   "jar": "sha256-ZC9en2g9TRnDMPJy81WAPdQBFQ2Hg1tvOI4Nszkjb2I=",
-   "pom": "sha256-jjox56+nBsDqWU4WtOhdI8uSB9J42bjkKmTZLnifXJk="
+  "software/amazon/awssdk#retries-spi/2.57.5": {
+   "jar": "sha256-FVLd6OqmhgBe4hzNrEIxN4f1YRBUCz37eMwq439cdOE=",
+   "pom": "sha256-sV+OhMVwl5JN/MrcPpH/+y7BFsl3k4OWyJ6Hp/kjEK4="
   },
-  "software/amazon/awssdk#s3/2.54.6": {
-   "jar": "sha256-Uhcc6xKJ5TxcaWT0TkgcA9/qmpAfybIroNXhPvkzLFw=",
-   "pom": "sha256-pTbnxsXkttM0f23MZzXc5cxefxTpgsWbY0eEDtxBIHk="
+  "software/amazon/awssdk#retries/2.57.5": {
+   "jar": "sha256-ePxWZOfk+x64ulTdSvDvHqMqXKjRLgq+GAwVF8PIGu4=",
+   "pom": "sha256-zGwdvGeh597hz1zbxidFOfB2qQxWR7/ydjP351BMBp8="
   },
-  "software/amazon/awssdk#sdk-core/2.54.6": {
-   "jar": "sha256-0j2FN84jnPvBEPrZVUW1xa3a682vv5PeTvergTZrckA=",
-   "pom": "sha256-ewFISpVKE1W1x4b1ALCkVLp79yxzlsHFR0tfz9wQdB0="
+  "software/amazon/awssdk#s3/2.57.5": {
+   "jar": "sha256-tAWovmx64xvSCv/4qvqE/0e29B0v6J7b9te9OeJoZ4M=",
+   "pom": "sha256-YAQpCgfjfAbs0NK/l+Xn0EDxMJ6Z2fvnMz2zo7CEYYA="
   },
-  "software/amazon/awssdk#services/2.54.6": {
-   "pom": "sha256-CNERX37Y9SSrho0jefr3j1VsoX0/QqCN5cxXQi4kXhg="
+  "software/amazon/awssdk#sdk-core/2.57.5": {
+   "jar": "sha256-MIBG7MrKYU4+4MBm57pZieV65ANF4L4DIyXj4dN4V+s=",
+   "pom": "sha256-tsZtAyyw4hye7jZPql85122llVmRtBQye6+7Sivj5Bo="
   },
-  "software/amazon/awssdk#third-party-jackson-core/2.54.6": {
-   "jar": "sha256-+gbs+B42+MSrQ27NGN4/tgGnFSKufTRABkvloT8Q+9g=",
-   "pom": "sha256-N5nXcGa+yiRzNWDIOOMeCwmhxurHiH3LraB8PspkZh4="
+  "software/amazon/awssdk#services/2.57.5": {
+   "pom": "sha256-2crrzG1a7hvH6ykCJIc3MLjp+DCu+2O+mPH905eIrqI="
   },
-  "software/amazon/awssdk#third-party/2.54.6": {
-   "pom": "sha256-dDr7/KOQNU/C92Z5TF2LF+m5Q6APvwpt5NVavMPxAHs="
+  "software/amazon/awssdk#third-party-jackson-core/2.57.5": {
+   "jar": "sha256-KmDEDfswk+O0/DOYD4SsWMcTWpLRcEP47qSGI8JicLM=",
+   "pom": "sha256-pvtxF80keDMRVxDWFX8XA1xO6gh7ebCaQQywWxHHW3I="
   },
-  "software/amazon/awssdk#utils-lite/2.54.6": {
-   "jar": "sha256-DIJ/qefImU9ZTBRu6XZ1BfE7672XLUd9zkAmNXztpjc=",
-   "pom": "sha256-2ugwtwIsCT0BJTQ7izg/4X7H9+XucZztbNJ6sD4cfwI="
+  "software/amazon/awssdk#third-party/2.57.5": {
+   "pom": "sha256-ojW919BWRYlgtTAdH2IoXfYZ/4eeV8bkZLmGD/TqD2s="
   },
-  "software/amazon/awssdk#utils/2.54.6": {
-   "jar": "sha256-TB1mTLkT/Y9ixZejdwLZX63qASdvAcXXwex/6fkp+8I=",
-   "pom": "sha256-QzjJC6YU0YoJpsdHEgtgvHKL5sDYYjx45WD6PaYptgs="
+  "software/amazon/awssdk#utils-lite/2.57.5": {
+   "jar": "sha256-WpI3mXm5UQzCdTG2iMfjX2VIS5aD0ibUC5oRf7dNG+8=",
+   "pom": "sha256-5QbuVogrvMXKlbRAhLjZ1BxdZZfGGf59yNXX2//UwX0="
   },
-  "software/amazon/eventstream#eventstream/1.0.1": {
-   "jar": "sha256-DDfY5pYRfwLDAhkbgRCw0Osg+kEvzjTDomnsc8Fs6CI=",
-   "pom": "sha256-+UYMt5Sgp69oJ377V2lWno5mUVJQJ2w35ip+i9SyV8w="
+  "software/amazon/awssdk#utils/2.57.5": {
+   "jar": "sha256-wgoGkldvg89qd4IQBjsvJJ35AwhjfVxGwSvw/um2KCg=",
+   "pom": "sha256-tOzoc3EHpEghPactyoHio0RBfGGoAvJ7eoeU3MhEdwc="
   },
-  "software/amazon/smithy#smithy-build/1.75.0": {
+  "software/amazon/smithy#smithy-build/1.75.1": {
    "jar": "sha256-TYMmS+7nnnFq0ejD1e6F+YL1JFUOjYb+yibspAaw3Oo=",
-   "module": "sha256-RuAINqr5XGVduoTfhMJIYB6rR+k1U8DOS7GjLyZIZ1s=",
-   "pom": "sha256-vZNHcqKtGxe7p8rj41Yksb07++Ktj73b1c2eWcETDM0="
+   "module": "sha256-n54t8ppgQzS7lL4CObzZP6PNiyVMxtAOPlZ/9HApXfY=",
+   "pom": "sha256-uDLBQYphDg5rXPLSDCqjEYigkb5Dwa5J1MEJ5mQpYnY="
   },
-  "software/amazon/smithy#smithy-cli/1.75.0": {
-   "jar": "sha256-lET9TjwQLN2d1miiQmZUbIj6U0pDKHMjCevwqXv9fOU=",
-   "module": "sha256-+nMD7JiHimJT3aID/6FvNFa2gFowxbLKRtKZMATkCN0=",
-   "pom": "sha256-QlENZnIjNjG5j81Ssn83VOtxFLuNQU7bC4wlIykLb6c="
+  "software/amazon/smithy#smithy-cli/1.75.1": {
+   "jar": "sha256-zwgJ/B2zCFwxA9rgYeUTshmni9ED+gQbFVZCmDEGiRM=",
+   "module": "sha256-TE7RzDPerE+Dt0msOmXbYl7k43W66Cgswz5vifYP1is=",
+   "pom": "sha256-PhoXS0tvnECkOfwH2rvCQglCjHWEyvj0fFHmd2J8kUI="
   },
-  "software/amazon/smithy#smithy-diff/1.75.0": {
+  "software/amazon/smithy#smithy-diff/1.75.1": {
    "jar": "sha256-cx0QLgWMpxNVscoHSOYK1qyJwCqB73JCZO3LByXFEU0=",
-   "module": "sha256-TSUB9hkLVlYwpaQc+T/gQhDgMl54W9mGZsT3dAL6doA=",
-   "pom": "sha256-HXJ4PsY0sGRKlkmP1t0Er5y29lq7Le1rjEVVyNuS3/0="
+   "module": "sha256-Q+1f4zurBDD31gljL7fvQVQTMw9uWuOTnm8TkmbzgfQ=",
+   "pom": "sha256-9+8R1khPXZA82y9p1oeq5YsRWP6Grt1yee7uY5C8Okg="
   },
-  "software/amazon/smithy#smithy-jmespath/1.75.0": {
+  "software/amazon/smithy#smithy-jmespath/1.75.1": {
    "jar": "sha256-B9BI3rOqE/sRiDMlFMAo4C2nnf8VGIWoxi6hXyVHau4=",
-   "module": "sha256-JJbOJZ1k7V3lPuwfXxAULWLrjreWdwD4Pi9WzL1eLYc=",
-   "pom": "sha256-cNh/8zQ38Ku4vhGVT5vnZG8tVyn4Lu/2m+pwBrFj0dw="
+   "module": "sha256-E23EbustR9S/hGzEIP1rSuM45F6riWkYfTu/fZCJ99g=",
+   "pom": "sha256-Z44DuA1mAGhOyydbFymk/8epTj7OgNCIYU0eILSZUso="
   },
-  "software/amazon/smithy#smithy-model/1.75.0": {
-   "jar": "sha256-oOeceLLSo/uURwHzRZJjfCXIqHhWiiOsCkJo84FGOug=",
-   "module": "sha256-+dgE0RSMGSVV+0l8aePbq4gIC4U5BDFjPByF4gEmmy8=",
-   "pom": "sha256-iXTTcbP9Q7fHsX6SRgBT4kYCAHjo5xoUjirrMg2At7E="
+  "software/amazon/smithy#smithy-model/1.75.1": {
+   "jar": "sha256-C64SIeUizVzOJ+sSu0AGxrAymotSiBnEBwCI+E6YLyw=",
+   "module": "sha256-cWyrN6SU0edzCqphIsbYJ8KqCeZlE7Q8B34In1HfFkw=",
+   "pom": "sha256-isTK6Jj3N2k1h6qi27oNseRvnuWwiGn2GCXhBG5Z2uQ="
   },
-  "software/amazon/smithy#smithy-syntax/1.75.0": {
-   "jar": "sha256-x2BsZiEbZKFaQfVYCWuXyRXyM82q9H9kNZ8hEsr1xyA=",
-   "module": "sha256-dtYvLe77Ln4mFvjAlvQVGMFAtbUNEsWG/78VolWHBgw=",
-   "pom": "sha256-rfCOeAtc5vPO2v19M3j4/ETQSXvc0EzgWmBvHazab0c="
+  "software/amazon/smithy#smithy-syntax/1.75.1": {
+   "jar": "sha256-5QNzvAKlaMrEJ1sC25Y8czu61/lTSZnC+Oa+V8ZV5B8=",
+   "module": "sha256-ZW/CqnUv/LnvDWLIqL8UroAcPAOO4mguKD1FkiyjUoo=",
+   "pom": "sha256-i1SOCbz4mDjQKw/4EiTuqx+3yjE/FkhUNIC9TZMdkGM="
   },
-  "software/amazon/smithy#smithy-utils/1.75.0": {
+  "software/amazon/smithy#smithy-utils/1.75.1": {
    "jar": "sha256-QIVCNmVLkSK7mQecP0vorwCd7bIPXhHqFKGd6x3mKlI=",
-   "module": "sha256-3npkTbV2l6EoEiaTMUHm5i00VwuZPyZvL1/eybeN240=",
-   "pom": "sha256-UhYsTWziUe51UqjF58QTFW2RRnA3zaHABWYrgvr4PbE="
+   "module": "sha256-wI2E8wol30DefQ5ZMjy8eH2Xi9uR21aCaMzRDKMsFAU=",
+   "pom": "sha256-ylxhV2IzF16WJ3tnCJ0soznYD15e78Dx/U/w2MKf5ng="
   },
   "software/amazon/smithy/gradle#smithy-base/1.5.0": {
    "jar": "sha256-EQKpcP+qFhlQ7AK87vTj3qHzdRAyyf4KVuvT2OxTaQE=",
@@ -2398,22 +2437,22 @@
   "software/amazon/smithy/smithy-build/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20261112194311",
-    "release": "1.75.0"
+    "lastUpdated": "20261125195338",
+    "release": "1.75.1"
    }
   },
   "software/amazon/smithy/smithy-cli/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20261112194305",
-    "release": "1.75.0"
+    "lastUpdated": "20261125195343",
+    "release": "1.75.1"
    }
   },
   "software/amazon/smithy/smithy-model/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20261112194310",
-    "release": "1.75.0"
+    "lastUpdated": "20261125195337",
+    "release": "1.75.1"
    }
   },
   "tools/jackson#jackson-base/3.1.4": {
diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
index d71818d87367..a13f668ccd25 100644
--- a/pkgs/by-name/sm/smithy-cli/package.nix
+++ b/pkgs/by-name/sm/smithy-cli/package.nix
@@ -13,13 +13,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "smithy-cli";
-  version = "1.75.0";
+  version = "1.75.1";
 
   src = fetchFromGitHub {
     owner = "smithy-lang";
     repo = "smithy";
     tag = finalAttrs.version;
-    hash = "sha256-o7hGzMiLqu1qKUyUV81egrS1LDv4lIjfwG1xK7mBzVg=";
+    hash = "sha256-UcfkYWutJEIlC+h02F+I/qoNzti9jv+RdjHlGIpnQXQ=";
   };
 
   strictDeps = true;
