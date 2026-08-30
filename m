From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: 9.5.1 -> 9.7.1
Date: Sun, 30 Aug 2026 11:25:17 +0000
Message-ID: <557979.c5468389106@nixpkgs.nixlore.dev>
In-Reply-To: <557979@nixpkgs.nixlore.dev>
References: <557979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557979#issuecomment-5468389106
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557979`
Commit: `7944e8248a2b8829f3da8798d254d6895ae3dc26`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped
- pkl
- pkl-lsp
- scli
- signal-cli

  :white_check_mark: 2 packages built:

- gradle_9
- gradle_9-unwrapped

---

Error logs: `aarch64-darwin`

modrinth-app-unwrapped
<pre>       Searched in the following locations:
         - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.4.0/kotlin-stdlib-2.4.0.pom
       Required by:
           buildscript of root project &#x27;theseus&#x27;
     &gt; Could not find org.jetbrains.kotlin:kotlin-stdlib:2.4.0.
       Searched in the following locations:
         - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.4.0/kotlin-stdlib-2.4.0.pom
       Required by:
           buildscript of root project &#x27;theseus&#x27; &gt; com.gradleup.shadow:com.gradleup.shadow.gradle.plugin:9.2.2 &gt; com.gradleup.shadow:shadow-gradle-plugin:9.2.2 &gt; org.jetbrains.kotlin:kotlin-metadata-jvm:2.2.20

  * Try:
  &gt; If the artifact you are trying to retrieve can be found in the repository but without metadata in &#x27;Maven POM&#x27; format, you need to adjust the &#x27;metadataSources { ... }&#x27; of the repository declaration.
  &gt; Run with --stacktrace option to get the stack trace.
  &gt; Run with --info or --debug option to get more log output.
  &gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
  &gt; Get more help at https://help.gradle.org.

  BUILD FAILED in 25s
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

pkl
<pre>- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.7.3&#x27;)
  Searched in the following repositories:
    MavenRepo
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.7.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 8s</pre>

pkl-lsp
<pre>- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.7.3&#x27;)
  Searched in the following repositories:
    MavenRepo
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.7.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 10s</pre>

signal-cli
<pre>
* Where:
Build file &#x27;/nix/var/nix/builds/nix-93855-1470582461/source/buildSrc/build.gradle.kts&#x27; line: 5

* What went wrong:
Plugin [id: &#x27;org.gradle.kotlin.kotlin-dsl&#x27;, version: &#x27;6.7.3&#x27;] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.7.3&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 10s</pre>
