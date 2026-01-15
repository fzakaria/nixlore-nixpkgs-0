From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-pdf-sign: fix fetchedMavenDeps hash
Date: Thu, 15 Jan 2026 00:20:57 +0000
Message-ID: <475639.c3752298379@nixpkgs.nixlore.dev>
In-Reply-To: <475639@nixpkgs.nixlore.dev>
References: <475639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475639#issuecomment-3752298379
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475639
- Attribute: `open-pdf-sign`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --expr 'with import /tmp/nix-shell.hgairM/.tmppevbXK/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; open-pdf-sign.src' (+ --check if cached)`
- **Status**: Exit Code: 0

src Build Logs
```
/nix/store/c4c9ax0a41db60dp9j89xkrag6kl0ap6-source

--- Running --check to verify FOD ---
checking outputs of '/nix/store/z0cfk2gl85lyq1llmrc686v4nqzkmkcj-source.drv'...
structuredAttrs is enabled

trying https://github.com/open-pdf-sign/open-pdf-sign/archive/refs/tags/v0.3.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 108246   0 108246   0     0 202345     0  --:--:-- --:--:-- --:--:-- 202345
unpacking source archive /build/download.tar.gz
/nix/store/c4c9ax0a41db60dp9j89xkrag6kl0ap6-source

```
### Step 2: Build `.fetchedMavenDeps`

- **Command**: `nix-build --no-out-link --expr 'with import /tmp/nix-shell.hgairM/.tmppevbXK/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; open-pdf-sign.fetchedMavenDeps' (+ --check if cached)`
- **Status**: Exit Code: 0

fetchedMavenDeps Build Logs (Last 100 lines)
```
...
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/3.4.2/plexus-io-3.4.2.pom (3.9 kB at 107 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus/16/plexus-16.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus/16/plexus-16.pom (28 kB at 747 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.26.1/commons-compress-1.26.1.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.26.1/commons-compress-1.26.1.pom (22 kB at 559 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-parent/66/commons-parent-66.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-parent/66/commons-parent-66.pom (77 kB at 1.9 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/commons-codec/commons-codec/1.16.1/commons-codec-1.16.1.pom
Downloaded from central: https://repo.maven.apache.org/maven2/commons-codec/commons-codec/1.16.1/commons-codec-1.16.1.pom (16 kB at 382 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-lang3/3.14.0/commons-lang3-3.14.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-lang3/3.14.0/commons-lang3-3.14.0.pom (31 kB at 835 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-parent/64/commons-parent-64.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-parent/64/commons-parent-64.pom (78 kB at 2.0 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/apache/30/apache-30.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/apache/30/apache-30.pom (23 kB at 612 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/junit/junit-bom/5.10.0/junit-bom-5.10.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/junit/junit-bom/5.10.0/junit-bom-5.10.0.pom (5.6 kB at 153 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/iq80/snappy/snappy/0.4/snappy-0.4.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/iq80/snappy/snappy/0.4/snappy-0.4.pom (15 kB at 373 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/tukaani/xz/1.9/xz-1.9.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/tukaani/xz/1.9/xz-1.9.pom (2.0 kB at 62 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/com/github/luben/zstd-jni/1.5.5-11/zstd-jni-1.5.5-11.pom
Downloaded from central: https://repo.maven.apache.org/maven2/com/github/luben/zstd-jni/1.5.5-11/zstd-jni-1.5.5-11.pom (2.0 kB at 52 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-interpolation/1.27/plexus-interpolation-1.27.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-interpolation/1.27/plexus-interpolation-1.27.pom (3.0 kB at 86 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/shared/file-management/3.1.0/file-management-3.1.0.jar
Downloading from central: https://repo.maven.apache.org/maven2/commons-io/commons-io/2.16.1/commons-io-2.16.1.jar
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven-archiver/3.6.2/maven-archiver-3.6.2.jar
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-interpolation/1.27/plexus-interpolation-1.27.jar
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-utils/4.0.1/plexus-utils-4.0.1.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/shared/file-management/3.1.0/file-management-3.1.0.jar (36 kB at 982 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/4.9.2/plexus-archiver-4.9.2.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-interpolation/1.27/plexus-interpolation-1.27.jar (86 kB at 1.3 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/3.4.2/plexus-io-3.4.2.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-utils/4.0.1/plexus-utils-4.0.1.jar (193 kB at 2.9 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.26.1/commons-compress-1.26.1.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven-archiver/3.6.2/maven-archiver-3.6.2.jar (27 kB at 388 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-lang3/3.14.0/commons-lang3-3.14.0.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/4.9.2/plexus-archiver-4.9.2.jar (225 kB at 2.5 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/commons-codec/commons-codec/1.16.1/commons-codec-1.16.1.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-lang3/3.14.0/commons-lang3-3.14.0.jar (658 kB at 5.2 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/iq80/snappy/snappy/0.4/snappy-0.4.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.26.1/commons-compress-1.26.1.jar (1.1 MB at 8.3 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/tukaani/xz/1.9/xz-1.9.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/3.4.2/plexus-io-3.4.2.jar (79 kB at 585 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/com/github/luben/zstd-jni/1.5.5-11/zstd-jni-1.5.5-11.jar
Downloaded from central: https://repo.maven.apache.org/maven2/commons-codec/commons-codec/1.16.1/commons-codec-1.16.1.jar (365 kB at 2.7 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/commons-io/commons-io/2.16.1/commons-io-2.16.1.jar (509 kB at 3.2 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/iq80/snappy/snappy/0.4/snappy-0.4.jar (58 kB at 333 kB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/tukaani/xz/1.9/xz-1.9.jar (116 kB at 667 kB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/com/github/luben/zstd-jni/1.5.5-11/zstd-jni-1.5.5-11.jar (6.8 MB at 5.1 MB/s)
[INFO] Building jar: /build/source/target/openpdfsign-0.3.0.jar
[INFO] 
[INFO] --- assembly:3.6.0:single (make-assembly) @ openpdfsign ---
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/shared/maven-common-artifact-filters/3.3.2/maven-common-artifact-filters-3.3.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/shared/maven-common-artifact-filters/3.3.2/maven-common-artifact-filters-3.3.2.pom (5.3 kB at 115 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/shared/maven-shared-components/37/maven-shared-components-37.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/shared/maven-shared-components/37/maven-shared-components-37.pom (4.9 kB at 122 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven-parent/37/maven-parent-37.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven-parent/37/maven-parent-37.pom (46 kB at 1.1 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/3.4.1/plexus-io-3.4.1.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/3.4.1/plexus-io-3.4.1.pom (6.0 kB at 131 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/4.7.1/plexus-archiver-4.7.1.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/4.7.1/plexus-archiver-4.7.1.pom (6.5 kB at 172 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.23.0/commons-compress-1.23.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.23.0/commons-compress-1.23.0.pom (22 kB at 546 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-parent/56/commons-parent-56.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-parent/56/commons-parent-56.pom (82 kB at 1.9 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/com/github/luben/zstd-jni/1.5.5-2/zstd-jni-1.5.5-2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/com/github/luben/zstd-jni/1.5.5-2/zstd-jni-1.5.5-2.pom (1.9 kB at 46 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven-archiver/3.6.0/maven-archiver-3.6.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven-archiver/3.6.0/maven-archiver-3.6.0.pom (3.9 kB at 112 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/3.4.0/plexus-io-3.4.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/3.4.0/plexus-io-3.4.0.pom (6.0 kB at 154 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/4.4.0/plexus-archiver-4.4.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/4.4.0/plexus-archiver-4.4.0.pom (6.3 kB at 174 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.21/commons-compress-1.21.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.21/commons-compress-1.21.pom (20 kB at 532 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/shared/maven-common-artifact-filters/3.3.2/maven-common-artifact-filters-3.3.2.jar
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/3.4.1/plexus-io-3.4.1.jar
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/4.7.1/plexus-archiver-4.7.1.jar
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.23.0/commons-compress-1.23.0.jar
Downloading from central: https://repo.maven.apache.org/maven2/com/github/luben/zstd-jni/1.5.5-2/zstd-jni-1.5.5-2.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/shared/maven-common-artifact-filters/3.3.2/maven-common-artifact-filters-3.3.2.jar (58 kB at 1.4 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven-archiver/3.6.0/maven-archiver-3.6.0.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/4.7.1/plexus-archiver-4.7.1.jar (221 kB at 4.3 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven-archiver/3.6.0/maven-archiver-3.6.0.jar (26 kB at 316 kB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/3.4.1/plexus-io-3.4.1.jar (79 kB at 673 kB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/com/github/luben/zstd-jni/1.5.5-2/zstd-jni-1.5.5-2.jar (5.9 MB at 35 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.23.0/commons-compress-1.23.0.jar (1.1 MB at 4.0 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/openpdfsign/openpdfsign/0.3.0/openpdfsign-0.3.0.pom
[INFO] Building jar: /build/source/target/openpdfsign-0.3.0-jar-with-dependencies.jar
[INFO] ------------------------------------------------------------------------
[INFO] BUILD SUCCESS
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  26.166 s
[INFO] Finished at: 2026-01-15T00:20:44Z
[INFO] ------------------------------------------------------------------------
Running phase: installPhase
/nix/store/fa61lafj5lw73k65alhxdp3acjk3frb6-maven-deps-open-pdf-sign-0.3.0
```
### Step 3: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /tmp/nix-shell.hgairM/.tmppevbXK/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).open-pdf-sign' (+ --rebuild if cached)`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/m7a36dz0f1xrv6qymlj820cmi84vycqn-open-pdf-sign-0.3.0.drv
building '/nix/store/m7a36dz0f1xrv6qymlj820cmi84vycqn-open-pdf-sign-0.3.0.drv'...
open-pdf-sign> Running phase: unpackPhase
open-pdf-sign> unpacking source archive /nix/store/c4c9ax0a41db60dp9j89xkrag6kl0ap6-source
open-pdf-sign> source root is source
open-pdf-sign> Running phase: patchPhase
open-pdf-sign> Running phase: updateAutotoolsGnuConfigScriptsPhase
open-pdf-sign> Running phase: configurePhase
open-pdf-sign> no configure script, doing nothing
open-pdf-sign> Running phase: buildPhase
open-pdf-sign> [INFO] Scanning for projects...
open-pdf-sign> [INFO] Inferred project version: 0.3.0
open-pdf-sign> [INFO] Inferred project.build.finalName: openpdfsign-0.3.0
open-pdf-sign> [INFO]
open-pdf-sign> [INFO] --------------------< org.openpdfsign:openpdfsign >---------------------
open-pdf-sign> [INFO] Building openpdfsign 0.3.0
open-pdf-sign> [INFO]   from pom12079002913520448722.version-inference
open-pdf-sign> [INFO] --------------------------------[ jar ]---------------------------------
open-pdf-sign> [INFO]
open-pdf-sign> [INFO] --- resources:3.3.1:resources (default-resources) @ openpdfsign ---
open-pdf-sign> [INFO] Copying 7 resources from ../build/source/src/main/resources to ../build/source/target/classes
open-pdf-sign> [INFO]
open-pdf-sign> [INFO] --- compiler:3.11.0:compile (default-compile) @ openpdfsign ---
open-pdf-sign> [INFO] Changes detected - recompiling the module! :source
open-pdf-sign> [INFO] Compiling 13 source files with javac [debug target 11] to ../build/source/target/classes
open-pdf-sign> [WARNING] system modules path not set in conjunction with -source 11
open-pdf-sign> [INFO] Annotation processing is enabled because one or more processors were found
open-pdf-sign>   on the class path. A future release of javac may disable annotation processing
open-pdf-sign>   unless at least one processor is specified by name (-processor), or a search
open-pdf-sign>   path is specified (--processor-path, --processor-module-path), or annotation
open-pdf-sign>   processing is enabled explicitly (-proc:only, -proc:full).
open-pdf-sign>   Use -Xlint:-options to suppress this message.
open-pdf-sign>   Use -proc:none to disable annotation processing.
open-pdf-sign> [INFO]
open-pdf-sign> [INFO] --- resources:3.3.1:testResources (default-testResources) @ openpdfsign ---
open-pdf-sign> [INFO] Copying 11 resources from ../build/source/src/test/resources to ../build/source/target/test-classes
open-pdf-sign> [INFO]
open-pdf-sign> [INFO] --- compiler:3.11.0:testCompile (default-testCompile) @ openpdfsign ---
open-pdf-sign> [INFO] Changes detected - recompiling the module! :dependency
open-pdf-sign> [INFO] Compiling 5 source files with javac [debug target 11] to ../build/source/target/test-classes
open-pdf-sign> [WARNING] system modules path not set in conjunction with -source 11
open-pdf-sign> [INFO] Annotation processing is enabled because one or more processors were found
open-pdf-sign>   on the class path. A future release of javac may disable annotation processing
open-pdf-sign>   unless at least one processor is specified by name (-processor), or a search
open-pdf-sign>   path is specified (--processor-path, --processor-module-path), or annotation
open-pdf-sign>   processing is enabled explicitly (-proc:only, -proc:full).
open-pdf-sign>   Use -Xlint:-options to suppress this message.
open-pdf-sign>   Use -proc:none to disable annotation processing.
open-pdf-sign> [INFO] /build/source/src/test/java/org/openpdfsign/ConfigurationTest.java: Some input files use or override a deprecated API.
open-pdf-sign> [INFO] /build/source/src/test/java/org/openpdfsign/ConfigurationTest.java: Recompile with -Xlint:deprecation for details.
open-pdf-sign> [INFO]
open-pdf-sign> [INFO] --- surefire:2.22.2:test (default-test) @ openpdfsign ---
open-pdf-sign> [INFO]
open-pdf-sign> [INFO] -------------------------------------------------------
open-pdf-sign> [INFO]  T E S T S
open-pdf-sign> [INFO] -------------------------------------------------------
open-pdf-sign> [INFO] Running org.openpdfsign.KeyStoreLoaderTest
open-pdf-sign> [INFO] Tests run: 4, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.359 s - in org.openpdfsign.KeyStoreLoaderTest
open-pdf-sign> [INFO] Running org.openpdfsign.ConfigurationTest
open-pdf-sign> 00:20:50.400 [main] INFO org.openpdfsign.Configuration - No resource bundle for est_EE, defaulting to en_US
open-pdf-sign> [INFO] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.08 s - in org.openpdfsign.ConfigurationTest
open-pdf-sign> [INFO] Running org.openpdfsign.SignatureVerifierTest
open-pdf-sign> [INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0 s - in org.openpdfsign.SignatureVerifierTest
open-pdf-sign> [INFO] Running org.openpdfsign.CLIApplicationTest
open-pdf-sign> Either binary output or output file has to be set
open-pdf-sign> [INFO] Tests run: 7, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.171 s - in org.openpdfsign.CLIApplicationTest
open-pdf-sign> [INFO] Running org.openpdfsign.SignerTest
open-pdf-sign> 2file:/build/source/target/test-classes/demo_protected.pdf
open-pdf-sign> [INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.226 s - in org.openpdfsign.SignerTest
open-pdf-sign> [INFO]
open-pdf-sign> [INFO] Results:
open-pdf-sign> [INFO]
open-pdf-sign> [INFO] Tests run: 16, Failures: 0, Errors: 0, Skipped: 0
open-pdf-sign> [INFO]
open-pdf-sign> [INFO]
open-pdf-sign> [INFO] --- jar:3.4.1:jar (default-jar) @ openpdfsign ---
open-pdf-sign> [INFO] Building jar: /build/source/target/openpdfsign-0.3.0.jar
open-pdf-sign> [INFO]
open-pdf-sign> [INFO] --- assembly:3.6.0:single (make-assembly) @ openpdfsign ---
open-pdf-sign> [INFO] Building jar: /build/source/target/openpdfsign-0.3.0-jar-with-dependencies.jar
open-pdf-sign> [INFO] ------------------------------------------------------------------------
open-pdf-sign> [INFO] BUILD SUCCESS
open-pdf-sign> [INFO] ------------------------------------------------------------------------
open-pdf-sign> [INFO] Total time:  6.883 s
open-pdf-sign> [INFO] Finished at: 2026-01-15T00:20:54Z
open-pdf-sign> [INFO] ------------------------------------------------------------------------
open-pdf-sign> Running phase: installPhase
open-pdf-sign> Running phase: fixupPhase
open-pdf-sign> shrinking RPATHs of ELF executables and libraries in /nix/store/l6af5agvq011hb9y7hgjgwbzgwnkjr89-open-pdf-sign-0.3.0
open-pdf-sign> shrinking /nix/store/l6af5agvq011hb9y7hgjgwbzgwnkjr89-open-pdf-sign-0.3.0/bin/open-pdf-sign
open-pdf-sign> checking for references to /build/ in /nix/store/l6af5agvq011hb9y7hgjgwbzgwnkjr89-open-pdf-sign-0.3.0...
open-pdf-sign> patching script interpreter paths in /nix/store/l6af5agvq011hb9y7hgjgwbzgwnkjr89-open-pdf-sign-0.3.0
open-pdf-sign> stripping (with command strip and flags -S -p) in  /nix/store/l6af5agvq011hb9y7hgjgwbzgwnkjr89-open-pdf-sign-0.3.0/bin

```
