From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keyguard: 2.3.4 -> 3.2.0
Date: Fri, 13 Mar 2026 21:42:16 +0000
Message-ID: <495316.c4058145089@nixpkgs.nixlore.dev>
In-Reply-To: <495316@nixpkgs.nixlore.dev>
References: <495316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495316#issuecomment-4058145089
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495316`
Commit: [`99693094c5e7e985a60cc7d8753761897052db39`](https://github.com/NixOS/nixpkgs/commit/99693094c5e7e985a60cc7d8753761897052db39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99693094c5e7e985a60cc7d8753761897052db39..pull/495316/head))
Merge: [`10ba63f5f796878f66e04ddce0173adc7a440c56`](https://github.com/NixOS/nixpkgs/commit/10ba63f5f796878f66e04ddce0173adc7a440c56)

Logs: https://github.com/ilkecan/nixpkgs-review-gha/actions/runs/23070768370

---
### `x86_64-linux`

  :x: 1 package failed to build:

- keyguard

---

Error logs: `x86_64-linux`

keyguard
<pre>An exception occurred applying plugin request [id: &#x27;com.android.application&#x27;, version: &#x27;9.1.0&#x27;]
&gt; Failed to apply plugin &#x27;com.android.internal.application&#x27;.
   &gt; Failed to create service &#x27;com.android.build.gradle.internal.services.AndroidLocationsBuildService_080d25bd-7b9a-46e2-88fd-ae7be56e53e9&#x27;.
      &gt; Could not create an instance of type com.android.build.gradle.internal.services.AndroidLocationsBuildService.
         &gt; Could not create provider for value source AndroidLocationsBuildService.AndroidDirectoryCreator.

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.4.0/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 1m 20s
3 actionable tasks: 3 executed</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- keyguard

---

Error logs: `aarch64-linux`

keyguard
<pre>An exception occurred applying plugin request [id: &#x27;com.android.application&#x27;, version: &#x27;9.1.0&#x27;]
&gt; Failed to apply plugin &#x27;com.android.internal.application&#x27;.
   &gt; Failed to create service &#x27;com.android.build.gradle.internal.services.AndroidLocationsBuildService_e2c41975-ef09-4591-a2fe-5da75b4d33c9&#x27;.
      &gt; Could not create an instance of type com.android.build.gradle.internal.services.AndroidLocationsBuildService.
         &gt; Could not create provider for value source AndroidLocationsBuildService.AndroidDirectoryCreator.

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.4.0/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 1m 14s
3 actionable tasks: 3 executed</pre>
