From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.31.1 -> 0.32.1
Date: Tue, 13 Oct 2026 15:18:47 +0000
Message-ID: <570693.c6148884748@nixpkgs.nixlore.dev>
In-Reply-To: <570693@nixpkgs.nixlore.dev>
References: <570693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570693#issuecomment-6148884748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

  pkl>            at org.gradle.internal.resource.transport.http.ApacheCommonsHttpClient.performRequest(ApacheCommonsHttpClient.java:155)
  pkl>            ... 292 more
  pkl> 
  pkl> 
  pkl>     BUILD FAILED in 518ms
  pkl>     Configuration cache entry stored.
  pkl>         at org.pkl.gradle.AbstractTest.runTaskWithConfigurationCache(AbstractTest.kt:103)
  pkl>         at org.pkl.gradle.KotlinCodeGeneratorsTest.is configuration cache compatible(KotlinCodeGeneratorsTest.kt:95)
  pkl> 
  pkl> There were failing tests. See the report at: file:///build/source/pkl-gradle/build/reports/tests/test/index.html
  pkl> 
  pkl> 66 tests completed, 3 failed, 6 skipped
  pkl> 
  pkl> > Task :pkl-gradle:test FAILED
  pkl> 
  pkl> [Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html
  pkl> 
  pkl> FAILURE: Build completed with 2 failures.
  pkl> 
  pkl> 1: Task failed with an exception.
  pkl> -----------
  pkl> * What went wrong:
  pkl> Execution failed for task ':pkl-core:test'.
  pkl> > There were failing tests. See the report at: file:///build/source/pkl-core/build/reports/tests/test/index.html
  pkl> 
  pkl> * Try:
  pkl> > Run with --scan to get full insights from a Build Scan (powered by Develocity).
  pkl> ==============================================================================
  pkl> 
  pkl> 2: Task failed with an exception.
  pkl> -----------
  pkl> * What went wrong:
  pkl> Execution failed for task ':pkl-gradle:test'.
  pkl> > There were failing tests. See the report at: file:///build/source/pkl-gradle/build/reports/tests/test/index.html
  pkl> 
  pkl> * Try:
  pkl> > Run with --scan to get full insights from a Build Scan (powered by Develocity).
  pkl> ==============================================================================
  pkl> 
  pkl> Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.
  pkl> 
  pkl> You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.
  pkl> 
  pkl> For more on this, please refer to https://docs.gradle.org/9.8.0/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.
  pkl> 
  pkl> BUILD FAILED in 3m 2s
  pkl> 128 actionable tasks: 98 executed, 30 up-to-date
```
