From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cogfly: init at 1.2.5
Date: Fri, 23 Oct 2026 22:06:33 +0000
Message-ID: <560694.c6375685633@nixpkgs.nixlore.dev>
In-Reply-To: <560694@nixpkgs.nixlore.dev>
References: <560694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560694#issuecomment-6375685633
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560694 --tests`
Commit: `94fc3e86ccec51c2d90120b35c8eaddf03ff7c0a`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- cogfly

---

cogfly
<pre>&gt; Could not resolve all artifacts for configuration &#x27;classpath&#x27;.
   &gt; Could not find org.jetbrains.kotlin:kotlin-stdlib:2.4.10.
     Searched in the following locations:
       - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.4.10/kotlin-stdlib-2.4.10.pom
     Required by:
         buildscript of root project &#x27;Cogfly&#x27;
   &gt; Could not find org.jetbrains.kotlin:kotlin-stdlib:2.4.10.
     Searched in the following locations:
       - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.4.10/kotlin-stdlib-2.4.10.pom
     Required by:
         buildscript of root project &#x27;Cogfly&#x27; &gt; com.gradleup.shadow:com.gradleup.shadow.gradle.plugin:9.3.0 &gt; com.gradleup.shadow:shadow-gradle-plugin:9.3.0 &gt; org.jetbrains.kotlin:kotlin-metadata-jvm:2.3.0-RC2

* Try:
&gt; If the artifact you are trying to retrieve can be found in the repository but without metadata in &#x27;Maven POM&#x27; format, you need to adjust the &#x27;metadataSources { ... }&#x27; of the repository declaration.
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 6s</pre>
