From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimmory: update frontend pnpmDeps to fetcherVersion 5
Date: Thu, 19 Nov 2026 19:56:54 +0000
Message-ID: <590066.c7020571683@nixpkgs.nixlore.dev>
In-Reply-To: <590066@nixpkgs.nixlore.dev>
References: <590066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590066#issuecomment-7020571683
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[0](https://github.com/NickCao/nixpkgs-review-gha/actions/runs/44601300384/job/135833288593#step:6:6852)
  grimmory> > Task :bootJar FAILED
  grimmory> 
  grimmory> [Incubating] Problems report is available at: file:///build/source/backend/build/reports/problems/problems-report.html
  grimmory> 
  grimmory> FAILURE: Build failed with an exception.
  grimmory> 
  grimmory> * What went wrong:
  grimmory> Execution failed for task ':bootJar' (registered by plugin 'org.springframework.boot').
  grimmory> > Could not resolve all files for configuration ':runtimeClasspath'.
  grimmory>    > Could not find pdfium4j-1.2.0-natives-linux-arm64.jar (org.grimmory:pdfium4j:1.2.0).
  grimmory>      Searched in the following locations:
  grimmory>          https://repo.maven.apache.org/maven2/org/grimmory/pdfium4j/1.2.0/pdfium4j-1.2.0-natives-linux-arm64.jar
  grimmory> 
  grimmory> * Try:
  grimmory> > Run with --stacktrace option to get the stack trace.
  grimmory> > Run with --info or --debug option to get more log output.
  grimmory> > Run with --scan to get full insights from a Build Scan (powered by Develocity).
  grimmory> > Get more help at https://help.gradle.org./
  grimmory> 
  grimmory> Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.
  grimmory> 
  grimmory> You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.
  grimmory> 
  grimmory> For more on this, please refer to https://docs.gradle.org/9.9.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.
  grimmory> 
  grimmory> BUILD FAILED in 1m 17s
  grimmory> 3 actionable tasks: 3 executed
```
