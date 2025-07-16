From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JDK: Nixpkgs JDK metadata "dashboard" utility
Date: Wed, 16 Jul 2025 22:11:01 +0000
Message-ID: <425860.c3081355973@nixpkgs.nixlore.dev>
In-Reply-To: <425860@nixpkgs.nixlore.dev>
References: <425860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425860#issuecomment-3081355973
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the current versions of each package, which ones are EOL

I think we mostly adhere to upstream [EOL dates](https://endoflife.date/) for that.

Also, `nix search nixpkgs openjdk` comes very close to what you want I think (and of course also https://search.nixos.org/packages?channel=25.05&show=openjdk8-bootstrap shows a lot of information):
```ShellSession
$ nix search nixpkgs openjdk
* legacyPackages.x86_64-linux.adoptopenjdk-icedtea-web (1.8.8)
  Java web browser plugin and an implementation of Java Web Start
evaluation warning: The package set `androidndkPkgs_23b` has been renamed to `androidndkPkgs_23`.

* legacyPackages.x86_64-linux.corretto11 (11.0.26.4.1)
  Amazon's distribution of OpenJDK

* legacyPackages.x86_64-linux.corretto17 (17.0.14.7.1)
  Amazon's distribution of OpenJDK

* legacyPackages.x86_64-linux.corretto21 (21.0.6.7.1)
  Amazon's distribution of OpenJDK
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information

* legacyPackages.x86_64-linux.jdk (21.0.7+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk11 (11.0.27+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk11_headless (11.0.27+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk17 (17.0.15+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk17_headless (17.0.15+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk21 (21.0.7+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk21_headless (21.0.7+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk23 (23.0.2+7)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk23_headless (23.0.2+7)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk24 (24.0.1+9)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk24_headless (24.0.1+9)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk8 (8u442-b06)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk8_headless (8u442-b06)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jdk_headless (21.0.7+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jetbrains.jdk (21.0.6-b895.109)
  OpenJDK fork to better support Jetbrains's products

* legacyPackages.x86_64-linux.jetbrains.jdk-no-jcef (21.0.6-b895.109)
  OpenJDK fork to better support Jetbrains's products

* legacyPackages.x86_64-linux.jetbrains.jdk-no-jcef-17 (17.0.11-b1207.24)
  An OpenJDK fork to better support Jetbrains's products.

* legacyPackages.x86_64-linux.jre (21.0.7+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jre11_minimal (11.0.27+6)
  Minimal JRE for OpenJDK 11.0.27+6

* legacyPackages.x86_64-linux.jre17_minimal (17.0.15+6)
  Minimal JRE for OpenJDK 17.0.15+6

* legacyPackages.x86_64-linux.jre21_minimal (21.0.7+6)
  Minimal JRE for OpenJDK 21.0.7+6

* legacyPackages.x86_64-linux.jre8 (8u442-b06)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jre8_headless (8u442-b06)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jre_headless (21.0.7+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.jre_minimal (21.0.7+6)
  Minimal JRE for OpenJDK 21.0.7+6

* legacyPackages.x86_64-linux.nixpkgs-openjdk-updater (0.1.0)
  Updater for Nixpkgs OpenJDK packages

* legacyPackages.x86_64-linux.openjdk (21.0.7+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk11 (11.0.27+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk11-bootstrap (11.0.27)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.openjdk11_headless (11.0.27+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk17 (17.0.15+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk17-bootstrap (17.0.15)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.openjdk17_headless (17.0.15+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk21 (21.0.7+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk21_headless (21.0.7+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk23 (23.0.2+7)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk23_headless (23.0.2+7)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk24 (24.0.1+9)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk24_headless (24.0.1+9)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk8 (8u442-b06)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk8-bootstrap (8.0.452)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.openjdk8_headless (8u442-b06)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.openjdk_headless (21.0.7+6)
  Open-source Java Development Kit

* legacyPackages.x86_64-linux.semeru-bin (21.0.3)
  IBM Semeru Runtime, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.semeru-bin-11 (11.0.23)
  IBM Semeru Runtime, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.semeru-bin-17 (17.0.9)
  IBM Semeru Runtime, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.semeru-bin-21 (21.0.3)
  IBM Semeru Runtime, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.semeru-bin-8 (8.0.412)
  IBM Semeru Runtime, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.semeru-jre-bin (21.0.3)
  IBM Semeru Runtime, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.semeru-jre-bin-11 (11.0.23)
  IBM Semeru Runtime, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.semeru-jre-bin-17 (17.0.9)
  IBM Semeru Runtime, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.semeru-jre-bin-21 (21.0.3)
  IBM Semeru Runtime, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.semeru-jre-bin-8 (8.0.412)
  IBM Semeru Runtime, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-bin (21.0.7)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-bin-11 (11.0.27)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-bin-17 (17.0.15)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-bin-21 (21.0.7)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-bin-23 (23.0.2)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-bin-24 (24.0.1)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-bin-8 (8.0.452)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-jre-bin (21.0.7)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-jre-bin-11 (11.0.27)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-jre-bin-17 (17.0.15)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-jre-bin-21 (21.0.7)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-jre-bin-23 (23.0.2)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-jre-bin-24 (24.0.1)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.temurin-jre-bin-8 (8.0.452)
  Eclipse Temurin, prebuilt OpenJDK binary

* legacyPackages.x86_64-linux.zulu (21.0.4)
  Certified builds of OpenJDK

* legacyPackages.x86_64-linux.zulu11 (11.0.24)
  Certified builds of OpenJDK

* legacyPackages.x86_64-linux.zulu17 (17.0.12)
  Certified builds of OpenJDK

* legacyPackages.x86_64-linux.zulu21 (21.0.4)
  Certified builds of OpenJDK

* legacyPackages.x86_64-linux.zulu23 (23.0.0)
  Certified builds of OpenJDK

* legacyPackages.x86_64-linux.zulu24 (24.0.1)
  Certified builds of OpenJDK

* legacyPackages.x86_64-linux.zulu8 (8.0.422)
  Certified builds of OpenJDK
```
I see no problem with a domain-specific de-facto tool though, if you are willing to put in the work to get that going.

> 2\. This may be possible by using something like [Disco](https://github.com/foojayio/discoapi).

Great idea. It will allow us to generalize update scripts very much. The API is a gradle standard, and looks very close to the Zulu API that we already have scripts for. So to me it looks really simple at first glance to adapt it to all of the JDKs present.

> 3\. Automated tools to (GitHub actions) to automatically generate PRs to update to newer versions.

This is generally a thing `@r-ryantm` does, based on the `passthru.updateScript` of a package.
