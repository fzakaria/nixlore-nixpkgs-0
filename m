From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastddsgen: 4.3.0 -> 4.3.1
Date: Thu, 03 Dec 2026 20:35:41 +0000
Message-ID: <597201.patch.dfa6d654b9c5@nixpkgs.nixlore.dev>
In-Reply-To: <597201@nixpkgs.nixlore.dev>
References: <597201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597201/commits/dfa6d654b9c56753d287dd6b3655ee85e65b8384
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8cfd5e665c6f6a4c3329d488560d3db65a2adb3d)
---
 pkgs/by-name/fa/fastddsgen/deps.json   | 33 ++++++--------------------
 pkgs/by-name/fa/fastddsgen/package.nix |  8 +++----
 2 files changed, 10 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/fa/fastddsgen/deps.json b/pkgs/by-name/fa/fastddsgen/deps.json
index c73c3e1c28af..c4917f614b4b 100644
--- a/pkgs/by-name/fa/fastddsgen/deps.json
+++ b/pkgs/by-name/fa/fastddsgen/deps.json
@@ -76,38 +76,19 @@
    "module": "sha256-eI2j5KuAQTvLYylRt/cNtrhRrynQskIowFIcKue1cAI=",
    "pom": "sha256-5AYKI9RxXTF6it+vKcZC1O+pgxhANROv0u7pklwAJYs="
   },
-  "org/openjdk/nashorn#nashorn-core/15.4": {
-   "jar": "sha256-b4FuhN/WOoHU6qeCnAgze7r/PsaD/zv2u9kNAXoA3G8=",
-   "pom": "sha256-aan3ueR+zPR7vO5yGtT7A5yn2bZQF05thgKq23flrCM="
+  "org/mozilla#rhino-engine/1.7.14": {
+   "jar": "sha256-lh7ZuzQkGdbL+aIGRQjDWemiXNY2GCAwWEsbdCw/mSg=",
+   "pom": "sha256-DkOAk7KHqS+G/i/klJiZf2bmuvClfBnCwSlCUzK/azE="
+  },
+  "org/mozilla#rhino/1.7.14": {
+   "jar": "sha256-ySkLDYAb8Nu7xEM44Pdpt2UKDF0E5rsa64V3XAIRsAM=",
+   "pom": "sha256-lGAigyz7gmXOwesb8+GGV/sGEoHuN18XlXLfMgU6+BI="
   },
   "org/opentest4j#opentest4j/1.3.0": {
    "jar": "sha256-SOLfY2yrZWPO1k3N/4q7I1VifLI27wvzdZhoLd90Lxs=",
    "module": "sha256-SL8dbItdyU90ZSvReQD2VN63FDUCSM9ej8onuQkMjg0=",
    "pom": "sha256-m/fP/EEPPoNywlIleN+cpW2dQ72TfjCUhwbCMqlDs1U="
   },
-  "org/ow2#ow2/1.5": {
-   "pom": "sha256-D4obEW52C4/mOJxRuE5LB6cPwRCC1Pk25FO1g91QtDs="
-  },
-  "org/ow2/asm#asm-analysis/7.3.1": {
-   "jar": "sha256-Rrio79S5T6y1q0s1r+MO4FRq56Q9LGTm3vVsLxaP76U=",
-   "pom": "sha256-be7rsjbIAyhFrcO3XuWrEiPr1T5M8+hTQsMTvaBtVH8="
-  },
-  "org/ow2/asm#asm-commons/7.3.1": {
-   "jar": "sha256-h82Ls8a/a8uzP8pIBgxQZfZuv2o9fem/GL/1G88Vbrw=",
-   "pom": "sha256-2jEe/3FqEUJ8JCS1iFvR+0lC2QNml2zW1aVae6DfWkA="
-  },
-  "org/ow2/asm#asm-tree/7.3.1": {
-   "jar": "sha256-+RpKiqhoxcRmW7T9E0AZqR+fi5IWUn+6KV48i1Qit4s=",
-   "pom": "sha256-yrFmzVNdMJgzasVcG2du7WYxZbWG+gPXmWBSO+0f8Ew="
-  },
-  "org/ow2/asm#asm-util/7.3.1": {
-   "jar": "sha256-GCEoWSdC7UiDrIK/IF8Te2v74SNMaOb+sTdZ51qFtyk=",
-   "pom": "sha256-DzYMMOEoeTfh1C/txvrWmCT9Vl5P//7RQS7I2HMD+8o="
-  },
-  "org/ow2/asm#asm/7.3.1": {
-   "jar": "sha256-L2fhHO7IGevYjd7lMAq6aZscurLiDCLpfPAn076TlZs=",
-   "pom": "sha256-6s3NUA1lJ+ljiI2u2jGSPkvCQaJUJNzDisyi5gHn/eI="
-  },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
   },
diff --git a/pkgs/by-name/fa/fastddsgen/package.nix b/pkgs/by-name/fa/fastddsgen/package.nix
index be8fec01724c..d5b3829f498b 100644
--- a/pkgs/by-name/fa/fastddsgen/package.nix
+++ b/pkgs/by-name/fa/fastddsgen/package.nix
@@ -10,16 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastddsgen";
-  version = "4.3.0";
+  version = "4.3.1";
 
   src = fetchFromGitHub {
     owner = "eProsima";
     repo = "Fast-DDS-Gen";
-    # Version 4.3.0 has an extra .0 in the git tag.
-    # TODO Remove .0 for later releases if needed.
-    tag = "v${finalAttrs.version}.0";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-yh92JYJFJVp2/rDpz9eAUlNDhtRoRHgCIRYfrADfA/c=";
+    hash = "sha256-BCih45l6t3DlmNnWNIhCe6ou8cWpVlgkGh4nUmGXq4w=";
   };
 
   nativeBuildInputs = [
