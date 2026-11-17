From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plantuml: 1.2026.9 -> 1.2026.10
Date: Tue, 17 Nov 2026 14:58:39 +0000
Message-ID: <589549.patch.3bb84da1bbe5@nixpkgs.nixlore.dev>
In-Reply-To: <589549@nixpkgs.nixlore.dev>
References: <589549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589549/commits/3bb84da1bbe5c9c1c510ae83391861596a68e87c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plantuml/deps.json   | 84 ++++++++++++----------------
 pkgs/by-name/pl/plantuml/package.nix |  4 +-
 2 files changed, 37 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/pl/plantuml/deps.json b/pkgs/by-name/pl/plantuml/deps.json
index 03d7cbf00f94..6c8949f4d3f4 100644
--- a/pkgs/by-name/pl/plantuml/deps.json
+++ b/pkgs/by-name/pl/plantuml/deps.json
@@ -21,23 +21,23 @@
    "module": "sha256-odP1Wo5FZ29u3RbZV+PJZhFwMbBowcX6bVoOjgYFj/E=",
    "pom": "sha256-g3hMiCuNZ54y7T9KjrFNLyxQWYBKd0oCKqOICrWJE1Q="
   },
-  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.14": {
+  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.17": {
    "jar": "sha256-aCpHXQmzrBFSZysvcGyI9UtgSPbIijOmll973yTagEo=",
-   "module": "sha256-021TUaJMfAhrcJsfhtTzakIPVHb8siRqrPacB8pPbFI=",
-   "pom": "sha256-ZnAtqFEuQhBR5mXSo3K2o+d5MsORAt4ardAiBR8OR6g="
+   "module": "sha256-N88ASc3C5YbhmnxKuz2YAxBarMuW17mgfNXtNNzkikw=",
+   "pom": "sha256-8piz9w6bIbwttav/bj/USNeTEN95LizElYuNN2M1ZE4="
   },
-  "org/graalvm/buildtools#native-gradle-plugin/1.1.14": {
-   "jar": "sha256-UU81p2yOq+LA7GZoNR+QNgYn9kJYyoKkc/4zCzagQW0=",
-   "module": "sha256-/d1eJP7GYLqbrlD2x8VGb9QABrzWnuM8ON3nGsS+AlY=",
-   "pom": "sha256-pTjnmsPBRmjBed9HlzyvAnc80sL5WAm84UheZHXwXxY="
+  "org/graalvm/buildtools#native-gradle-plugin/1.1.17": {
+   "jar": "sha256-OPiM8ipPTjhRjgnsbvpn4xv2cBHL5zynLsNCyBGIl6c=",
+   "module": "sha256-DUQCUTXWA9uUUr+ohzk/91JK+EP8DNIwtDSRDgpwyIM=",
+   "pom": "sha256-FLzUo2S1E7Pq1GOBgvgWR6aaepu19+k/femRzGQG0Hc="
   },
-  "org/graalvm/buildtools#utils/1.1.14": {
-   "jar": "sha256-3TsYAlSpCQ/PfRqvMHQ4iWRe4FeUhG5j2nx6ob2ykqk=",
-   "module": "sha256-Gvfsl5H5ksekoJgytz7rPyAoNg+MaFqA/3cdwwEIOgw=",
-   "pom": "sha256-IFgf1ZYpKMeMBz0VQsGR9DGCPEUaWfiYklsSGdIkWxo="
+  "org/graalvm/buildtools#utils/1.1.17": {
+   "jar": "sha256-6rSgR/mt2D8Lr1MndmD7jAv8w+hbEGTrWUPDcDdRsNg=",
+   "module": "sha256-Y/r8IMX4sTCrmG5MHib56PiRpAMwaKBqICkylSYiUYA=",
+   "pom": "sha256-WtdVowkIzu5tofeik06VdD9O497qZSdFbyCndgoEFGk="
   },
-  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.14": {
-   "pom": "sha256-nYnPhoXsdozTtq2Si5ANI1TTrcCLyW2Noa5Dv1FTWbw="
+  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.17": {
+   "pom": "sha256-ThSIAg2YBrZ3BuaBK0f0hp+/ixKV1LNfYlBZAae5V/E="
   },
   "org/gradle/kotlin#gradle-kotlin-dsl-plugins/5.2.0": {
    "jar": "sha256-SKlcMPRlehDfloYC01LJ2GTZemYholfoFQjINWDE/q4=",
@@ -163,6 +163,28 @@
    "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
    "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
   },
+  "org/junit#junit-bom/6.0.3": {
+   "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
+   "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
+  },
+  "org/sonarqube#org.sonarqube.gradle.plugin/7.5.0.8588": {
+   "pom": "sha256-TFqf9fJ2+m/19C7ONyVoTXR4DthGzvlr4HGPu/Oos8E="
+  },
+  "org/sonarsource/parent#parent/87.0.0.3057": {
+   "pom": "sha256-SIhGuuTYfQ9+7d8wCbFWp/wE+Ac3u02CdLd3s1OXc4k="
+  },
+  "org/sonarsource/scanner/gradle#sonarqube-gradle-plugin/7.5.0.8588": {
+   "jar": "sha256-aZuEb/bCL2XAyTwowYzzMScwiTZcogEfxFssaSmqvtI=",
+   "module": "sha256-COowJiZQR4npvb6bmtIvt4M35hyJLdid7gsCiW49Zvg=",
+   "pom": "sha256-VILlLRF29QKlIHxKsOcdb0ALpTlU4X/QOFcEt7ZYIg8="
+  },
+  "org/sonarsource/scanner/lib#sonar-scanner-java-library-parent/4.2.1.1698": {
+   "pom": "sha256-tOUq3lYiI4L3H90qBlMTuqiKz6z2NqFrH29ZMBB2In0="
+  },
+  "org/sonarsource/scanner/lib#sonar-scanner-java-library-shaded/4.2.1.1698": {
+   "jar": "sha256-ABmVG54HBNMdNmtOxDYgolKZJtIMJLoi0T1SqD0kSCM=",
+   "pom": "sha256-JtY347TQ6jqHRBetpMgekFK+larmpRiJlstHB6ta7Ww="
+  },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
   },
@@ -256,17 +278,6 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "com/aayushatharva/brotli4j#brotli4j-parent/1.23.0": {
-   "pom": "sha256-5TlsKNdKDCcmKur845HDWh5CD6FdbrpqKrQmn0Azzyk="
-  },
-  "com/aayushatharva/brotli4j#brotli4j/1.23.0": {
-   "jar": "sha256-X88TrXjQcxnMUHRl3PYcvD7+6fRcmuHEKpkCQUaWvAs=",
-   "pom": "sha256-/Y9R1jfLNL7YG4lY8m5cQdy+TInwctkd68LsDayglb8="
-  },
-  "com/aayushatharva/brotli4j#service/1.23.0": {
-   "jar": "sha256-fymNRNu3aIQZ8Bee4d+g5ENmMycrBdOKX686K40IaXs=",
-   "pom": "sha256-ayiyQncMtQgQOoVWFbsflqD8Y5iMJqFrlhVglqXZCi4="
-  },
   "com/fasterxml#oss-parent/75": {
    "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
   },
@@ -284,16 +295,6 @@
    "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
    "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
-  "com/github/davidmoten#sonatype-parent/0.1": {
-   "pom": "sha256-9Q5Goo6n4j+EMErZ/xsqWJskdSy0R9nq7eb1r4T56s4="
-  },
-  "com/github/librepdf#openpdf-parent/3.0.5": {
-   "pom": "sha256-SpspKA3GcOxIkfVPr3R6KVUU5nJ6nrXsgDEp9pnSXu8="
-  },
-  "com/github/librepdf#openpdf/3.0.5": {
-   "jar": "sha256-KnDGAkuxC2GStLkdi7WB3iS3dqeZow71uHdI5UrKIUQ=",
-   "pom": "sha256-taT+ZEgeTRD7mpnuLQ9XSb0P2WQM5+jFTvjeuuk7R6Q="
-  },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
@@ -932,21 +933,6 @@
    "jar": "sha256-k4otCP5UBQ12ELlE2N3DoJNVcQ2ea+CqyDjbwE6aKCU=",
    "pom": "sha256-tsqj6301vXVu1usKKoGGi408D29CJE/q5BdgrGYwbYc="
   },
-  "org/scilab/forge#jlatexmath-font-cyrillic/1.0.7": {
-   "jar": "sha256-GgFQ5L5k24jCUN/0H1kzSfVfDJz9uOOUM/Fbpz7NIbg=",
-   "pom": "sha256-kburwRXaL3ZznId52afCXWmNjI5/CRCrqgehNwO2oi0="
-  },
-  "org/scilab/forge#jlatexmath-font-greek/1.0.7": {
-   "jar": "sha256-zdx+fm8+f/BDTIpIBercPp3IBFfVgtGcNpnmqu6PavI=",
-   "pom": "sha256-Y4k7Qay6GJQvIt8WO5Cex5yqLzRxjXvmJEeNQ7P6/mo="
-  },
-  "org/scilab/forge#jlatexmath-parent/1.0.7": {
-   "pom": "sha256-1dUNpkwZJfPGVwiUI2nakFsYSyIBB5ueJntlLWM5Beg="
-  },
-  "org/scilab/forge#jlatexmath/1.0.7": {
-   "jar": "sha256-bQTDhD/JjS7qm6TP8L57gFQMp1xaTgs0Y/0SGcSMxl0=",
-   "pom": "sha256-w7H6Icz/7VRUA6U8EPte8MoMrT+ZCLIASoIjaItyLcg="
-  },
   "org/slf4j#slf4j-api/1.7.32": {
    "jar": "sha256-NiT4R0wa9G11+YvAl9eGSjI8gbOAiqQ2iabhxgHAJ74=",
    "pom": "sha256-ABzeWzxrqRBwQlz+ny5pXkrri8KQotTNllMRJ6skT+U="
diff --git a/pkgs/by-name/pl/plantuml/package.nix b/pkgs/by-name/pl/plantuml/package.nix
index 4b49abccdea8..3d75feeacad3 100644
--- a/pkgs/by-name/pl/plantuml/package.nix
+++ b/pkgs/by-name/pl/plantuml/package.nix
@@ -14,13 +14,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "plantuml";
-  version = "1.2026.9";
+  version = "1.2026.10";
 
   src = fetchFromGitHub {
     owner = "plantuml";
     repo = "plantuml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zJyfQW/1cdf+4lwjly/SgdqQYkTwVQnCiW7NPbhAa/w=";
+    hash = "sha256-868MLcmE3q1LhZtRXIFZNxO8vJttpFtPAYhw9jrgtP4=";
   };
 
   nativeBuildInputs = [
