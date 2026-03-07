From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle_9: 9.3.1 -> 9.4.0
Date: Sat, 07 Mar 2026 22:06:13 +0000
Message-ID: <497703.c4017496172@nixpkgs.nixlore.dev>
In-Reply-To: <497703@nixpkgs.nixlore.dev>
References: <497703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497703#issuecomment-4017496172
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497703`
Commit: `32623710644a2101e5d5858fbd1ff78be016e39c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- jabref
- keyguard

  :white_check_mark: 7 packages built:

- corretto25
- corretto25.debug
- ed-odyssey-materials-helper
- freeplane
- gradle_9
- gradle_9-unwrapped
- nixpkgs-manual

---

Error logs: `x86_64-linux`

jabref
<pre>   &gt; Could not resolve all artifacts for configuration &#x27;classpath&#x27;.
      &gt; Could not find org.jetbrains.kotlin:kotlin-stdlib:2.3.0.
        Searched in the following locations:
          - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.3.0/kotlin-stdlib-2.3.0.pom
        Required by:
            buildscript of project &#x27;:build-logic&#x27;
      &gt; Could not find org.jetbrains.kotlin:kotlin-stdlib:2.3.0.
        Searched in the following locations:
          - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.3.0/kotlin-stdlib-2.3.0.pom
        Required by:
            buildscript of project &#x27;:build-logic&#x27; &gt; org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.4.2 &gt; org.gradle.kotlin:gradle-kotlin-dsl-plugins:6.4.2

* Try:
&gt; If the artifact you are trying to retrieve can be found in the repository but without metadata in &#x27;Maven POM&#x27; format, you need to adjust the &#x27;metadataSources { ... }&#x27; of the repository declaration.
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 16s</pre>
