From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: 8.1.2 -> 8.2.2
Date: Sun, 11 Jan 2026 01:21:37 +0000
Message-ID: <478821.c3733795537@nixpkgs.nixlore.dev>
In-Reply-To: <478821@nixpkgs.nixlore.dev>
References: <478821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478821#issuecomment-3733795537
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification FAILED

- PR: #478821
- Attribute: `nzbhydra2`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --expr 'with import /tmp/nix-shell.7ukurz/.tmpzvXcfp/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; nzbhydra2.src' (+ --check if cached)`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/yl07kzyhpwjyzi4rviz87f8gnf7ma6km-source.drv
building '/nix/store/yl07kzyhpwjyzi4rviz87f8gnf7ma6km-source.drv'...
structuredAttrs is enabled

trying https://github.com/theotherp/nzbhydra2/archive/refs/tags/v8.2.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 10063k   0 10063k   0     0  6707k     0  --:--:--  0:00:01 --:--:-- 13576k
unpacking source archive /build/download.tar.gz
/nix/store/cqplp3x8dfqqrbi21xwhxjnb8isswjy5-source

```
### Step 2: Build `.fetchedMavenDeps`

- **Command**: `nix-build --no-out-link --expr 'with import /tmp/nix-shell.7ukurz/.tmpzvXcfp/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; nzbhydra2.fetchedMavenDeps' (+ --check if cached)`
- **Status**: Exit Code: 1

fetchedMavenDeps Build Logs (Last 100 lines)
```
...
[INFO] linux-amd64-release 8.2.1 .......................... SKIPPED
[INFO] linux-arm64-release 8.2.1 .......................... SKIPPED
[INFO] windows-release 8.2.1 .............................. SKIPPED
[INFO] ------------------------------------------------------------------------
[INFO] BUILD SUCCESS
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  1.200 s
[INFO] Finished at: 2026-01-11T01:21:29Z
[INFO] ------------------------------------------------------------------------
downloading manual org.junit.platform:junit-platform-surefire-provider:1.3.2
[INFO] Scanning for projects...
[INFO] ------------------------------------------------------------------------
[INFO] Reactor Build Order:
[INFO] 
[INFO] other                                                              [pom]
[INFO] github-release-plugin                                     [maven-plugin]
[INFO] nzbhydra2                                                          [pom]
[INFO] shared                                                             [pom]
[INFO] mapping                                                            [jar]
[INFO] mockserver                                                         [jar]
[INFO] sockslib                                                           [jar]
[INFO] discordreleaser                                                    [jar]
[INFO] core                                                               [jar]
[INFO] tests                                                              [pom]
[INFO] system                                                             [jar]
[INFO] releases                                                           [pom]
[INFO] generic-release                                                    [pom]
[INFO] linux-amd64-release                                                [pom]
[INFO] linux-arm64-release                                                [pom]
[INFO] windows-release                                                    [pom]
[INFO] 
[INFO] -----------------------< org.nzbhydra:nzbhydra2 >-----------------------
[INFO] Building nzbhydra2 8.2.1                                          [1/16]
[INFO]   from pom.xml
[INFO] --------------------------------[ pom ]---------------------------------
[INFO] 
[INFO] --- dependency:3.7.0:get (default-cli) @ nzbhydra2 ---
[INFO] Resolving org.junit.platform:junit-platform-surefire-provider:jar:1.3.2 with transitive dependencies
Downloading from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-surefire-provider/1.3.2/junit-platform-surefire-provider-1.3.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-surefire-provider/1.3.2/junit-platform-surefire-provider-1.3.2.pom (2.6 kB at 9.2 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-launcher/1.3.2/junit-platform-launcher-1.3.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-launcher/1.3.2/junit-platform-launcher-1.3.2.pom (2.2 kB at 52 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-engine/1.3.2/junit-platform-engine-1.3.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-engine/1.3.2/junit-platform-engine-1.3.2.pom (2.4 kB at 56 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-commons/1.3.2/junit-platform-commons-1.3.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-commons/1.3.2/junit-platform-commons-1.3.2.pom (2.0 kB at 52 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/surefire-api/2.22.0/surefire-api-2.22.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/surefire-api/2.22.0/surefire-api-2.22.0.pom (3.5 kB at 84 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/surefire/2.22.0/surefire-2.22.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/surefire/2.22.0/surefire-2.22.0.pom (27 kB at 621 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/surefire-logger-api/2.22.0/surefire-logger-api-2.22.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/surefire-logger-api/2.22.0/surefire-logger-api-2.22.0.pom (2.0 kB at 49 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/common-java5/2.22.0/common-java5-2.22.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/common-java5/2.22.0/common-java5-2.22.0.pom (2.7 kB at 62 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/surefire-providers/2.22.0/surefire-providers-2.22.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/surefire-providers/2.22.0/surefire-providers-2.22.0.pom (2.5 kB at 57 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-surefire-provider/1.3.2/junit-platform-surefire-provider-1.3.2.jar
Downloading from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-launcher/1.3.2/junit-platform-launcher-1.3.2.jar
Downloading from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-engine/1.3.2/junit-platform-engine-1.3.2.jar
Downloading from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-commons/1.3.2/junit-platform-commons-1.3.2.jar
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/surefire-api/2.22.0/surefire-api-2.22.0.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-launcher/1.3.2/junit-platform-launcher-1.3.2.jar (95 kB at 1.6 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/surefire-logger-api/2.22.0/surefire-logger-api-2.22.0.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/surefire-logger-api/2.22.0/surefire-logger-api-2.22.0.jar (13 kB at 132 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/common-java5/2.22.0/common-java5-2.22.0.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-surefire-provider/1.3.2/junit-platform-surefire-provider-1.3.2.jar (18 kB at 172 kB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-commons/1.3.2/junit-platform-commons-1.3.2.jar (78 kB at 653 kB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-engine/1.3.2/junit-platform-engine-1.3.2.jar (138 kB at 961 kB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/common-java5/2.22.0/common-java5-2.22.0.jar (51 kB at 348 kB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/surefire/surefire-api/2.22.0/surefire-api-2.22.0.jar (186 kB at 1.2 MB/s)
[INFO] ------------------------------------------------------------------------
[INFO] Reactor Summary:
[INFO] 
[INFO] other 3.0.0 ........................................ SKIPPED
[INFO] github-release-plugin 3.0.0 ........................ SKIPPED
[INFO] nzbhydra2 8.2.1 .................................... SUCCESS [  1.262 s]
[INFO] shared 8.2.1 ....................................... SKIPPED
[INFO] mapping 8.2.1 ...................................... SKIPPED
[INFO] mockserver 3.1.0 ................................... SKIPPED
[INFO] sockslib 3.0.0 ..................................... SKIPPED
[INFO] discordreleaser 3.0.0 .............................. SKIPPED
[INFO] core 8.2.1 ......................................... SKIPPED
[INFO] tests 8.2.1 ........................................ SKIPPED
[INFO] system 8.2.1 ....................................... SKIPPED
[INFO] releases 8.2.1 ..................................... SKIPPED
[INFO] generic-release 8.2.1 .............................. SKIPPED
[INFO] linux-amd64-release 8.2.1 .......................... SKIPPED
[INFO] linux-arm64-release 8.2.1 .......................... SKIPPED
[INFO] windows-release 8.2.1 .............................. SKIPPED
[INFO] ------------------------------------------------------------------------
[INFO] BUILD SUCCESS
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  1.415 s
[INFO] Finished at: 2026-01-11T01:21:32Z
[INFO] ------------------------------------------------------------------------
buildPhase completed in 1 minutes 43 seconds
Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/dxgfv82giqh5p3vin8vq4klljsm36vqk-maven-deps-nzbhydra2-8.2.1.drv':
         specified: sha256-yu7oC34sMR5FBmypdbSkSWZJJ/OnR6WuU7n5/tmJ8Mw=
            got:    sha256-JPiO7rUxO7dwW6L+t1baTqAbUDf/ACu1s7dqpRwPVqQ=
```
### Step 3: Build Package

_Skipped because fetchedMavenDeps build failed._
