From: =?utf-8?q?=C3=81lvaro_Salcedo_Garc=C3=ADa?= <alvaro@alvr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] grimmory: update to 3.3.0
Date: Thu, 09 Jul 2026 18:24:49 +0000
Message-ID: <540077.patch.102e5f493779@nixpkgs.nixlore.dev>
In-Reply-To: <540077@nixpkgs.nixlore.dev>
References: <540077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540077/commits/102e5f49377963ba1ca45577889bb1c48451540a
X-GitHub-Login: alvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimmory/deps.json   | 247 ++++++++++++++-------------
 pkgs/by-name/gr/grimmory/package.nix |   6 +-
 2 files changed, 128 insertions(+), 125 deletions(-)

diff --git a/pkgs/by-name/gr/grimmory/deps.json b/pkgs/by-name/gr/grimmory/deps.json
index a9c63d46412d..ec1ab7b9c4e0 100644
--- a/pkgs/by-name/gr/grimmory/deps.json
+++ b/pkgs/by-name/gr/grimmory/deps.json
@@ -2,9 +2,9 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://jitpack.io": {
-  "com/github/RouHim#jaudiotagger/2.0.23": {
-   "jar": "sha256-01MqkH3K1CeB1eOjbZ+C8GFN3SYqfBbmg+p7WujelBw=",
-   "pom": "sha256-9HEJkIE0G7lOa38WeiwcNl6t2eofgnKUedxmU8o3VM4="
+  "com/github/RouHim#jaudiotagger/2.0.27": {
+   "jar": "sha256-ENC7y5UG8pDekUfxqGrPNyNlZfZAsUZJf0/OHnPt56Q=",
+   "pom": "sha256-Vz17g3qSGJGrl+J03BWHS1nt72ZvFHq80U7QTovyixQ="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -22,13 +22,8 @@
    "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
    "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
-  "com/github/ben-manes#gradle-versions-plugin/0.54.0": {
-   "jar": "sha256-GwK15/qy3AUq4vlHU+5tsezaQoE/dXGycpqURbROpdU=",
-   "module": "sha256-2WoCXAumonbmVKE4UxXPExZ9CN+2uQuwSQo5RTUvmsg=",
-   "pom": "sha256-WX6mffXE8mkYP1y+WZAa2cBuExeLVZHNII2bMwQZ2J8="
-  },
-  "com/github/ben-manes/versions#com.github.ben-manes.versions.gradle.plugin/0.54.0": {
-   "pom": "sha256-o07zaR8ZggeMe8ef2fuJojK3xzxFpYuBEVH+m/dgb+I="
+  "com/github/ben-manes/versions#com.github.ben-manes.versions.gradle.plugin/0.56.0": {
+   "pom": "sha256-39UljPTcwfSU7qm52tKut2mB4y7NiHLb1fflCfgFxgw="
   },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
@@ -77,6 +72,11 @@
    "jar": "sha256-bXp0TkAnZJ+7UIld+Ul9EJ+Yx2amNwYv6NLqu7MUC6Q=",
    "pom": "sha256-zPSjA0b1AnuUlqvVYpCsJtFZq/K+ZN8SZWEdyUALnWg="
   },
+  "io/github/ben-manes#gradle-versions-plugin/0.56.0": {
+   "jar": "sha256-x8+uhmoqhJq8RvD85JR7UxmdVVQGSN87e4EuLRkG8t8=",
+   "module": "sha256-uDy7rE9NFdFs/96eerfuVtUakZrQtMvqni7S8cCHWqw=",
+   "pom": "sha256-CbMH5cShQecq0W1yGOl5XGXj7OqpnIxHPFlo4/L0oDs="
+  },
   "io/opentelemetry#opentelemetry-bom/1.49.0": {
    "module": "sha256-7YtwXA8nXz623UslqH6t+Wa7cEWeDbC6bVTU2Odqr5E=",
    "pom": "sha256-RPy6c5ErlQ0+yIEp444DwYG5dfW17nPXureGaks3bFA="
@@ -313,27 +313,27 @@
    "module": "sha256-AvswZAF3mMdQ3rCVidSRwVKiV4YABa2fPVGGDDwKR1E=",
    "pom": "sha256-nPUl2KYUZbKRWAqgUepzRjfk/bohUTpjTGCKmr7htms="
   },
-  "org/hibernate/orm#hibernate-core/7.4.1.Final": {
-   "jar": "sha256-5L/n30I/NVXzIu77GrUfKN9DmERhDvdsNtkqhdSDAE4=",
-   "module": "sha256-l8HGVdq1lXSmtiC1yeloEBVSx6sFguHf81BVRdS8k6w=",
-   "pom": "sha256-8TAmIxp8caKPHMS3qw2eARxORazSsrQrGBhBUjgjEe4="
+  "org/hibernate/orm#hibernate-core/7.4.5.Final": {
+   "jar": "sha256-6JTArlYPADGIOi9cgZ4e8e4+FrLLyjHmMBoASHamfcc=",
+   "module": "sha256-OQPN+AKfCJ+iTj3mhlSnrUHeDpA30hevzYsrcv84nNc=",
+   "pom": "sha256-mFm0pTEmEYhA6ggBSgUnpcEFCF4L/+AF4CJMFPuWiEk="
   },
-  "org/hibernate/orm#hibernate-gradle-plugin/7.4.1.Final": {
-   "jar": "sha256-jmHj7K90N/HlAC9aRYcFWRpKqUB0eZfMIIUHbQ1UNsE=",
-   "module": "sha256-O19kx7+hC0m/HMdQavZqZHPOmyuFJwEPJcvc/yN6QnA=",
-   "pom": "sha256-GgFvF2QNTZQ4tXC+iU4CResovf+ShgTCPxWXlO3oL98="
+  "org/hibernate/orm#hibernate-gradle-plugin/7.4.5.Final": {
+   "jar": "sha256-A1qMUjKQjZGjzrLthorWAFWbSpohTftok3+RQPg4rto=",
+   "module": "sha256-cEzeODHjJSUIUyNRn+jCFay6kTv3O/UZq+YfepGamSY=",
+   "pom": "sha256-nfE7a0N2XSaoE4f7egwz/mTV6F8jEWLkCxHeYrmLyZM="
   },
-  "org/hibernate/orm#hibernate-platform/7.4.1.Final": {
-   "module": "sha256-ry/qECl3kQu3KE2OtoQUT5gEDFa0+DABILfT9Nwx6oI=",
-   "pom": "sha256-uoXtViIDz2n3M0m9XqUz4Q5fjL6KK5bzRzwqdfWy8jI="
+  "org/hibernate/orm#hibernate-platform/7.4.5.Final": {
+   "module": "sha256-+8Fd6Y6ZjdPrBD8aDqvik3ZH1kzjd867C1T2klCIgNw=",
+   "pom": "sha256-gbw+gp6ykSQ2cb8QKuYVCJjn5b3cCp4g5YBD3feXL2c="
   },
-  "org/hibernate/orm#hibernate-reveng/7.4.1.Final": {
-   "jar": "sha256-cnNdAEvbIhnP6v54CRlFG1KzJSQcwdaPKV2A07EgIi0=",
-   "module": "sha256-RcHh2vJJUslrrgeR6iXNVEgS4YT1jcEOmyyXa/8TYTI=",
-   "pom": "sha256-ZbtWZaKG+hcFDUfAlenmQPKR9uMz9XqV5TsSpBkf4Ls="
+  "org/hibernate/orm#hibernate-reveng/7.4.5.Final": {
+   "jar": "sha256-hzqOfkAYEUgOJCEWZMEIImpTppohvRcVgoWIH7J/XPc=",
+   "module": "sha256-VV0STT7KNYEgU6z5uwnvay9UOUBOjjORzL8J3pFBtyg=",
+   "pom": "sha256-fnRHwqQjepWSJImKLNxrWB3VESRgexEmbOqrvelwxVY="
   },
-  "org/hibernate/orm#org.hibernate.orm.gradle.plugin/7.4.1.Final": {
-   "pom": "sha256-kq2qSG5a51rKWbkmxocRh4fT7HAeVd0b5g8dZBZuPco="
+  "org/hibernate/orm#org.hibernate.orm.gradle.plugin/7.4.5.Final": {
+   "pom": "sha256-dfm8Kr80IvCucXL2JgDjwPl9Hn9JIwn2to3C7fcFJq0="
   },
   "org/jboss#jboss-parent/42": {
    "pom": "sha256-5BJ27+NQkFTLpBl7PWNgxR3Ve8ZA3eSM832vqkWgnDs="
@@ -355,28 +355,24 @@
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/kotlin#kotlin-bom/2.0.21": {
-   "pom": "sha256-1Ufg3iVCLZY+IsepRPO13pQ8akmClbUtv/49KJXNm+g="
+  "org/jetbrains/kotlin#kotlin-bom/2.4.10": {
+   "pom": "sha256-O6/jfBQqdSfxEHgjrWQ66y84kz2yBZR7n/IdXdMSjow="
   },
   "org/jetbrains/kotlin#kotlin-reflect/2.3.20": {
    "jar": "sha256-40b6PD/0RR9fcHoxKIf9TIVV2kjMFfqdsrqTwz+J+BM=",
    "pom": "sha256-iwC9L+srtVON85aVQXTZ3cDsVA00ElhjA1ObHpZVwzM="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.0.21": {
-   "module": "sha256-b134r2M2AKa5z7D8x2SvPVEZ83Zndne5G2rugWsdMKs=",
-   "pom": "sha256-X0As+413MZW5ZwUBJMnom1+EsXJGThiUkpeJv1xMLyk="
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.10": {
+   "module": "sha256-Xa9+3NbWMF0LASG+WXqdUElrq/0pkL32sI/XACWpTdE=",
+   "pom": "sha256-AG6dbnsq+nfK5w4W2Ak1yeaqv1r/WUOClXrgcV8tNoc="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.3.20": {
-   "module": "sha256-fV4z3nFM3ddQeGQgmMvL7pfBg5jQNLd9MrSwdLlQOTk=",
-   "pom": "sha256-/Xtj7fb31urrwWoYVgu7koszQlYepcnR92kZiw/puYg="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.4.10": {
+   "jar": "sha256-56j+fKzzucg49rP8sm391B+ERVGjumf9P5WaDZ1cC+8=",
+   "pom": "sha256-kk1NXVO8CbyNA8JiMZ3QG3/YdtQfTP4wlvWFxC/2qkg="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.0.21": {
-   "jar": "sha256-cS9IB2Dt7uSKhDaea+ifarUjdUCLsso74U72Y/cr7jE=",
-   "pom": "sha256-TXE+dTi5Kh15cX6nHPHQI1eoThFFDEbLkuMgee40224="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.0.21": {
-   "jar": "sha256-FcjArLMRSDwGjRaXUBllR0tw39gKx5WA7KOgPPUeSh0=",
-   "pom": "sha256-MQ1tXGVBPjEQuUAr2AdfyuP0vlGdH9kHMTahj+cnvFc="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.4.10": {
+   "jar": "sha256-CDRrf0z7pAwRORYcnzC2gZn0Jc7PO2PeZ4OAY/NKBcc=",
+   "pom": "sha256-O0/XwE1zlcr+fh4d7oSSYb/gPGjQVFlBjLNWBXUM2ic="
   },
   "org/jetbrains/kotlin#kotlin-stdlib/2.3.20": {
    "jar": "sha256-CuElBKUEDrrzdwOQhINCDRpWJN0dk/NXZl+Md8hIoB4=",
@@ -528,18 +524,21 @@
   "com/fasterxml/jackson#jackson-bom/2.21.2": {
    "pom": "sha256-vGxUnmMpJ7udigraIMhGe1AH07eXx/XbA6m2DR3lm+M="
   },
-  "com/fasterxml/jackson#jackson-bom/2.21.3": {
-   "pom": "sha256-BccqDyCuH9ec7X7SnP9y2yhC0WCXCn6gM06bX9BH1Zc="
-  },
   "com/fasterxml/jackson#jackson-bom/2.21.4": {
    "pom": "sha256-UqUOaWhqvUSJyWLbTBXzDuXMdzKEneYwGEXkZg2xoLc="
   },
+  "com/fasterxml/jackson#jackson-bom/2.22.1": {
+   "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
+  },
   "com/fasterxml/jackson#jackson-parent/2.19.2": {
    "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
   },
   "com/fasterxml/jackson#jackson-parent/2.21": {
    "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
   },
+  "com/fasterxml/jackson#jackson-parent/2.22": {
+   "pom": "sha256-fUWn77ad8ge+18xUuHoLsBLxCVLAlVcKJztJSF2g0Sk="
+  },
   "com/fasterxml/jackson/core#jackson-annotations/2.21": {
    "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
    "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
@@ -576,14 +575,10 @@
    "module": "sha256-tfFqD2+QAKRqYrGDBrs4d3vR7PxYLEya0FySjUUbpAI=",
    "pom": "sha256-Yk7J/FOOGmGJZN+p+M+TRENWB8WORagYN456ZD1OCbM="
   },
-  "com/github/gotson/nightcompress#nightcompress/1.1.1": {
-   "jar": "sha256-Fn1wXIxtJ4uuW1SoyQSFoCuAW1ewE5zbd7ciJEuADcI=",
-   "module": "sha256-QQCDIBGe66KxlP3irSoEme3bq7uMMizPnl6P/LQ5pVc=",
-   "pom": "sha256-NXBoyMc83Zv10/P3w3KPQ9mjq97qCnx5FguxdVgjN9s="
-  },
-  "com/google/code/findbugs#jsr305/3.0.2": {
-   "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
-   "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
+  "com/github/junrar#junrar/8.0.0": {
+   "jar": "sha256-pzX45sTbk5a10IzRNnHTg3gtJLFUaE+7KHP12xJqGBY=",
+   "module": "sha256-1Rmx8NodILbCEwBw3rLYkmgJOQpV0ZUscO/Jp8UiFc8=",
+   "pom": "sha256-5EYXeCr9HS5wLRwFDMRhvynzCk2OH6Wm482xNLDg+j8="
   },
   "com/google/errorprone#error_prone_annotations/2.49.0": {
    "jar": "sha256-OxAD5RuK5W/b18cQc+gdFoO5fmxN/1qRURZNWbdp0Tw=",
@@ -631,50 +626,50 @@
   "com/sun/istack#istack-commons/4.1.2": {
    "pom": "sha256-2Ig+twNkcB2uDjdEnIj9knUResPYYEDonxvj6dR+nJ0="
   },
-  "com/twelvemonkeys#twelvemonkeys/3.13.1": {
-   "pom": "sha256-MY7BaWEIe8rvIqNKm9IZSFShQGs9OQ2Cx0m91y4lyVg="
+  "com/twelvemonkeys#twelvemonkeys/3.14.0": {
+   "pom": "sha256-M0xrzQQ2jNM/+o5x0CKQm4ttyCVw0mDdSucYja+z16A="
   },
-  "com/twelvemonkeys/common#common-image/3.13.1": {
-   "jar": "sha256-xzjPU8Tv+gAwIDMwNI1zZ6YufSBV4UyS2E/VRpGeObI=",
-   "pom": "sha256-tyeSetxuzD1vdfSKMjm6c31jd3JMZm3QuUQQYCNOtSc="
+  "com/twelvemonkeys/common#common-image/3.14.0": {
+   "jar": "sha256-ntsa/TInjSCtZghpv6Wwonz5s1U7brP4/FGi/BMQm2Y=",
+   "pom": "sha256-IqKX41yKis1TjIcck3CPT9EFSvxriR75H3umPjmoMcY="
   },
-  "com/twelvemonkeys/common#common-io/3.13.1": {
-   "jar": "sha256-aNzw+f4KQF5jzfJeP4A1X2b61JYUpHwTfDbOuUagncY=",
-   "pom": "sha256-Byby7FJOzv0F5Zftd7/aJkofh58VrVbUOECLwKu+gp0="
+  "com/twelvemonkeys/common#common-io/3.14.0": {
+   "jar": "sha256-rgEwi9SMaOdvah92iAz39KOgBKqD145USN41ik2Vfo8=",
+   "pom": "sha256-Y475r12MSWdhHPRBha0yXL2KRnd08F0dzZ505Klxqqo="
   },
-  "com/twelvemonkeys/common#common-lang/3.13.1": {
-   "jar": "sha256-vKd/kVy1bz8jcpv2AkWBUuccfRRnqz2LmPqXfL1qooU=",
-   "pom": "sha256-5Bv56MQbFA6zVA7BPt99CT+A5TSyq7RVJdgrSyTB43Y="
+  "com/twelvemonkeys/common#common-lang/3.14.0": {
+   "jar": "sha256-jUUp1vVqAQvH4TDr/NrxS8EVhunZrmb23KZvkdp+r+8=",
+   "pom": "sha256-jegX03MKFQnd526uGV9iK2T00KojiA52ZPuKkJFfMfI="
   },
-  "com/twelvemonkeys/common#common/3.13.1": {
-   "pom": "sha256-f0f9iaYIU2FAQUVuhYQWUDEd8zSId4FJ9jeF3Pv7I+s="
+  "com/twelvemonkeys/common#common/3.14.0": {
+   "pom": "sha256-qmIEDLTmBwKEdX7DfiROyLXqRq3mBfaFm06A8aTV9kQ="
   },
-  "com/twelvemonkeys/imageio#imageio-bmp/3.13.1": {
-   "jar": "sha256-WnK8/gIR/8OFBzVoq0+daVrwZ0qA588k5V5rR9JicH8=",
-   "pom": "sha256-pLQJY2PHSbyFM1qxBuwtlHcNd8KmxuFSePjPmdHqAw8="
+  "com/twelvemonkeys/imageio#imageio-bmp/3.14.0": {
+   "jar": "sha256-CEVtZ47upO0O2AEp68saWkMVDizeY/hIifHnvQgUqeQ=",
+   "pom": "sha256-XkFHfFmbk5Jf/f/uuspzVhT9BdtXdV3FEV1/ALiw1Fw="
   },
-  "com/twelvemonkeys/imageio#imageio-core/3.13.1": {
-   "jar": "sha256-ZiqqW4cT3Ii+7stlKw6D85T6jBtD/L4vuEfVXmNbzac=",
-   "pom": "sha256-T5O0KfMsk8xzjkEXsuXSuGu5EinBUw+krMh24WLi2YA="
+  "com/twelvemonkeys/imageio#imageio-core/3.14.0": {
+   "jar": "sha256-obgytQkL1Gd2lvmZtcy4lU6YfrlnRjKmKGpt4rscPHg=",
+   "pom": "sha256-UnPQclBjOuGGzBMr/kM6555yVybUCW2OnSz2rHShxdI="
   },
-  "com/twelvemonkeys/imageio#imageio-jpeg/3.13.1": {
-   "jar": "sha256-C7A+xWF3njomrlMXZWCQ6bS663M07pn68rLt8MIz5hM=",
-   "pom": "sha256-UqMWPxijqr4ANlQEIBtWTIX9TeL763VY92npxzDqZtU="
+  "com/twelvemonkeys/imageio#imageio-jpeg/3.14.0": {
+   "jar": "sha256-r02/VS3Q5PGLcWBQEIgCTDoBaK+1wl9ylGHN+r8wG+k=",
+   "pom": "sha256-44g+uEtYOVgNUmjy18iqA3+0hHlIaoKokHHGA8eeLYY="
   },
-  "com/twelvemonkeys/imageio#imageio-metadata/3.13.1": {
-   "jar": "sha256-gTypnwrCbz4us4xT2J9hbJ0VM6MfyAqPqCs4YFqEzCs=",
-   "pom": "sha256-HNgh++a8LyhGF8iLKQnoCfOCySp9COupiRBjWNYXbtg="
+  "com/twelvemonkeys/imageio#imageio-metadata/3.14.0": {
+   "jar": "sha256-A3aPwBK9JXMjbagDCZq6aWHfspwZAQP5eQ/EmsJ/hME=",
+   "pom": "sha256-bAqZWI9o5QusoxcE/INrJBw+p0G92rdyL6eIPIJYFnc="
   },
-  "com/twelvemonkeys/imageio#imageio-tiff/3.13.1": {
-   "jar": "sha256-UqO4PprrpDwV+RwxpsLp+J1pi7IrIf97nOODKh7Ux0c=",
-   "pom": "sha256-JGNG0jd0rOvjGDl02hGUkQcl8+ZQPjJ2g4QWEEW+aP0="
+  "com/twelvemonkeys/imageio#imageio-tiff/3.14.0": {
+   "jar": "sha256-aKobShdtEkK55JM03xiOv7t8kgH2Bx3+QlANY0hiJLY=",
+   "pom": "sha256-wbbfQvnWQL6QdIJty2B7sKJlsKc7dIf4zspFIJ8lkcw="
   },
-  "com/twelvemonkeys/imageio#imageio-webp/3.13.1": {
-   "jar": "sha256-KXYUGvV6J4L7fh0YuJbtN9P14jGTQv24vcxzEuQ7BMQ=",
-   "pom": "sha256-/gj7ncbeZkLXrSypz3fZcxvKel9ae+hGb+389/4wBKc="
+  "com/twelvemonkeys/imageio#imageio-webp/3.14.0": {
+   "jar": "sha256-QOW4K5m95WiJ+BA0lhX5QDquag05zcJ8aJl1R3C7N1I=",
+   "pom": "sha256-AuDw3oPOMUH7keqE0Obts57R/nq6TqlRnk9+cCPCAsU="
   },
-  "com/twelvemonkeys/imageio#imageio/3.13.1": {
-   "pom": "sha256-JgL9Vntyb7HiyLAM5dxI6AdP+0m9ckPxrSv2FBOYZM4="
+  "com/twelvemonkeys/imageio#imageio/3.14.0": {
+   "pom": "sha256-uoFLwIzG3ZqQ1Dz+fY12BWoC10U6b/Qk8Qj1fTdcA+c="
   },
   "com/vaadin/external/google#android-json/0.0.20131108.vaadin1": {
    "jar": "sha256-37e64vQEz+C3K00jlEaYy3FrdmUXGBKgpND1kmwPrHk=",
@@ -702,8 +697,8 @@
   "io/grpc#grpc-bom/1.80.0": {
    "pom": "sha256-TSeZrEUt0sx+rCALuxbjenrHJxXXO/k0AABx9Fw0cEE="
   },
-  "io/grpc#grpc-bom/1.81.0": {
-   "pom": "sha256-f1HXvBXFyaFOI+W3MUKZzKcdMjuqba9rug/02A48Kyk="
+  "io/grpc#grpc-bom/1.82.2": {
+   "pom": "sha256-jZCmXRmcv3ID4XE6S6n5Z1Tw1Gz47mbB+8YrWqmgbYY="
   },
   "io/micrometer#micrometer-bom/1.16.4": {
    "pom": "sha256-MzctnkRE2kislUebqJKUK21O/ftHKZNcPV11MjfJfck="
@@ -733,12 +728,12 @@
   "io/netty#netty-bom/4.2.12.Final": {
    "pom": "sha256-Sx6sh5HJMaM9ni+4wINDJVLPh0adtBm30kNBeONPBww="
   },
-  "io/netty#netty-bom/4.2.13.Final": {
-   "pom": "sha256-Ua8kiRxINeMj5A2UFn+S5VdF50mA3VzogSX4xDvu7sQ="
-  },
   "io/netty#netty-bom/4.2.15.Final": {
    "pom": "sha256-58gySrJ2FALH0YkkAyDozH+IGKnRo70H2J+qYr5XAqI="
   },
+  "io/netty#netty-bom/4.2.16.Final": {
+   "pom": "sha256-WdUPXJUeZFXEdP5SYbfYSyxUa5wfxzl2+yzWbbWEkzg="
+  },
   "io/opentelemetry#opentelemetry-bom/1.55.0": {
    "module": "sha256-J2SqhUlah4ETphyqnkR7UXB/t1k2wrWAkaP2T2li5QE=",
    "pom": "sha256-lOb2mNGpfIJE827cZc8JBjbRI/fQCnFyQ21A9KkIGaw="
@@ -965,8 +960,8 @@
   "org/apache/logging/log4j#log4j-bom/2.25.4": {
    "pom": "sha256-cxPTOftjKoYQ4RQLMpD8JNY3Q7mqYl4qC9Wd7UCjrlQ="
   },
-  "org/apache/logging/log4j#log4j-bom/2.26.0": {
-   "pom": "sha256-1K8Y0C3O/GV/Wkl/M5wUuf3lVGhsfIHF+Acr4WXbdXg="
+  "org/apache/logging/log4j#log4j-bom/2.26.1": {
+   "pom": "sha256-RBWtGJ3QTbVJWKQ+I7N8w5eh7e6eiIIUuL1H++gZBy4="
   },
   "org/apache/logging/log4j#log4j-to-slf4j/2.25.4": {
    "jar": "sha256-17ePwKqqXoraOIsp1xiwqxh+USllvtCyWbtKspnxPbI=",
@@ -982,12 +977,12 @@
   "org/apache/pulsar#pulsar-bom/4.2.2": {
    "pom": "sha256-AU4/kYIglgrJbzHbK0ZviattarcfM+duESIbcqP3C/0="
   },
-  "org/apache/tika#tika-core/3.3.1": {
-   "jar": "sha256-nyLNz55kjrMBUlyreL8yXs43DGXCDpYe+h1qvCaYX8A=",
-   "pom": "sha256-b8fZspK9s+HxAWGpxmDqVCLamhegKaYz/3NCNtREk7g="
+  "org/apache/tika#tika-core/3.3.2": {
+   "jar": "sha256-hNDytq3Sm5c1kRNJmh4efBDfv6HkEMEi0WPIPz/FNZs=",
+   "pom": "sha256-K6Uzose7hxg5nWPBy0tt4837EZz8URLG6Yf6ojia72M="
   },
-  "org/apache/tika#tika-parent/3.3.1": {
-   "pom": "sha256-83yZSqOFFJDktNhYFtGUe1N/YppY8LjApb+vQkZ7EAI="
+  "org/apache/tika#tika-parent/3.3.2": {
+   "pom": "sha256-ZYx/1RZI25RmgJs8cpXLtWAfVuOdiVl2Q1x1Fj4oPn0="
   },
   "org/apache/tomcat/embed#tomcat-embed-core/11.0.22": {
    "jar": "sha256-eM1818EEtrhxQsGwvZAuHOAFsCRcPO+ooGdZFIlHIAs=",
@@ -1072,15 +1067,15 @@
   "org/flywaydb#flyway-mysql/12.4.0": {
    "pom": "sha256-WUXgBppvDsHVSgCEIXfgc7Trxf2XesaKmfzoMm8nF2U="
   },
-  "org/flywaydb#flyway-mysql/12.9.0": {
-   "jar": "sha256-l1LtPx8gxbOuDIx4iTF6co+pcQwrgjrb/p9d2AJ49WU=",
-   "pom": "sha256-PBeWTSwvbjGAWMNyUPKfi2kimeFU9+0on8ptLk/zQn8="
+  "org/flywaydb#flyway-mysql/13.0.0": {
+   "jar": "sha256-0lBKKoHYB3vW+XiRvXNBktRIJKagHGJkE+pKGT2MCeU=",
+   "pom": "sha256-eMJChdAMUCVGRtqM4tu9AEYnBYFQ7faBmu/2pHCd8Ds="
   },
   "org/flywaydb#flyway-parent/12.4.0": {
    "pom": "sha256-cHZ9gng+4U4KwLe+eKaOvZIwjJvr5cP4kl0k20rFQIg="
   },
-  "org/flywaydb#flyway-parent/12.9.0": {
-   "pom": "sha256-yTluMIVVO434k8w/kqAcyyXX5JJe5lOThC+Cpu1lUHw="
+  "org/flywaydb#flyway-parent/13.0.0": {
+   "pom": "sha256-NH+77e2hvcfnc+cvuYTEyCoivfXRs+JyrIh3r6M+QPY="
   },
   "org/freemarker#freemarker/2.3.34": {
    "jar": "sha256-mp+5HNZBmSMuscqXZhSKXTDviUS+X6wFEBj5bHDI9qM=",
@@ -1117,18 +1112,18 @@
   "org/glassfish/jersey#jersey-bom/4.0.2": {
    "pom": "sha256-EjPg0OV9fSCzEd5GNk9hF4LQlqMkpPtKzEDFUVehguc="
   },
-  "org/grimmory#epub4j-core/1.4.0": {
-   "jar": "sha256-QvpCH1P3LM/Vu+9pWL7ycV0pV5hETRuH9wr67C+FzHE=",
-   "module": "sha256-V74Em3d/xhmNKnja8gHbOeKV09G7DLvnuMUYrNYonIU=",
-   "pom": "sha256-EjmyjUZdaaIROO1xI4sFA326dWEQRln06rDUoGd7aV8="
+  "org/grimmory#epub4j-core/1.5.0": {
+   "jar": "sha256-c+WbiUftO77JygjcA4o8JFMYpdMiYVkJj+Iz64DGpDQ=",
+   "module": "sha256-ZotB3bD4PId4ObAahlJi9xRzsUk1wNhN4PkvAHUwYKE=",
+   "pom": "sha256-GGhKfPHMeqi8lFux2MtqOg4iRBntYc88QlBkDx3bCXY="
   },
-  "org/grimmory#epub4j-native/1.4.0": {
+  "org/grimmory#epub4j-native/1.5.0": {
    "jar": "sha256-em1WggouwxxOTKX51CXsIYC53QFRw1nzx4BFedX7OUo=",
-   "module": "sha256-r1NCd8NtZW/QnLgvFG2SS5KNnmpsrggJbJ0Wr5RWPFA=",
-   "pom": "sha256-sXJRvamyEHYDtzn3QHNIPPaeZnFMjAW05O54NFFlp6Q="
+   "module": "sha256-EGoQd1EARPGMqMHPlLnKOVlB7Rjmeq6HY+0r7Y8pUTs=",
+   "pom": "sha256-osgs49zS2siGr8JGY1GCNOlCFflNBShvY4qrHxyjoO0="
   },
-  "org/grimmory#epub4j-native/1.4.0/linux-x86_64": {
-   "jar": "sha256-rO7106fa/hz0KKEteyyBCMITKh0ajRuBhkZORcLyDio="
+  "org/grimmory#epub4j-native/1.5.0/linux-x86_64": {
+   "jar": "sha256-kpQ/KPIdEgHF87q6seW0TsgQ6eHoPp0TR3gdQjBZAG8="
   },
   "org/grimmory#pdfium4j/1.2.0": {
    "jar": "sha256-35+Rv4Kck0GC0hYRqDUeDK7fb/DUGo+98G1gMFU+nQ8=",
@@ -1153,14 +1148,22 @@
    "pom": "sha256-nPUl2KYUZbKRWAqgUepzRjfk/bohUTpjTGCKmr7htms="
   },
   "org/hibernate/orm#hibernate-core/7.4.1.Final": {
-   "jar": "sha256-5L/n30I/NVXzIu77GrUfKN9DmERhDvdsNtkqhdSDAE4=",
    "module": "sha256-l8HGVdq1lXSmtiC1yeloEBVSx6sFguHf81BVRdS8k6w=",
    "pom": "sha256-8TAmIxp8caKPHMS3qw2eARxORazSsrQrGBhBUjgjEe4="
   },
+  "org/hibernate/orm#hibernate-core/7.4.5.Final": {
+   "jar": "sha256-6JTArlYPADGIOi9cgZ4e8e4+FrLLyjHmMBoASHamfcc=",
+   "module": "sha256-OQPN+AKfCJ+iTj3mhlSnrUHeDpA30hevzYsrcv84nNc=",
+   "pom": "sha256-mFm0pTEmEYhA6ggBSgUnpcEFCF4L/+AF4CJMFPuWiEk="
+  },
   "org/hibernate/orm#hibernate-platform/7.4.1.Final": {
    "module": "sha256-ry/qECl3kQu3KE2OtoQUT5gEDFa0+DABILfT9Nwx6oI=",
    "pom": "sha256-uoXtViIDz2n3M0m9XqUz4Q5fjL6KK5bzRzwqdfWy8jI="
   },
+  "org/hibernate/orm#hibernate-platform/7.4.5.Final": {
+   "module": "sha256-+8Fd6Y6ZjdPrBD8aDqvik3ZH1kzjd867C1T2klCIgNw=",
+   "pom": "sha256-gbw+gp6ykSQ2cb8QKuYVCJjn5b3cCp4g5YBD3feXL2c="
+  },
   "org/hibernate/validator#hibernate-validator/9.1.0.Final": {
    "jar": "sha256-Teogx4DRLorW4f59aVRgr3T4Zo3561iRCZGRkZRBIYg=",
    "pom": "sha256-1XS291wE5USxv3YAcMLvuDnfufY0SNN19Z/dB+QM4JQ="
@@ -1266,9 +1269,9 @@
    "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
    "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
   },
-  "org/junit#junit-bom/5.14.3": {
-   "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
-   "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
+  "org/junit#junit-bom/5.14.4": {
+   "module": "sha256-il6Y0THefXqtse6Iv9htZuYqfC4qQHSjskmLA9I262Q=",
+   "pom": "sha256-Vwbo8poKB/Vu+76koGcHk0FBlLuNJNgUO6Hnh6LzKFY="
   },
   "org/junit#junit-bom/5.7.0": {
    "module": "sha256-Jd5FSzrdZ2VNZpG1PedZO1ApZ7X/VJVHsQTXlh8aUr0=",
@@ -1930,14 +1933,14 @@
   "software/amazon/awssdk#aws-sdk-java-pom/2.21.1": {
    "pom": "sha256-CtaQyeHoWC81+y8gPj+2POToxGsLRNxVja1U9Wia/70="
   },
-  "software/amazon/awssdk#aws-sdk-java-pom/2.44.9": {
-   "pom": "sha256-tz7olke/St2cFf8pI/6g4KF+JkImqMqBZKaaI6a1/nA="
+  "software/amazon/awssdk#aws-sdk-java-pom/2.47.5": {
+   "pom": "sha256-XoRP6ijkgFEQbNCHiqopwePASZ/oNoiq18XRpCY29OQ="
   },
   "software/amazon/awssdk#bom/2.21.1": {
    "pom": "sha256-NeOKrfa2CjN8mPxV2RpXfCtUfvFZNKF8LH+k5LnRIx4="
   },
-  "software/amazon/awssdk#bom/2.44.9": {
-   "pom": "sha256-yWgMR9THzK/PyFTnTgeu9DUejRvFf+hp7xAdj89F9DY="
+  "software/amazon/awssdk#bom/2.47.5": {
+   "pom": "sha256-0LuDTOsSIpzbtgp/PRdEtf8uGTECtni/4H8nLzMpF48="
   },
   "tools/jackson#jackson-base/3.1.4": {
    "pom": "sha256-fZGrdBvITsjqRhIwgROkBPRd1xuRQzmF3SxMeErwVHk="
@@ -1948,8 +1951,8 @@
   "tools/jackson#jackson-bom/3.1.4": {
    "pom": "sha256-LDuEZyWVFPJJQewb1DhjxhKQRfZTrQamcAJaqEgekE4="
   },
-  "tools/jackson#jackson-bom/3.2.0": {
-   "pom": "sha256-2ZTDY+oEzzg0BfcYgL3/j/C/elMXjjNb5a7Lx+N9s6o="
+  "tools/jackson#jackson-bom/3.2.1": {
+   "pom": "sha256-ZePtviNwUEDPUq6cXZ8Wv+aA9ZeBt+0dTiwfOlLhq48="
   },
   "tools/jackson/core#jackson-core/3.1.4": {
    "jar": "sha256-O9oc1u/wqNR738rq58K9UxHWyO1JTvXz5RApu0Sqm98=",
diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
index cd4586a612d0..676a47d08fe2 100644
--- a/pkgs/by-name/gr/grimmory/package.nix
+++ b/pkgs/by-name/gr/grimmory/package.nix
@@ -13,13 +13,13 @@
   writeText,
 }:
 let
-  version = "3.2.4";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "grimmory-tools";
     repo = "grimmory";
     rev = "v${version}";
-    hash = "sha256-RiERszsb/oGsXja6EWoGSVGQ0T2KIfWBXqnDOFcoiQU=";
+    hash = "sha256-PO+JVYQPKtoY4oxkd/TGrT0L2/Mm1rI65fj5Zg3iCbw=";
   };
 
   frontend = stdenvNoCC.mkDerivation (finalAttrs: {
@@ -43,7 +43,7 @@ let
         ;
       pnpm = pnpm_11;
       fetcherVersion = 4;
-      hash = "sha256-5EtJ1muaMX4asa43MS0xbbYiS2BGOC9RIpkiwwFIB98=";
+      hash = "sha256-pVPxfIUD2euFh7myOx2lwleWdM15myfBfiCbYNfYACY=";
     };
 
     env = {
